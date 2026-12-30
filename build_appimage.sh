#!/usr/bin/env bash
#
# Baut ein eigenstaendiges AppImage von Axis_Kamera_Discovery mit Tcl/Tk 9.
#
# Da kein Basis-Image mit Tk 9 existiert, werden Tcl 9, Tk 9 und Python 3.14
# aus dem Quellcode gebaut (Tcl/Tk 9 wird offiziell ab Python 3.13 unterstuetzt).
# libffi wird ebenfalls gebaut (fuer _ctypes -> ifaddr/zeroconf),
# OpenSSL fuer das ssl-Modul (HTTPS-Zugriff auf die Kameras / VAPIX).
# Die reinen Laufzeit-Pakete kommen als fertige cp314-Wheels (curl + entpacken),
# damit kein pip noetig ist.
#
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD="$ROOT/.tk9build"
SRC="$BUILD/src"
APPDIR="$BUILD/AppDir"
PREFIX="$APPDIR/usr"
JOBS="$(nproc)"

# --bump: vor dem Build die Version hochzaehlen (schreibt axis_kamera_discovery_cli.py)
# --ohne-tests: die statischen Bau-/Konsistenz-Tests ueberspringen (Notbremse).
OHNE_TESTS=0
for arg in "$@"; do
    case "$arg" in
        --bump) python3 "$ROOT/bump_version.py" >/dev/null ;;
        --ohne-tests) OHNE_TESTS=1 ;;
        *) echo "Unbekannte Option: $arg" >&2; exit 2 ;;
    esac
done

TCL_VER=9.0.5
TK_VER=9.0.5
PY_VER=3.14.11
PY_XY=3.14
FFI_VER=3.8.3
SSL_VER=3.5.10

# SHA-256 der Toolchain-Tarballs (Audit-Befund 6: Lieferkette). Bei JEDEM Versions-
# wechsel oben MITZIEHEN -- sonst bricht der Build mit "Pruefsumme stimmt nicht" ab
# (genau der gewollte Schutz). OpenSSL und Python sind gegen die Upstream-Angaben
# geprueft (openssl.org bzw. python.org-SPDX); Tcl/Tk/libffi gegen den sauberen
# HTTPS-Erstbezug. Neuen Hash notfalls aus der Fehlermeldung des Builds uebernehmen,
# nachdem die Quelle unabhaengig verifiziert wurde.
SHA_TCL=30976086a2aa577dca715736085d089ba32b4171f4fdac1798e115cf1b4e678d
SHA_TK=89034276e316d4b0df9c94f3e7437e574d574751fc74880fc8bf0fffed69c629
SHA_PY=f5ef0f2eee3292c1f4bc08318f5325fa1fbb050d1f1182ec44f261492281a1c4
SHA_FFI=ec4eced49619165c5a18a66b00a0a501250e74eb1b0e7b6547c8beabf95a98e2
SHA_SSL=809c73022dfbda5dc7c6c6908cb838d59cbbace61c02f4e6b5cbf0b3c456ca03

# Statische Bau-/Konsistenz-Tests VOR dem (8-10 min teuren) Kompilieren -- eine
# gebrochene Invariante (Version, Lizenz-/Dep-Doku, Spiegel-Hygiene, Tcl/Tk nicht
# strippen, ...) stoppt den Build sofort. Laeuft mit dem System-python3 (~0.1 s).
# --ohne-tests ueberspringt sie (Notbremse).
if [ "$OHNE_TESTS" = 0 ]; then
    echo "==== Tests (statisch) ===="
    ( cd "$ROOT" && python3 -m unittest discover -s tests -t . )
    echo
fi

mkdir -p "$SRC"
rm -rf "$APPDIR"
mkdir -p "$PREFIX"

dl() {  # dl <url> <zieldatei> [sha256]
    local url="$1" out="$2" want="${3:-}"
    [ -f "$out" ] || { echo ">> download $(basename "$out")"; curl -fSL "$url" -o "$out"; }
    if [ -n "$want" ]; then
        local got
        got=$(sha256sum "$out" | cut -d' ' -f1)
        if [ "$got" != "$want" ]; then
            echo ">> FEHLER: Pruefsumme stimmt nicht fuer $(basename "$out")" >&2
            echo ">>   erwartet: $want" >&2
            echo ">>   erhalten: $got" >&2
            echo ">> Quelle unabhaengig verifizieren und den Pin oben anpassen." >&2
            rm -f "$out"   # kaputten Cache nicht weiterverwenden
            exit 1
        fi
    fi
}

# --------------------------------------------------------------- 1. Quellen
# Die Dateinamen tragen die Version, sonst wuerde der Cache-Treffer in dl()
# nach einem Versionswechsel den alten Tarball weiterverwenden.
dl "https://downloads.sourceforge.net/project/tcl/Tcl/$TCL_VER/tcl$TCL_VER-src.tar.gz" "$SRC/tcl-$TCL_VER.tar.gz" "$SHA_TCL"
dl "https://downloads.sourceforge.net/project/tcl/Tcl/$TK_VER/tk$TK_VER-src.tar.gz"    "$SRC/tk-$TK_VER.tar.gz" "$SHA_TK"
dl "https://www.python.org/ftp/python/$PY_VER/Python-$PY_VER.tgz"                       "$SRC/python-$PY_VER.tgz" "$SHA_PY"
dl "https://github.com/libffi/libffi/releases/download/v$FFI_VER/libffi-$FFI_VER.tar.gz" "$SRC/libffi-$FFI_VER.tar.gz" "$SHA_FFI"
dl "https://github.com/openssl/openssl/releases/download/openssl-$SSL_VER/openssl-$SSL_VER.tar.gz" "$SRC/openssl-$SSL_VER.tar.gz" "$SHA_SSL"

cd "$SRC"
rm -rf "tcl$TCL_VER" "tk$TK_VER" "Python-$PY_VER" "libffi-$FFI_VER" "openssl-$SSL_VER"
tar xf "tcl-$TCL_VER.tar.gz"; tar xf "tk-$TK_VER.tar.gz"; tar xf "python-$PY_VER.tgz"
tar xf "libffi-$FFI_VER.tar.gz"; tar xf "openssl-$SSL_VER.tar.gz"

export PKG_CONFIG_PATH="$PREFIX/lib/pkgconfig"
export LD_LIBRARY_PATH="$PREFIX/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

# --------------------------------------------------------------- 2. libffi
echo "==== libffi $FFI_VER ===="
cd "$SRC/libffi-$FFI_VER"
./configure --prefix="$PREFIX" --disable-static --disable-docs >/dev/null
make -j"$JOBS" >/dev/null
make install >/dev/null

# --------------------------------------------------------------- 2b. OpenSSL
# Wird fuer das Python-ssl-Modul benoetigt (HTTPS-Zugriff auf die Kameras).
# install_sw: nur Bibliotheken/Header, keine Doku. rpath, damit libssl seine
# libcrypto im selben lib/-Verzeichnis findet.
echo "==== OpenSSL $SSL_VER ===="
cd "$SRC/openssl-$SSL_VER"
./Configure --prefix="$PREFIX" --libdir=lib --openssldir="$PREFIX/ssl" \
            shared -Wl,-rpath,'$ORIGIN/../lib' >/dev/null
make -j"$JOBS" >/dev/null
make install_sw >/dev/null

# CA-Bundle mitliefern: install_sw legt kein cert.pem an, der gebuendelte OpenSSL
# haette sonst keine Wurzelzertifikate -> verifizierte HTTPS-Abfragen (z. B. die
# GitHub-Update-Pruefung) scheiterten. Das System-CA-Bundle an den Default-Pfad
# ($PREFIX/ssl/cert.pem) kopieren.
mkdir -p "$PREFIX/ssl"
for ca in /etc/ssl/certs/ca-certificates.crt /etc/pki/tls/certs/ca-bundle.crt /etc/ssl/cert.pem; do
    [ -f "$ca" ] && cp "$ca" "$PREFIX/ssl/cert.pem" && echo ">> CA-Bundle: $ca -> usr/ssl/cert.pem" && break
done

# --------------------------------------------------------------- 3. Tcl 9
echo "==== Tcl $TCL_VER ===="
cd "$SRC/tcl$TCL_VER/unix"
./configure --prefix="$PREFIX" --enable-shared --enable-64bit >/dev/null
# Die mitgelieferten Pakete (tdbc, thread) werden mit dem gerade gebauten tclsh
# konfiguriert; das findet libtcl9.0.so nur ueber das Build-Verzeichnis.
LD_LIBRARY_PATH="$PWD:$LD_LIBRARY_PATH" make -j"$JOBS" >/dev/null
LD_LIBRARY_PATH="$PWD:$LD_LIBRARY_PATH" make install >/dev/null
# tclsh-Symlink fuer Tk-configure
ln -sf "$PREFIX/bin/tclsh$TCL_VER" "$PREFIX/bin/tclsh${TCL_VER%.*}" 2>/dev/null || true

# --------------------------------------------------------------- 4. Tk 9
echo "==== Tk $TK_VER ===="
cd "$SRC/tk$TK_VER/unix"
./configure --prefix="$PREFIX" --with-tcl="$PREFIX/lib" \
            --enable-shared --enable-64bit --enable-xft >/dev/null
make -j"$JOBS" >/dev/null
make install >/dev/null

# --------------------------------------------------------------- 5. Python
echo "==== Python $PY_VER (gegen Tcl/Tk 9) ===="
cd "$SRC/Python-$PY_VER"
./configure \
    --prefix="$PREFIX" \
    --enable-shared \
    --with-ensurepip=no \
    --with-openssl="$PREFIX" \
    --with-openssl-rpath=auto \
    --with-tcltk-includes="-I$PREFIX/include" \
    --with-tcltk-libs="-L$PREFIX/lib -ltcl9.0 -ltk9.0" \
    CPPFLAGS="-I$PREFIX/include" \
    LDFLAGS="-L$PREFIX/lib -Wl,-rpath,\$\$ORIGIN/../lib" \
    >/dev/null
make -j"$JOBS" >/dev/null 2>&1
make install >/dev/null 2>&1

PYBIN="$PREFIX/bin/python$PY_XY"
echo ">> Tcl/Tk-Version im neuen Python:"
"$PYBIN" -c "import tkinter; r=tkinter.Tk(); print('  Tcl/Tk', r.tk.call('info','patchlevel')); r.destroy()"
echo ">> OpenSSL-Version im neuen Python:"
"$PYBIN" -c "import ssl; print('  ', ssl.OPENSSL_VERSION)"

# --------------------------------------------------------------- 6. Wheels vendoren
echo "==== Laufzeit-Pakete (cp314-Wheels) ===="
SITE="$PREFIX/lib/python$PY_XY/site-packages"
mkdir -p "$SITE"
wheel() {  # wheel <pypi-paket> <filter>
    # Audit-Befund 6: Das Wheel wird gegen die in der PyPI-JSON hinterlegte SHA-256
    # geprueft. Das sichert besonders den Bezug ueber files.pythonhosted.org ab, den
    # dieser Rechner per .curlrc an eine fest verdrahtete Fastly-IP umleitet (DNS-
    # Sinkhole) -- ohne Hashpruefung waere das die schwaechste Stelle der Lieferkette.
    local pkg="$1" filt="$2"
    local url want
    read -r url want < <(curl -s "https://pypi.org/pypi/$pkg/json" | "$PYBIN" -c "
import json,sys
d=json.load(sys.stdin); v=d['info']['version']
for f in d['releases'][v]:
    n=f['filename']
    if $filt:
        print(f['url'], f['digests']['sha256']); break
")
    echo ">> $pkg: $(basename "$url")"
    curl -fsSL "$url" -o "$BUILD/$pkg.whl"
    local got
    got=$(sha256sum "$BUILD/$pkg.whl" | cut -d' ' -f1)
    if [ "$got" != "$want" ]; then
        echo ">> FEHLER: Wheel-Pruefsumme stimmt nicht fuer $pkg" >&2
        echo ">>   erwartet (PyPI): $want" >&2
        echo ">>   erhalten:        $got" >&2
        rm -f "$BUILD/$pkg.whl"
        exit 1
    fi
    "$PYBIN" -m zipfile -e "$BUILD/$pkg.whl" "$SITE/"
}
# 'cp314-cp314-' statt nur 'cp314': es gibt auch ein cp314t-Wheel (free-threaded
# ABI), das zu diesem Interpreter nicht passt.
wheel zeroconf    "'cp314-cp314-' in n and 'manylinux' in n and 'x86_64' in n"
wheel ifaddr      "n.endswith('.whl')"
wheel prettytable "n.endswith('.whl')"
# wcwidth (Abhaengigkeit von prettytable)
# wcwidth: ab 0.9 gibt es plattform-spezifische Wheels (C-Ext) -> ausdruecklich
# das reine py3-none-any-Wheel nehmen (sonst zieht der lose Filter z. B. ein
# macOS-Wheel; die Geschwindigkeit ist hier irrelevant).
wheel wcwidth     "'py3-none-any' in n"
# Modernes Sun-Valley-Theme (reines py3-none-any-Wheel inkl. Tcl-Dateien)
wheel sv-ttk      "n.endswith('.whl')"
# Verschluesselte Benutzerlisten: pyzipper liest AES-256-ZIPs (WinZip/7-Zip),
# braucht pycryptodomex (abi3-Wheel -> laeuft auf 3.14) fuer die AES-Krypto.
wheel pyzipper      "n.endswith('.whl')"
wheel pycryptodomex "'abi3' in n and 'manylinux' in n and 'x86_64' in n"

# --------------------------------------------------------------- 7. App + AppDir
echo "==== AppDir zusammenstellen ===="
mkdir -p "$APPDIR/app"
cp "$ROOT/axis_kamera_discovery_gui.py" "$ROOT/axis_kamera_discovery_cli.py" \
   "$ROOT/axis_kamera_discovery_vapix.py" \
   "$ROOT/README.md" "$ROOT/README.de.md" "$ROOT/THIRD_PARTY_LICENSES.md" "$ROOT/LICENSE" "$APPDIR/app/"
# Programm-Icon auch im App-Baum: _set_app_icon() sucht es neben dem Modul (das
# .desktop-Icon in der AppDir-Wurzel deckt nur die Taskleiste, nicht das Fenster-Icon ab).
cp "$ROOT/appimage/Axis_Kamera_Discovery/Axis_Kamera_Discovery.png" \
   "$ROOT/appimage/Axis_Kamera_Discovery/Axis_Kamera_Discovery.ico" "$APPDIR/app/"

# Desktop + Icon (fuer appimagetool im AppDir-Wurzelverzeichnis)
cp "$ROOT/appimage/Axis_Kamera_Discovery/Axis_Kamera_Discovery.png" "$APPDIR/Axis_Kamera_Discovery.png"
cat > "$APPDIR/Axis_Kamera_Discovery.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Axis_Kamera_Discovery
GenericName=Axis_Kamera_Discovery
Comment=Findet Axis-Kameras im lokalen Netzwerk per Zeroconf
Exec=AppRun %u
Icon=Axis_Kamera_Discovery
Categories=Network;Utility;
Terminal=false
DESKTOP

# AppRun: setzt eigenstaendige Python/Tcl/Tk-Umgebung und waehlt GUI/CLI
cat > "$APPDIR/AppRun" <<APPRUN
#!/bin/bash
HERE="\$(dirname "\$(readlink -f "\$0")")"
export APPDIR="\$HERE"
export PYTHONHOME="\$HERE/usr"
export PYTHONDONTWRITEBYTECODE=1
export LD_LIBRARY_PATH="\$HERE/usr/lib\${LD_LIBRARY_PATH:+:\$LD_LIBRARY_PATH}"
# Tcl/Tk 9 betten ihre Script-Library per zipfs in die .so ein -> kein
# TCL_LIBRARY/TK_LIBRARY noetig (waere sogar fehleranfaellig).
PY="\$HERE/usr/bin/python$PY_XY"
case "\${1:-}" in
    cli) shift; exec "\$PY" "\$HERE/app/axis_kamera_discovery_cli.py" "\$@" ;;
    -*)  exec "\$PY" "\$HERE/app/axis_kamera_discovery_cli.py" "\$@" ;;
    *)   exec "\$PY" "\$HERE/app/axis_kamera_discovery_gui.py" "\$@" ;;
esac
APPRUN
chmod +x "$APPDIR/AppRun"

# --------------------------------------------------------------- Verschlanken
# Alles entfernen, was zur Laufzeit nicht gebraucht wird: die App vendort fertige
# Wheels und kompiliert nichts nach. Das drueckt das AppImage grob von ~58 MB auf
# ~20 MB.
echo "==== AppDir verschlanken ===="
PYLIB="$PREFIX/lib/python$PY_XY"

# (a) Statische Bibliotheken + C-Header -- nur zum Kompilieren noetig
#     (u. a. das 69-MB-libpython3.14.a im config-Verzeichnis).
find "$PREFIX" -name '*.a' -delete 2>/dev/null || true
rm -rf "$PREFIX/include" 2>/dev/null || true

# (b) Handbuchseiten/Doku.
rm -rf "$PREFIX/share/man" "$PREFIX/share/doc" 2>/dev/null || true

# (c) Ungenutzte Stdlib-Teile: IDLE-IDE, pip-Bootstrap, pydoc-Daten, turtle-Demo,
#     tkinter-Tests und alle Testsuiten. Zusaetzlich: pydoc/unittest (kein Test-
#     Framework/Hilfe-System zur Laufzeit), _pyrepl (interaktive REPL), Build-
#     Konfiguration (nur zum Kompilieren von Erweiterungen).
rm -rf "$PYLIB/idlelib" "$PYLIB/ensurepip" "$PYLIB/pydoc_data" \
       "$PYLIB/turtledemo" "$PYLIB/tkinter/test" "$PYLIB/unittest" \
       "$PYLIB/_pyrepl" "$PYLIB/config-$PY_XY"* 2>/dev/null || true
rm -f  "$PYLIB/pydoc.py" 2>/dev/null || true
rm -rf "$PYLIB/test" "$PYLIB/"*/test "$PYLIB/"*/tests 2>/dev/null || true

# (d) Test-/Beispiel-C-Extensions und ungenutzte C-Module in lib-dynload:
#     _decimal (faellt auf _pydecimal zurueck), CJK-Codecs (jp/hk/cn/kr/tw/iso2022 -
#     nur de/en + ASCII/UTF-8 im Einsatz), _remote_debugging.
find "$PYLIB/lib-dynload" \( -name '_test*' -o -name '_xxtest*' \
       -o -name 'xxlimited*' -o -name '_ctypes_test*' -o -name '_decimal.*' \
       -o -name '_codecs_jp.*' -o -name '_codecs_hk.*' -o -name '_codecs_cn.*' \
       -o -name '_codecs_kr.*' -o -name '_codecs_tw.*' -o -name '_codecs_iso2022.*' \
       -o -name '_remote_debugging.*' \) -delete 2>/dev/null || true

# (e) Tcl-Erweiterungen ohne Tk-Bezug (DB-Connectivity, incrTcl, Thread-Paket)
#     und die Tk-Demos.
rm -rf "$PREFIX"/lib/itcl* "$PREFIX"/lib/tdbc* \
       "$PREFIX"/lib/sqlite* "$PREFIX"/lib/thread* \
       "$PREFIX"/lib/tk*/demos 2>/dev/null || true

# (e2) pycryptodomex: nur AES/SHA1/KDF/Util wird gebraucht (fuer die AES-ZIP-
#      Benutzerlisten via pyzipper). Asymmetrik/Signaturen/Testsuite/Big-Int-Math
#      entfernen (spart ~4 MB).
rm -rf "$SITE"/Cryptodome/PublicKey "$SITE"/Cryptodome/SelfTest \
       "$SITE"/Cryptodome/Signature "$SITE"/Cryptodome/Math \
       "$SITE"/Cryptodome/IO 2>/dev/null || true

# (f) Debug-Symbole aus allen ELF-Objekten strippen (--strip-unneeded behaelt die
#     dynamischen Symbole -> Laufzeit unveraendert). AUSNAHME: libtcl*/libtk* --
#     Tcl 9 haengt seine Script-Library als zipfs an die .so an; strip wuerde
#     diese Daten abschneiden ("Cannot find a usable init.tcl").
find "$PREFIX" \( -name '*.so' -o -name '*.so.*' \) \
     ! -name '*tcl*' ! -name '*tk*' \
     -exec strip --strip-unneeded {} + 2>/dev/null || true
strip --strip-unneeded "$PREFIX/bin/python$PY_XY" 2>/dev/null || true

find "$PREFIX" -name "__pycache__" -type d -prune -exec rm -rf {} + 2>/dev/null || true

# --------------------------------------------------------------- 8. AppImage packen
echo "==== AppImage packen ===="
AIT="$BUILD/appimagetool-x86_64.AppImage"
dl "https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage" "$AIT"
chmod +x "$AIT"

VERSION="$(python3 "$ROOT/bump_version.py" --print)"
# Die AppImage landet ausschliesslich in dist/ - neben den Windows-.exe liegen
# dort alle Release-Artefakte. release.sh zieht sie von dort.
DIST="$ROOT/dist"
mkdir -p "$DIST"
OUT="$DIST/Axis_Kamera_Discovery-${VERSION}-x86_64.AppImage"
# Version in die .desktop schreiben: GearLever & Co. lesen die installierte
# Fassung aus X-AppImage-Version. Fehlt sie, zeigt GearLever "Not specified"
# und kann nicht erkennen, dass ein neueres Release vorliegt.
grep -q '^X-AppImage-Version=' "$APPDIR/Axis_Kamera_Discovery.desktop" \
  || echo "X-AppImage-Version=${VERSION}" >> "$APPDIR/Axis_Kamera_Discovery.desktop"
# Update-Information fuer AppImageUpdate/GitHub-Updater: neuestes GitHub-Release +
# zsync (Delta-Update). Slug = oeffentliches Spiegel-Repo (nennt die App ohnehin).
# appimagetool bettet die Info ein und laesst zsyncmake die .zsync erzeugen. ACHTUNG:
# zsyncmake schreibt sie ins AKTUELLE Verzeichnis (hier $ROOT) mit dem Basisnamen der
# AppImage -- NICHT neben $OUT in dist/. Darum nach jedem Lauf einsammeln.
UPDINFO="gh-releases-zsync|odomiel|Axis_Kamera_Discovery|latest|Axis_Kamera_Discovery-*-x86_64.AppImage.zsync"
_zsync_einsammeln() {
    # zsyncmake legt die .zsync im CWD ($ROOT) ab; hierher nach dist/ holen.
    # Immer Exit 0 zurueckgeben - fehlt die stray-Datei, wuerde das '&&' sonst
    # unter 'set -e' das Skript abbrechen (vor der Retry-/Warn-Logik unten).
    local stray="$ROOT/$(basename "$OUT").zsync"
    [ -f "$stray" ] && mv -f "$stray" "$OUT.zsync"
    return 0
}
# Altes Image + alte .zsync (auch stray in $ROOT) ZUERST entfernen: sonst taeuscht
# eine zuruckgebliebene .zsync eines frueheren Laufs unten einen Erfolg vor, obwohl
# appimagetool in diesem Lauf keine erzeugt hat -- und sie passt nicht zum neuen
# (nicht byte-identischen) Image. So spiegelt die Existenzpruefung nur DIESEN Lauf.
rm -f "$OUT" "$OUT.zsync" "$ROOT/$(basename "$OUT").zsync"
ARCH=x86_64 "$AIT" --appimage-extract-and-run -u "$UPDINFO" "$APPDIR" "$OUT" 2>&1 | tail -5
_zsync_einsammeln
# appimagetool ueberspringt die .zsync leise, wenn zsyncmake gerade nicht greift
# (schon vorgekommen). Ohne .zsync koennen AppImageUpdate/GearLever nicht per
# Delta aktualisieren -> Fehlen erkennen, einmal erneut versuchen, sonst laut warnen.
if [ ! -f "$OUT.zsync" ]; then
    echo ">> .zsync fehlt nach dem Packen - erneuter Versuch ..."
    ARCH=x86_64 "$AIT" --appimage-extract-and-run -u "$UPDINFO" "$APPDIR" "$OUT" 2>&1 | tail -5
    _zsync_einsammeln
fi
# Letzter Rueckfall: der continuous-Build von appimagetool ueberspringt die .zsync-
# Erzeugung zeitweise ganz (beobachtet ab Build 295, 2025-12) -- obwohl ein lauffaehiges
# zsyncmake GEBUENDELT im appimagetool-AppImage liegt. Das dann extrahieren und die
# .zsync direkt erzeugen. Gleiche Form wie appimagetool: '-u <Basisname>' setzt die
# URL-/Filename-Zeile auf den AppImage-Basisnamen (so lesen es gh-releases-zsync und die
# Header frueherer Releases); '-o' schreibt direkt nach dist/, kein stray im CWD.
if [ ! -f "$OUT.zsync" ]; then
    echo ">> .zsync weiter fehlend - erzeuge sie mit dem gebuendelten zsyncmake ..."
    rm -rf "$BUILD/_zsyncmake"
    ( cd "$BUILD" && mkdir -p _zsyncmake && cd _zsyncmake \
        && "$AIT" --appimage-extract 'usr/bin/zsyncmake' >/dev/null 2>&1 ) || true
    ZSM="$BUILD/_zsyncmake/squashfs-root/usr/bin/zsyncmake"
    if [ -x "$ZSM" ]; then
        "$ZSM" -u "$(basename "$OUT")" -o "$OUT.zsync" "$OUT" 2>&1 | tail -2 || true
    else
        echo ">> gebuendeltes zsyncmake nicht gefunden ($ZSM)."
    fi
    rm -rf "$BUILD/_zsyncmake"
fi
# Convenience-Symlink auf die aktuelle Version - ebenfalls in dist/ (relatives Ziel).
ln -sfn "$(basename "$OUT")" "$DIST/Axis_Kamera_Discovery-x86_64.AppImage"

if [ -f "$OUT.zsync" ]; then
    echo ">> zsync: $OUT.zsync"
else
    echo ">> WARNUNG: .zsync wurde NICHT erzeugt - auch der zsyncmake-Rueckfall griff"
    echo ">>          nicht. GearLever/AppImageUpdate-Updates eingeschraenkt."
fi

echo ">> Fertig: $OUT"
