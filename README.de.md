<p align="center">
  <img src="appimage/Axis_Kamera_Discovery/Axis_Kamera_Discovery.png" alt="Axis_Kamera_Discovery Icon" width="96">
</p>

<h1 align="center">Axis_Kamera_Discovery</h1>

<p align="center">
  <b>Findet Axis-Netzwerkkameras im LAN per Zeroconf/mDNS und konfiguriert sie über die VAPIX-API.</b><br>
  Tkinter-GUI + CLI – als standalone AppImage (gebündeltes Python 3.14 + Tcl/Tk 9) und Windows-EXE.
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/odomiel/Axis_Kamera_Discovery" alt="Lizenz: GPL-3.0-or-later"></a>
  <a href="https://github.com/odomiel/Axis_Kamera_Discovery/releases"><img src="https://img.shields.io/github/v/release/odomiel/Axis_Kamera_Discovery" alt="Aktuelles Release"></a>
  <a href="https://github.com/odomiel/Axis_Kamera_Discovery/releases"><img src="https://img.shields.io/badge/platform-Linux%20x86__64%20%7C%20Windows%2011-lightgrey" alt="Plattformen"></a>
  <img src="https://img.shields.io/badge/python-3.14-blue" alt="Python 3.14">
  <img src="https://img.shields.io/badge/Tcl%2FTk-9.0-blue" alt="Tcl/Tk 9">
</p>

<p align="center">
  <a href="README.md">English version</a>
</p>

---

## Inhaltsverzeichnis

- [Über das Projekt](#über-das-projekt)
- [Funktionen](#funktionen)
- [Voraussetzungen](#voraussetzungen)
- [Schnellstart](#schnellstart)
- [GUI](#gui)
- [CLI](#cli)
- [Versionsschema](#versionsschema)
- [Projektstruktur](#projektstruktur)
- [Changelog](#changelog)
- [Lizenz](#lizenz)

---

## Über das Projekt

Axis_Kamera_Discovery findet **Axis-Netzwerkkameras** im lokalen Netz per Zeroconf/mDNS
(`_axis-video._tcp.local.`) und zeigt sie mit folgenden Spalten an:

| Spalte | Inhalt |
|---|---|
| Name | Kameratyp/Modell (ohne Seriennummer) |
| IP Adresse: Zeroconfig | Link-Local-/Zeroconf-Adresse (`169.254.x.x`) |
| IP Adresse: Konfiguriert | konfigurierte (reguläre) IP-Adresse |
| IPv6 Adresse | erkannte IPv6-Adresse(n) der Kamera (z. B. `fe80::…`) |
| Port | HTTP-Port |
| Hostname | mDNS-Hostname |
| MAC-Adresse/Seriennummer | MAC bzw. Seriennummer |

Das Projekt enthält zwei Oberflächen mit **identischem Funktionsumfang**:

- **GUI** (`axis_kamera_discovery_gui.py`) – grafische Tkinter-Oberfläche
- **CLI** (`axis_kamera_discovery_cli.py`) – Kommandozeilen-Werkzeug

Beide lassen sich als **eigenständiges AppImage** bündeln, das ein komplettes
Python 3.14 inklusive **Tcl/Tk 9** sowie alle Abhängigkeiten mitbringt und damit
**unabhängig von der System-Installation** läuft.

---

## Funktionen

| Funktion | GUI | CLI |
|---|---|---|
| Kamera-Suche per Zeroconf/mDNS | „Suchen"-Button | Standardaktion |
| Kamera manuell über IP hinzufügen | „Suchen"-Button ▸ „Kamera manuell hinzufügen…" | – |
| Such-Dauer einstellbar | Feld „Dauer (s)" | `--timeout/-t` |
| Ergebnis-Tabelle anzeigen | immer | `--show/-s` |
| Export als Texttabelle | Dialog (`.txt`) | `-o datei.txt` |
| Export als CSV | Dialog (`.csv`) | `-o datei.csv` / `--format csv` |
| Export (nur sichtbare Spalten) | immer (GUI: nur eingeblendete Spalten) | immer (CLI: alle Spalten) |
| Wiederholte Suche (Auto-Refresh) | Checkbox + Intervall | `--watch/-w SEKUNDEN` |
| Kamera-Weboberfläche im Browser öffnen | Doppelklick auf Zeile | `--open` |
| Kamera-IP ändern (DHCP/fest, Mehrfachauswahl) | „Kamera Einstellungen" | `set-ip` / `set-dhcp` |
| IPv6 einstellen (auto/fest/aus) & auslesen | „Kamera Einstellungen" | `set-ipv6` / `ipv6-show` |
| Zeitzone setzen & auslesen (Time API, IANA; AXIS OS 13) | „Kamera Einstellungen" | `set-timezone` / `timezone-show` |
| Benutzer/ONVIF-Benutzer anlegen oder Passwort ändern | „Kamera Einstellungen" | `user-add`/`user-passwd`/`onvif-add`/`onvif-passwd` |
| Benutzer/ONVIF-Benutzer aus Text- oder verschlüsselter AES-ZIP-Datei importieren (Stapel) | „Kamera Einstellungen" | `user-import`/`onvif-import` |
| Firmware-Update (Mehrfachauswahl) | „Kamera Einstellungen" | `firmware` |
| ADM-Konfigurationsdatei anwenden | „Kamera Einstellungen" | `config` |
| Konfiguration auslesen & als ADM-`.cfg` speichern | „Kamera Einstellungen" | `config-export` |
| Geräte-Sicherung anlegen & einspielen (AXIS OS 11.8+, `.json`) | „Kamera Einstellungen" | `backup` / `backup-restore` |
| Dark Mode (heller/dunkler Modus) | Einstellungen → Checkbox „Dark Mode" | – |
| Sprache (Deutsch/Englisch) | Einstellungen → Radiobuttons | – |
| Version anzeigen | im Fenstertitel | `--version/-v` |

---

## Voraussetzungen

- **Nutzung des AppImage:** keine – nur Linux x86_64 (FUSE2 empfohlen).
- **Direkt aus dem Quellcode:** Python 3 mit den Paketen `zeroconf` und
  `prettytable` sowie Tkinter (`python3-tk`).
- **AppImage selbst bauen:** C-Compiler (`gcc`/`make`), X11- und
  Xft-/fontconfig-/freetype-Dev-Header sowie Internetzugang. Tcl 9, Tk 9 und
  Python 3.14 werden aus dem Quellcode kompiliert (dauert einige Minuten).

---

## Schnellstart

### AppImage (Linux)

```bash
# Herunterladen unter https://github.com/odomiel/Axis_Kamera_Discovery/releases
chmod +x Axis_Kamera_Discovery-*-x86_64.AppImage
./Axis_Kamera_Discovery-*-x86_64.AppImage          # GUI
./Axis_Kamera_Discovery-*-x86_64.AppImage --version # CLI
```

Selbst bauen (Tcl/Tk 9 + Python 3.14 aus Quellcode):

```bash
./build_appimage.sh
./dist/Axis_Kamera_Discovery-x86_64.AppImage        # GUI (Symlink auf aktuelle Version)
```

Beim Build entstehen – alle Artefakte liegen im Ordner `dist/`:

- `dist/Axis_Kamera_Discovery-<version>-x86_64.AppImage` – versioniertes Artefakt
- `dist/Axis_Kamera_Discovery-<version>-x86_64.AppImage.zsync` – Delta-Update-Datei (GearLever/AppImageUpdate)
- `dist/Axis_Kamera_Discovery-x86_64.AppImage` – Symlink auf die aktuelle Version

### Windows (.exe)

Für Windows 11 gibt es eine **funktionsgleiche** Variante (zwei One-File-Exes:
GUI + CLI) im [Release-Bereich](https://github.com/odomiel/Axis_Kamera_Discovery/releases),
gebaut mit PyInstaller. Anleitung und CI-Workflow: siehe [`BUILD_WINDOWS.md`](BUILD_WINDOWS.md).

---

## GUI

Start ohne Argumente öffnet das Fenster:

```bash
./dist/Axis_Kamera_Discovery-x86_64.AppImage
# oder direkt aus dem Quellcode:
python3 axis_kamera_discovery_gui.py
```

Bedienung:

- **Suchen** – startet die Suche im Hintergrund (Fenster bleibt bedienbar).
  „Suchen" ist ein **Split-Button**: der direkt anliegende **Pfeil-Teil** öffnet
  den Unterpunkt **„Kamera manuell hinzufügen…"**: fügt eine Kamera über ihre IP-Adresse hinzu (Name/Port/Hostname
  optional), die die Suche nicht findet – etwa in einem anderen Subnetz oder wenn
  mDNS blockiert ist. Der Eintrag landet als Zeile in der Tabelle (nutzbar für
  „Kamera Einstellungen") und **bleibt auch nach einer erneuten Suche erhalten**;
  wird dieselbe IP später per mDNS gefunden, ersetzt der Fund den manuellen Eintrag.
- **Dauer (s)** – Suchdauer (1–60 s, Standard 10).
- **Auto-Refresh** + **alle (s)** – wiederholt die Suche automatisch im
  eingestellten Intervall (5–3600 s).
- **Hinweis in Rot** – "Nutzung des Programms auf eigene Gefahr" (zwischen Auto-Refresh und Progressbar). Auto-Refresh-Status, Intervall und
  Such-Dauer werden gespeichert (`settings.json`) und beim nächsten Start wieder
  hergestellt; war Auto-Refresh aktiv, läuft die Suche automatisch weiter.
- **Spaltenbreiten** passen sich nach jeder Suche automatisch an den breitesten
  Inhalt (inkl. Überschrift) an.
- **Klick auf eine Spaltenüberschrift** – sortiert die Tabelle nach dieser
  Spalte; erneuter Klick kehrt die Richtung um (auf-/absteigend, Pfeil ▲/▼).
  Port wird numerisch, IP-Adressen werden nach Oktetten sortiert.
- **Doppelklick** auf eine Zeile – öffnet `http://<IP>` (Weboberfläche der
  Kamera) im Browser.
- **Exportieren…** – speichert die Ergebnisse als CSV oder Texttabelle
  (Format folgt der gewählten Dateiendung). **Nur die aktuell eingeblendeten
  Spalten werden exportiert** (über "Spalten…" einstellbar).
- **Kamera Einstellungen** (Button links neben „Einstellungen") – ändert
  Einstellungen an den in der Liste **markierten** Kameras (Mehrfachauswahl
  möglich). Öffnet einen Dialog mit Zugangsdaten (Benutzer/Passwort,
  Verbindung `auto`/`https`/`http`, optionaler Port, Timeout) und einem
  „Verbindung testen"-Knopf (lesend, ohne Änderung). Der Dialog hat Reiter für
  die einzelnen Aktionen:
  - **IP-Adresse** ändern in drei Varianten: *Auf DHCP umstellen*,
    *Feste IP ab Start-IP fortlaufend* (vergibt fortlaufende Adressen) oder
    *Pro Kamera einzeln* (je Kamera ein eigenes IP-Feld). Vor dem Senden
    werden Adressen, Subnetzmaske und Gateway geprüft (gültige IPv4, keine
    Netz-/Broadcast-Adresse, zusammenhängende Maske, Gateway im selben Subnetz,
    keine doppelt vergebene IP) – so landet keine Kamera durch einen Tippfehler
    unerreichbar im Netz.
  - **IPv6-Adresse** einstellen in drei Varianten: *Automatisch* (per
    SLAAC/Router-Advertisement vergebene Adressen), *Feste IPv6-Adresse*
    (manuelle Adresse mit Präfix, z. B. `2001:db8::10/64`, optional Gateway) oder
    *IPv6 deaktivieren*. Der Knopf *Aktuelle IPv6-Konfiguration auslesen* zeigt –
    rein lesend – den aktuellen Status und die vergebenen Adressen der markierten
    Kamera(s) (über `param.cgi`, Gruppe `Network.IPv6`).
  - **Zeitzone** – setzt die Zeitzone der markierten Kamera(s) über die **Time
    API** (`POST time.cgi`, `setTimeZone`, ab AXIS OS 9.30) mit einem **IANA-Namen**
    (z. B. `Europe/Berlin`). Das ersetzt den in **AXIS OS 13 entfernten**
    `param.cgi`-Parameter `Time.POSIXTimeZone`; die Sommerzeit wird anhand des
    IANA-Namens automatisch angewandt. Die Auswahlliste ist frei editierbar und mit
    den Zonen der Python-`zoneinfo`-Datenbank vorbefüllt (mit kleinem Fallback);
    *Von erster Kamera laden* holt – rein lesend – die aktuelle Zone und die vom
    Gerät selbst unterstützten Zonen.
  - **Benutzer** – regulären Axis-Benutzer *anlegen* (mit Rolle
    Administrator/Operator/Viewer) oder *Passwort ändern*. Ist die Kamera noch
    im **Auslieferungszustand**, hilft die Checkbox *Auslieferungszustand*: Sie
    probiert für den Zugriff zuerst „ohne Anmeldung" (moderne werksneue Geräte)
    und dann gängige **Standard-Zugangsdaten** (root/pass, root/root, …; ältere
    Geräte wie die M7001 antworten auf root/pass). Der (Erst-)Benutzer wird in
    diesem Fall als **Administrator** angelegt; im Ergebnis steht, welcher Zugang
    funktioniert hat. Das gilt auch für *Passwort ändern* (z. B. das
    Standard-Passwort von `root` ersetzen). Zur **Ersteinstellung** genügt für
    **alle** Kameratypen derselbe Ablauf: Checkbox *Auslieferungszustand*
    anhaken, *Benutzer anlegen* mit Benutzer `root` + Passwort. Das Tool wählt
    automatisch den passenden Weg:
    - **Moderne Kameras** (AXIS OS, kein Standardkonto): legt den Erstadmin
      unauthentifiziert als Administrator an (intern `grp=root`, ohne `comment`,
      wie von AXIS OS gefordert).
    - **Ältere Kameras** (z. B. M7001, antworten auf `root/pass`): da `root`
      bereits existiert, wird stattdessen automatisch dessen Passwort gesetzt.

    Über *Benutzerliste wählen und anlegen…* lassen sich außerdem **mehrere
    Benutzer auf einmal aus einer Textdatei importieren**. Eine Zeile je
    Benutzer: `Name,Passwort,Rolle` – die Rolle ist optional (Standard
    `viewer`), gültig sind `administrator`/`operator`/`viewer`. Passwörter mit
    Komma in `"…"` setzen, Zeilen mit `#` sind Kommentare. Die angehakte Option
    *Auslieferungszustand* gilt auch für den Import (legt dann als Administrator
    an). Jeder Benutzer wird auf allen markierten Kameras angelegt; das Ergebnis
    wird je Kamera/Benutzer protokolliert.
    Damit die Passwörter **nicht im Klartext** auf der Platte liegen müssen, kann
    statt der `.txt`/`.csv` auch ein **passwortgeschütztes ZIP** (AES-256) gewählt
    werden; das Archiv-Passwort wird dann abgefragt. Ein solches ZIP legt man
    bequem von Hand an – Windows: **7-Zip** (Rechtsklick → *Hinzufügen…*, Format
    *zip*, Verschlüsselung *AES-256*, Passwort setzen); Linux: `7z a -tzip -mem=AES256
    -p benutzer.zip benutzer.txt` (Paket *p7zip*) oder ein Archivmanager mit
    AES-ZIP. (Hinweis: die Kamera benötigt das Passwort zum Anlegen im Klartext –
    das ist beim Anlegen technisch unvermeidbar; das ZIP verhindert lediglich die
    dauerhafte Klartextdatei.)
  - **ONVIF-Benutzer** – ONVIF-Benutzer *anlegen* (Stufe
    Administrator/Operator/User) oder *Passwort ändern*. Auch hier ist über
    *Benutzerliste wählen und anlegen…* ein **Stapel-Import aus einer Textdatei**
    möglich (`Name,Passwort,Stufe`; Stufe optional, Standard `User`; gültig
    `Administrator`/`Operator`/`User`).

  - **Firmware** – spielt eine Firmware-Datei (`.bin`) auf die markierten
    Kameras (moderne JSON-API `firmwaremanagement.cgi`, mit Rückfall auf das
    ältere `firmwareupgrade.cgi`). ⚠️ Die Firmware muss zum Kameramodell passen;
    nur Kameras gleichen Modells gemeinsam auswählen. Der Vorgang dauert einige
    Minuten, danach startet die Kamera neu. Optional „factory default".

  - **Konfiguration** – wendet eine Konfigurationsdatei (`.cfg`) aus dem Axis
    Device Manager an. Nach der Auswahl zeigt der Dialog Modell, Firmware und
    Anzahl der enthaltenen Parameter/Profile (und ob eine **Bewegungserkennung
    (VMD4)** enthalten ist). Die enthaltenen Parameter werden per `param.cgi`
    gesetzt; per Häkchen lassen sich zusätzlich die **Stream-Profile** übernehmen
    (einheitlich über `param.cgi`): gleichnamige vorhandene Profile werden
    **überschrieben**, neue angelegt. Schreibgeschützte `Properties.*`-Parameter
    werden dabei automatisch übersprungen (neuere Firmware wies sonst den gesamten
    Batch ab). **Einzelne vom Gerät abgelehnte Parameter** (z. B. in neuerer Firmware
    wie **AXIS OS 13** entfernte/obsolete Parameter wie `Time.POSIXTimeZone`) lassen
    den Import nicht mehr scheitern: Wird der Sammel-Aufruf abgelehnt, werden die
    Parameter **einzeln** angewendet, die gültigen übernommen und die abgelehnten
    übersprungen und im Ergebnis genannt. Enthält die Datei eine **Bewegungserkennung
    (VMD4)**, kann diese –
    ebenfalls per Häkchen – über die VMD4-Steuer-API mit angewendet werden (die
    VMD-Anwendung wird bei Bedarf zuvor gestartet). Die Datei sollte zum Modell
    passen.

    Im selben Reiter lässt sich umgekehrt die **Konfiguration einer Kamera
    auslesen und als ADM-`.cfg` speichern**: „Aus Kamera auslesen und
    speichern…" liest die komplette Parameterliste der **ersten markierten**
    Kamera. Anschließend öffnet sich ein Auswahl-Dialog, in dem die zu
    speichernden Parameter per Häkchen an-/abgewählt und über ein **Suchfeld**
    gefiltert werden können („Alle/Keine (gefiltert)" wirkt auf die aktuell
    angezeigten Treffer); optional werden die **Stream-Profile** und – falls auf
    der Kamera vorhanden – die **Bewegungserkennung (VMD4)** mitgespeichert.
    ⚠️ Ein vollständiger Export enthält auch geräte­spezifische bzw. nur lesbare
    Werte (z. B. Seriennummer/MAC) – für die Übertragung auf **andere** Kameras
    nur passende Parameter auswählen. Die erzeugte Datei ist wieder über
    „Konfiguration" anwendbar.

  - **Geräte-Sicherung** – legt eine **vollständige Geräte-Sicherung** an bzw.
    spielt sie wieder ein (das JSON-Format aus AXIS OS „System > Wartung",
    ab **AXIS OS 11.8**, über die Device-Configuration-API `/config/rest/$export`
    bzw. `$import`). „Sicherung der **ersten** Kamera speichern…" liest die
    komplette Konfiguration der ersten markierten Kamera und schreibt sie als
    `.json`. „Sicherung einspielen" wählt eine `.json`-Datei und wendet sie auf
    **alle** markierten Kameras an – wahlweise im Modus **Zusammenführen** (nur
    gesicherte Werte überschreiben) oder **Zurücksetzen** (betroffene Bereiche auf
    Standard, dann Sicherung). Anders als die ADM-`.cfg` (eine auswählbare
    Parameter-Vorlage für den Rollout) ist eine Geräte-Sicherung ein
    **geräte­spezifisches Voll­abbild** (u. a. IP, Hostname, Ereignisregeln, Zeit,
    Benutzerverwaltung). ⚠️ **Passwörter sind aus Sicherheitsgründen nicht
    enthalten** und werden nicht wiederhergestellt; auf mehrere Kameras angewandt
    drohen IP-/Namenskonflikte, und die Kamera kann sich nach dem Einspielen selbst
    neu starten.

  Die Aufrufe laufen über die Axis-VAPIX-API bzw. den ONVIF-Dienst (HTTPS mit
  selbstsignierten Zertifikaten wird unterstützt); das Ergebnis wird je Kamera
  angezeigt.
- **Einstellungen** (Menü-Button rechts neben „Exportieren") mit den Einträgen:
  - **Spalten…** – öffnet einen Dialog mit einer Checkbox je Tabellenspalte;
    abgewählte Spalten werden ausgeblendet. Die Auswahl wird in `settings.json`
    gespeichert (mindestens eine Spalte bleibt sichtbar).
  - **Dark Mode** – Checkbox; angehakt schaltet die Oberfläche auf den dunklen
    Modus um, ohne Haken gilt der helle Modus. Die Oberfläche nutzt das moderne
    **Sun-Valley-Design** (Windows-11-Look, Hell/Dunkel).
  - **Sprache** – Radiobuttons für „Deutsch" und „Englisch"; die Auswahl wird
    in `settings.json` gespeichert und beim nächsten Start wiederhergestellt. Die Einstellung bleibt über
    Neustarts erhalten – sie wird in der gemeinsamen Einstellungsdatei
    `~/.config/axis_kamera_discovery/settings.json` (bzw. `$XDG_CONFIG_HOME`) abgelegt,
    in der auch künftige Einstellungen gespeichert werden. Übersetzt ist jetzt die
    **gesamte** Oberfläche – neben dem Hauptfenster auch der Dialog „Kamera
    Einstellungen" (alle Reiter, Meldungen und Statustexte) sowie der Parameter-
    Auswahldialog des Konfigurations-Exports.
  - **Info** – Programmname und Version
  - **Hilfe** – zeigt diese README in einem Fenster
  - **Lizenzen** – zeigt `THIRD_PARTY_LICENSES.md` (Lizenzen der gebündelten
    Komponenten) in einem Fenster

---

## CLI

Über das AppImage wird das CLI mit dem Schlüsselwort `cli` **oder** einfach
durch Angabe eines Flags aufgerufen:

```bash
./Axis_Kamera_Discovery-x86_64.AppImage cli --help
./Axis_Kamera_Discovery-x86_64.AppImage --show          # Flag genügt -> CLI

# Direkt aus dem Quellcode:
python3 axis_kamera_discovery_cli.py --help
```

### Optionen

| Option | Beschreibung |
|---|---|
| `-o, --output DATEI` | Ergebnisse in Datei exportieren |
| `-f, --format {txt,csv}` | Exportformat erzwingen (sonst aus Dateiendung, Standard `txt`) |
| `-t, --timeout SEKUNDEN` | Such-Dauer (Standard 10) |
| `-w, --watch SEKUNDEN` | Suche im Intervall wiederholen (Abbruch mit `Ctrl+C`) |
| `--open` | gefundene Kameras im Browser öffnen (je IP einmal) |
| `-s, --show` | Ergebnis-Tabelle in der Konsole anzeigen |
| `-v, --version` | Version anzeigen |
| `-h, --help` | Hilfe anzeigen |

### Beispiele

```bash
# Einmalige Suche, Tabelle in der Konsole
python3 axis_kamera_discovery_cli.py --show

# 15 Sekunden suchen und als CSV exportieren
python3 axis_kamera_discovery_cli.py -t 15 -o kameras.csv

# Als Texttabelle exportieren (Format per Flag erzwungen)
python3 axis_kamera_discovery_cli.py -o kameras.txt -f txt

# Alle 30 Sekunden suchen und Ergebnis anzeigen
python3 axis_kamera_discovery_cli.py --watch 30 --show

# Gefundene Kameras im Browser öffnen
python3 axis_kamera_discovery_cli.py --open

# Über das AppImage
./Axis_Kamera_Discovery-x86_64.AppImage cli -t 20 -o kameras.csv
```

### Kamera-Konfiguration (Unterbefehle)

Dieselben Aktionen wie im GUI-Dialog „Kamera Einstellungen" stehen als
Unterbefehle bereit. Jeder nimmt **eine oder mehrere Ziel-IPs** und gemeinsame
Verbindungsoptionen: `-u/--user` (Standard `root`), `-p/--password` (ohne Angabe
wird interaktiv gefragt), `--scheme {auto,https,http}`, `--port`, `--conn-timeout`,
`--allow-basic` (Basic-Auth über **unverschlüsseltes HTTP** erlauben – unsicher,
Passwort im Klartext; nur für sehr alte Geräte, die ausschließlich Basic/HTTP können)
und `--no-pinning` (Zertifikats-Pinning für diese Aktion abschalten).

**Zertifikats-Pinning (TOFU):** Beim ersten HTTPS-Kontakt wird der SHA‑256‑Finger­abdruck
des Kamerazertifikats pro Ziel-IP in `known_certs.json` (neben `settings.json`)
gespeichert und bei jeder weiteren Verbindung verglichen. Weicht er ab, wird die
Verbindung **abgebrochen, bevor Zugangsdaten gesendet werden** (Schutz vor einem
untergeschobenen Gerät); zudem erfolgt für eine gepinnte IP kein Rückfall auf
unverschlüsseltes HTTP (Downgrade-Schutz). Nach einem Firmware-Update erzeugt die
Kamera oft ein neues Zertifikat – der alte Eintrag wird dann automatisch verworfen.
Verwaltung: GUI → Einstellungen → „Zertifikate verwalten…", CLI → `pins`.

Bei den passwortsetzenden Befehlen ist `--new-password` **optional**: ohne Angabe
wird das Passwort aus der Umgebungsvariablen `AXIS_NEW_PASSWORD` gelesen oder
verdeckt abgefragt – so steht es nicht in der Prozessliste oder der Shell-History.

| Unterbefehl | Zweck | Wichtige Optionen |
|---|---|---|
| `set-ip` | feste IP setzen (genau **eine** Kamera-IP; Adresse/Maske/Gateway werden vorab geprüft) | `--new-ip` (Pflicht), `--mask`, `--gateway` |
| `set-dhcp` | auf DHCP umstellen | – |
| `set-ipv6` | IPv6 einstellen | `--mode auto\|manual\|off` (Pflicht), `--address` (mit Präfix, nur `manual`), `--router` |
| `ipv6-show` | aktuelle IPv6-Konfiguration auslesen | – |
| `set-timezone` | Zeitzone setzen (Time API, IANA) | `--timezone` (z. B. `Europe/Berlin`, Pflicht) |
| `timezone-show` | aktuelle Zeitzone auslesen | – |
| `user-add` | Benutzer anlegen | `--name`, `--new-password`, `--role`, `--factory` |
| `user-passwd` | Benutzer-Passwort ändern | `--name`, `--new-password` |
| `user-import` | Benutzer aus Textdatei anlegen | `--file` (Name,Passwort[,Rolle]; auch verschlüsseltes AES-ZIP → Passwortabfrage), `--factory` |
| `onvif-add` | ONVIF-Benutzer anlegen | `--name`, `--new-password`, `--level` |
| `onvif-passwd` | ONVIF-Passwort ändern | `--name`, `--new-password`, `--level` |
| `onvif-import` | ONVIF-Benutzer aus Textdatei anlegen | `--file` (Name,Passwort[,Stufe]) |
| `firmware` | Firmware aufspielen | `--file` (.bin), `--factory-default` |
| `config` | ADM-Konfiguration anwenden | `--file` (.cfg), `--no-profiles`, `--no-vmd4` |
| `config-export` | Konfiguration auslesen & als ADM-`.cfg` speichern | `--output`/`-o` (.cfg, Pflicht), `--grep` (Namens-Regex), `--no-profiles`, `--no-vmd4` |
| `backup` | Geräte-Sicherung (`.json`) einer Kamera speichern | `--output`/`-o` (.json, Pflicht) |
| `backup-restore` | Geräte-Sicherung (`.json`) auf Kamera(s) einspielen | `--file` (.json, Pflicht), `--import-type merge\|default` |
| `pins` | gespeicherte Kamera-Zertifikate (TOFU) anzeigen/vergessen (keine Kameraverbindung) | `--forget IP…`, `--forget-all` |

```bash
# IP zweier Kameras (Passwort wird abgefragt)
python3 axis_kamera_discovery_cli.py set-ip 192.168.0.90 --new-ip 192.168.0.50 --gateway 192.168.0.1

# IPv6: feste Adresse setzen bzw. aktuelle Konfiguration auslesen
python3 axis_kamera_discovery_cli.py set-ipv6 192.168.0.90 --mode manual --address 2001:db8::10/64 -p pw
python3 axis_kamera_discovery_cli.py ipv6-show 192.168.0.90 -p pw

# Zeitzone setzen bzw. aktuelle Zeitzone auslesen (Time API, IANA)
python3 axis_kamera_discovery_cli.py set-timezone 192.168.0.90 --timezone Europe/Berlin -p pw
python3 axis_kamera_discovery_cli.py timezone-show 192.168.0.90 -p pw

# Erstbenutzer auf werksneuer Kamera (ohne Anmeldung / Standard-Zugangsdaten)
python3 axis_kamera_discovery_cli.py user-add 192.168.0.90 --name root --new-password 'Geheim123' --factory

# Mehrere Benutzer aus einer Textdatei anlegen (Name,Passwort[,Rolle] je Zeile)
python3 axis_kamera_discovery_cli.py user-import 192.168.0.50 192.168.0.51 --file benutzer.txt -p pw
# ONVIF-Benutzer als Stapel (Name,Passwort[,Stufe])
python3 axis_kamera_discovery_cli.py onvif-import 192.168.0.50 --file onvif.txt -p pw

# Firmware auf mehrere Kameras gleichen Modells
./Axis_Kamera_Discovery-x86_64.AppImage cli firmware 192.168.0.50 192.168.0.51 --file fw.bin -u root -p pw

# ADM-Konfiguration anwenden (inkl. Stream-Profile)
./Axis_Kamera_Discovery-x86_64.AppImage cli config 192.168.0.50 --file Konfig.cfg -p pw

# Konfiguration einer Kamera auslesen und als .cfg speichern
./Axis_Kamera_Discovery-x86_64.AppImage cli config-export 192.168.0.50 -o Konfig.cfg -p pw
# nur Netzwerk-Parameter exportieren (Namens-Regex), ohne Stream-Profile
./Axis_Kamera_Discovery-x86_64.AppImage cli config-export 192.168.0.50 -o Net.cfg -p pw --grep '^Network\.' --no-profiles

# Geräte-Sicherung anlegen (AXIS OS 11.8+) und wieder einspielen
./Axis_Kamera_Discovery-x86_64.AppImage cli backup 192.168.0.50 -o device_setting_M7104.json -p pw
./Axis_Kamera_Discovery-x86_64.AppImage cli backup-restore 192.168.0.50 --file device_setting_M7104.json -p pw
```

---

## Versionsschema

Format **`JJ.MM.TT`** (zweistelliges Jahr). Erscheinen an einem Tag mehrere
Releases, wird ein hochzählendes Suffix `b1`, `b2`, … angehängt
(z. B. `26.06.20`, dann `26.06.20b1`, `26.06.20b2`).

Gepflegt wird die Version über `bump_version.py`:

```bash
python3 bump_version.py --print     # aktuelle Version anzeigen
python3 bump_version.py --dry-run   # nächste Version berechnen (nicht schreiben)
python3 bump_version.py             # nächste Version setzen und in den Code schreiben

# Beim Build automatisch hochzählen:
./build_appimage.sh --bump
```

---

## Projektstruktur

```
axis_IP_Utility/
├── axis_kamera_discovery_cli.py        # Discovery-Kernlogik + CLI
├── axis_kamera_discovery_gui.py        # Tkinter-GUI (nutzt die Kernlogik)
├── bump_version.py              # Versionsverwaltung (JJ.MM.TT + bN)
├── build_appimage.sh            # Build (Tcl/Tk 9 + Python 3.14 aus Quellcode)
├── release.sh                   # Release: Tag + Forgejo-Release + AppImage-Asset
├── appimage/Axis_Kamera_Discovery/
│   └── Axis_Kamera_Discovery.png        # Icon für das AppImage
├── THIRD_PARTY_LICENSES.md      # Lizenzen der gebündelten Komponenten
├── LICENSE                      # GPL-3.0 Lizenztext
├── README.md                    # Englische Dokumentation (Standard)
└── README.de.md                 # Deutsche Dokumentation (diese Datei)
```

> Hinweis: `.tk9build/`, `*.AppImage` und `__pycache__/` sind per `.gitignore`
> vom Repository ausgeschlossen. Der Build erzeugt `AppRun` und den
> `.desktop`-Eintrag selbst.

---

## Changelog

<details>
<summary>Alle Versionen ein-/ausklappen</summary>

| Version | Änderungen |
|---|---|
| 26.12.30b1 | **Englisch ist jetzt die Standard-README:** `README.md` ist die englische Dokumentation, die deutsche liegt jetzt unter `README.de.md` (weiterhin im AppImage + Windows-Exes gebündelt; GitHub zeigt die englische README) |
| 26.12.30 | **Dokumentation überarbeitet:** README (deutsch + englisch) im modernen GitHub-Stil – Header mit Icon und Badges, Inhaltsverzeichnis, einklappbarer Changelog; Inhalte unverändert |
| 26.12.29b3 | **Release-Skript:** GitHub-Releases werden nicht mehr automatisch als Prerelease markiert, wenn die Version ein `bN`-Suffix hat – jedes Release ist vollwertig (`release.sh`) |
| 26.12.29b2 | **Englische README wird mit ausgeliefert:** `README.en.md` liegt jetzt auch im AppImage (`build_appimage.sh`) und in den Windows-Exes (PyInstaller-Spec) neben der deutschen `README.md` |
| 26.12.29b1 | **Englische README** (`README.en.md`) hinzugefügt – vollständige englische Übersetzung der Dokumentation inkl. Changelog, mit Querverweis in der deutschen README |
| 26.12.29 | **Rebuild mit aktualisierter Toolchain:** Das AppImage bündelt jetzt tatsächlich die gepinnten Updates **Python 3.14.11**, **Tcl/Tk 9.0.5**, **OpenSSL 3.5.10**, **libffi 3.8.3** sowie **zeroconf 0.154.1** und **wcwidth 0.9.6** (in den Pre-Build-Checks 26.12.03/26.12.10 vorbereitet). Rein unter der Haube, keine Verhaltensänderung am Programm |
| 26.12.10 | **Abhängigkeiten aktualisiert:** gebündeltes **Python 3.14.10 → 3.14.11**, **Tcl/Tk 9.0.4 → 9.0.5**, **libffi 3.8.2 → 3.8.3** (jeweils Patch-Release derselben Reihe; SHA-256 im Bauskript mitgezogen) und **zeroconf 0.154.0 → 0.154.1**. Rein unter der Haube, keine Verhaltensänderung am Programm |
| 26.12.03 | **Abhängigkeiten aktualisiert:** gebündeltes **OpenSSL 3.5.9 → 3.5.10** (Sicherheits-/Fehlerbehebungs-Patch derselben LTS-Reihe; SHA-256 im Bauskript gegen openssl.org geprüft) und **wcwidth 0.9.4 → 0.9.6**. Rein unter der Haube, keine Verhaltensänderung am Programm |
| 26.11.28 | **Abhängigkeit aktualisiert:** gebündeltes **libffi 3.8.1 → 3.8.2** (Fehlerbehebung innerhalb derselben Reihe; SHA-256-Prüfsumme im Bauskript mitgezogen). Rein unter der Haube, keine Verhaltensänderung am Programm |
| 26.11.23b2 | Das **Hamburger-Symbol (☰)** wird jetzt selbst gezeichnet – drei exakt gleich lange und gleich breite Striche – statt des Schrift-Glyphs, dessen Striche je nach Schriftart ungleich wirkten. Die Strichfarbe folgt dem Hell/Dunkel-Thema |
| 26.11.23b1 | **Werkzeugleiste: Hamburger-Menü statt Umbruch.** Reicht die Breite nicht für die Aktions-Schaltflächen (Exportieren, Kamera Einstellungen, Einstellungen), werden sie jetzt zu einem **Hamburger-Menü (☰)** am rechten Rand zusammengefasst, statt in eine zweite Zeile zu rutschen. Der rote **Hinweis** wandert wie bisher in die zweite Zeile, wenn der Platz in der ersten nicht reicht. Bei ausreichender Breite bleibt alles wie gewohnt in einer Zeile |
| 26.11.23 | **Responsive Oberfläche:** Die obere Werkzeugleiste **bricht jetzt automatisch in mehrere Zeilen um**, wenn das Fenster zu schmal wird – vorher überlappten bzw. verschwanden Schaltflächen (z. B. „Exportieren"/„Einstellungen") am rechten Rand. Die Aktions-Schaltflächen bleiben dabei rechtsbündig. Im Dialog **Kamera Einstellungen** dehnen sich die Eingabe- und Pfadfelder mit der Fensterbreite (die „Durchsuchen"-Schaltflächen bleiben stets sichtbar), und bei niedrigen Fenstern ist der gesamte Inhalt über eine **vertikale Bildlaufleiste / das Mausrad** erreichbar; ist das Fenster hoch genug, dehnt sich das Ergebnisfeld wie bisher |
| 26.11.17b1 | Der Such-Fortschrittsbalken ist jetzt ein **runder, sich drehender Spinner** (Kreis) statt eines Balkens. Rein optisch; die Animation läuft wie zuvor während der Kamerasuche und folgt dem Hell/Dunkel-Thema |
| 26.11.09 | **Sicherheitshärtung Teil 2 (Audit-Befunde 2b & 6):** (1) **Neues Passwort nicht mehr in der URL** – `user-add`/`user-passwd` senden die `pwdgrp.cgi`-Parameter (inkl. `pwd=`) jetzt im **POST-Body** statt in der Query, damit das Passwort nicht in den Zugriffsprotokollen von Proxys/Kameras landet; ältere Firmware, die nur GET beantwortet (HTTP 405/501), wird erkannt und **einmalig** auf die Query-Variante zurückgefallen (kein zweiter Anmeldeversuch → keine Brute-Force-Sperre). ONVIF war nie betroffen (Passwort im SOAP-Body). (2) **Lieferkette:** Der AppImage-Build **verifiziert jetzt alle Downloads per SHA-256** – die Toolchain-Tarballs (Tcl/Tk, Python, libffi, OpenSSL) gegen fest hinterlegte Prüfsummen (OpenSSL & Python zusätzlich gegen die Upstream-Angaben geprüft), die PyPI-Wheels gegen die in der PyPI-JSON hinterlegte Prüfsumme; letzteres sichert besonders den über ein DNS-Sinkhole umgeleiteten `files.pythonhosted.org`-Bezug ab. Stimmt ein Hash nicht, bricht der Build ab |
| 26.11.08b1 | **Zertifikats-Pinning (Trust-on-First-Use)** – die offene Runde aus der Sicherheitshärtung (Audit-Befund 3): Beim ersten HTTPS-Kontakt wird der SHA‑256‑Fingerabdruck des Kamerazertifikats pro Ziel-IP gemerkt (`known_certs.json`, Rechte 0600) und bei jeder weiteren Verbindung verglichen. Weicht er ab, wird die Verbindung **abgebrochen, bevor Zugangsdaten gesendet werden** – so lässt sich kein untergeschobenes Gerät mit dem Admin-Passwort füttern. Für eine gepinnte IP gibt es zudem **keinen Rückfall auf unverschlüsseltes HTTP** (Downgrade-Schutz), und nach einem Firmware-Update wird der alte Fingerabdruck automatisch verworfen. Verwaltung: GUI → Einstellungen → „Zertifikate pinnen (TOFU)" + „Zertifikate verwalten…", CLI → Unterbefehl `pins` (`--forget`/`--forget-all`) bzw. `--no-pinning` pro Aktion |
| 26.11.08 | **Sicherheitshärtung der Kameraverbindung** (aus einem Code-Audit): (1) **Basic-Auth über unverschlüsseltes HTTP wird abgelehnt** – bisher konnte ein Mithörer im LAN durch Verlangen von „Basic" das Admin-Passwort im Klartext abgreifen; Digest über HTTP bleibt erlaubt, für sehr alte Geräte lässt sich Basic/HTTP ausdrücklich freigeben (GUI: Einstellungen → „Basic-Auth über HTTP erlauben", CLI: `--allow-basic`). (2) **Kein HTTP-Rückfall bei passwortsetzenden Aktionen**: ist im Modus „auto" HTTPS nicht erreichbar (z. B. Port 443 blockiert), wird abgebrochen, statt das **neue** Passwort im Klartext über HTTP zu senden (betrifft reguläre **und** ONVIF-Benutzer). (3) CLI-`--new-password` ist jetzt **optional** – sonst `AXIS_NEW_PASSWORD` oder verdeckte Abfrage (nicht mehr in Prozessliste/History). (4) **CSV-Export maskiert Formelzeichen** (`= + - @`) in Gerätenamen (Schutz vor Formel-Injection in Excel/LibreOffice). (5) Geräte-Sicherung (`.json`) und `.cfg`-Export werden mit Rechten **0600** geschrieben. (6) Geräteantworten werden mit **Größenlimit** gelesen (Schutz vor Speicher-DoS). *Offen (eigene Runde):* Zertifikats-Pinning (TOFU). Außerdem gebündelte Wheels aktualisiert: **zeroconf 0.154.0**, **pycryptodomex 3.24.2** (übrige Komponenten unverändert) |
| 26.10.26 | Gebündelte Komponenten aktualisiert: **CPython 3.14.10** (von 3.14.8 – überspringt 3.14.9; Wartungs-/Sicherheitsreleases, beim AppImage-Build aus dem Quellcode kompiliert) und **wcwidth 0.9.4** (von 0.9.2). Übrige Komponenten unverändert und aktuell: OpenSSL 3.5.9, Tcl/Tk 9.0.4, libffi 3.8.0, zeroconf 0.151.5, ifaddr 0.2.0, prettytable 3.18.0, sv-ttk 2.6.1, pyzipper 0.4.0, pycryptodomex 3.24.1 |
| 26.10.18 | **Statische Test-Suite** (`tests/`, mit dem System-`python3` ohne Fremdpakete und ohne Build lauffähig: `python3 -m unittest discover -s tests -t .`, ~0,1 s). Sie prüft keine Laufzeit, sondern analysiert Verpackung und Module auf Invarianten, die erfahrungsgemäß auseinanderlaufen: Versionskonsistenz, Lizenz-/Abhängigkeits-Vollständigkeit (jedes gebündelte Wheel dokumentiert, Toolchain-Pins == `THIRD_PARTY_LICENSES.md`, Apache-2.0/LGPL-2.1-Volltexte vorhanden), Build-Skript-Zusagen (Tcl/Tk nicht gestrippt, CA-Bundle, Update-Info, `X-AppImage-Version`, zsync), `release.sh`-Spiegel-Tauglichkeit, **Spiegel-Hygiene** (keine `/home/`-Pfade oder Infrastruktur in versionierten Dateien), de/en-Übersetzungsvollständigkeit und „vapix nur Stdlib". Die Suite läuft jetzt **vor jedem AppImage-Build** (`build_appimage.sh`, vor dem teuren Kompilieren) – eine gebrochene Invariante bricht den Build sofort ab; `--ohne-tests` überspringt sie als Notbremse. Außerdem Wheels aktualisiert: **wcwidth 0.9.2**, **pycryptodomex 3.24.1** (übrige Komponenten unverändert und aktuell: CPython 3.14.8, OpenSSL 3.5.9, Tcl/Tk 9.0.4, libffi 3.8.0, zeroconf 0.151.5) |
| 26.10.04 | Gebündelte Komponenten aktualisiert: **CPython 3.14.8**, **OpenSSL 3.5.9**, **zeroconf 0.151.5**, **pycryptodomex 3.24.0** (übrige unverändert: Tcl/Tk 9.0.4, libffi 3.8.0, ifaddr 0.2.0, prettytable 3.18.0, wcwidth 0.9.1, sv-ttk 2.6.1, pyzipper 0.4.0). Wartungs-/Sicherheitsreleases, aus Quellcode kompiliert bzw. als aktuelle PyPI-Wheels gezogen |
| 26.09.22 | **Prüfung der IPv4-Einstellungen vor dem Senden** (GUI-Reiter „IP-Adresse" und CLI `set-ip`): Zieladresse(n), Subnetzmaske und Gateway werden validiert – gültige IPv4 (keine Loopback-/Multicast-/reservierte Adresse), nicht Netz- oder Broadcast-Adresse des Subnetzes, zusammenhängende Maske (/1–/31), Gateway im selben Subnetz und ungleich der Geräteadresse, keine doppelt vergebenen IPs. Bisher gingen Eingaben ungeprüft an `param.cgi`; im Modus „Pro Kamera einzeln" wurden Tippfehler nicht erkannt und eine Start-IP wie `1.300.1.1` wurde stillschweigend zu `2.44.1.1`. CLI `set-ip` lehnt mehrere Kamera-IPs ab (sonst bekämen alle dieselbe Adresse). Außerdem: die mDNS-Suche schließt Zeroconf jetzt auch im Fehlerfall (`try/finally`), toter Code (`on_service_state_change`) entfernt, und schlägt die Update-Prüfung mangels CA-Zertifikatsbundle fehl, nennt die Meldung diese Ursache |
| 26.09.20 | Benutzer-Import kann jetzt eine **verschlüsselte Datei** einlesen: statt einer Klartext-`.txt`/`.csv` lässt sich ein **passwortgeschütztes AES-256-ZIP** wählen (bequem mit 7-Zip/WinZip bzw. `7z … -mem=AES256` erstellt) – das Archiv-Passwort wird abgefragt (GUI: maskierter Dialog; CLI: `getpass`), der Klartext existiert nur im Arbeitsspeicher. Gilt für Benutzer- **und** ONVIF-Import. Neu gebündelt: `pyzipper` (MIT) + `pycryptodomex` (BSD/Public-Domain, auf AES/SHA/KDF reduziert). *Hinweis:* die Kamera braucht das Passwort zum Anlegen technisch im Klartext – das ZIP verhindert nur die dauerhafte Klartextdatei |
| 26.09.16b1 | **Kleinere Pakete**: Der „Verschlanken"-Schritt entfernt zusätzlich ungenutzte Teile – Tk-Demos, Python-Build-Konfiguration, `unittest`, `_pyrepl`, `pydoc`, das C-Modul `_decimal` (fällt auf reines Python zurück), die CJK-Codecs (`_codecs_jp/hk/cn/kr/tw/iso2022`) und `_remote_debugging`. Das **AppImage schrumpft um ~7 % (~1,1 MB)** auf ~14 MB, ohne Funktionsverlust (per Smoke-Test geprüft). Die Windows-Spec schließt zusätzlich `unittest`/`pydoc`/`pdb`/`doctest`/`lib2to3`/`ensurepip` aus |
| 26.09.16 | **Lizenz-Compliance vervollständigt**: Die vollständigen Lizenztexte der **Apache License 2.0** (OpenSSL) und der **GNU LGPL 2.1** (zeroconf) liegen `THIRD_PARTY_LICENSES.md` jetzt vollständig bei – LGPL und Apache verlangen die Beilage des Lizenztextes, nicht nur einen Link. Die Datei (mit `LICENSE`/`README`) wird sowohl mit dem **AppImage** als auch mit den **Windows-`.exe`s** ausgeliefert; die Einleitung deckt jetzt beide Programmpakete ab. Alle gebündelten Lizenzen sind GPL-3-kompatibel (OpenSSL 3.x = Apache 2.0 → keine „OpenSSL-Ausnahme" nötig) |
| 26.09.10b4 | Neue **Update-Prüfung** (abschaltbar): beim Start – und jederzeit manuell über „Einstellungen → Nach Updates suchen" – wird die neueste **GitHub**-Release-Version abgefragt; ist eine neuere verfügbar, führt ein Klick direkt zur GitHub-Downloadseite. Ein-/ausschaltbar per Häkchen „Beim Start auf Updates prüfen" (gespeichert). Der **Info-Dialog** nennt zudem die **Projektseite** `https://github.com/odomiel/Axis_Kamera_Discovery`. (Das AppImage bündelt dafür jetzt ein CA-Bundle, damit die verifizierte HTTPS-Abfrage an GitHub gelingt.) |
| 26.09.10b3 | `release.sh` hängt jetzt auch **Windows-`.exe`s aus `dist/`** an das Release (Forgejo *und* GitHub), sofern deren Dateiname zur aktuellen Version passt (`Axis_Kamera_Discovery[_cli]_<ver>.exe`) – so landen GUI- und CLI-Exe automatisch beim Release, jeweils mit SHA-256-Gegenprobe. Ohne passende Exe wird nur das AppImage veröffentlicht |
| 26.09.10b2 | Windows-CI-Workflow von `.github/workflows/` nach **`.forgejo/workflows/`** verschoben: GitHub lehnt einen Push-Mirror ab, wenn er eine `.github/workflows/`-Datei enthält und das Token keinen `workflow`-Scope hat. Unter `.forgejo/` ignoriert GitHub die Datei (Mirror-Push geht durch, Token bleibt minimal), während Forgejo/Gitea Actions sie weiterhin liest |
| 26.09.10b1 | `release.sh` kann ein Release optional auch auf **GitHub** anlegen (für einen Push-Mirror – der spiegelt nur Refs, keine Releases/Anhänge): stößt den Mirror-Abgleich an, wartet bis der Tag drüben ist, legt das Release an und lädt das AppImage nach `uploads.github.com` (mit SHA-256-Gegenprobe). Token/Slug kommen aus `$GITHUB_TOKEN`/`$GITHUB_SLUG` bzw. der github.com-Zeile in `~/.git-credentials`; ohne Konfiguration wird der Schritt übersprungen, `--no-github` schaltet ihn aus |
| 26.09.10 | Aufräumen für eine öffentliche Spiegelung: `release.sh` leitet Ziel-Host, Owner/Repo und Token jetzt zur Laufzeit aus der Git-Remote bzw. `~/.git-credentials` ab (überschreibbar via `FORGEJO_*`-Umgebungsvariablen), statt sie im Skript zu hinterlegen; interne Sitzungsnotiz `SESSION.md` wird nicht mehr versioniert |
| 26.09.08 | Abhängigkeiten aktualisiert: gebündeltes **zeroconf 0.151.3** und **wcwidth 0.8.3** (Wartungsreleases, werden beim AppImage-Build als aktuelle PyPI-Wheels gezogen). Übrige gebündelte Komponenten unverändert und aktuell (CPython 3.14.7, Tcl/Tk 9.0.4, OpenSSL 3.5.8, libffi 3.8.0) |
| 26.08.29 | Neuer Unterpunkt **„Kamera manuell hinzufügen…"** am „Suchen"-Button (Split-Button: „Suchen" plus anliegender Pfeil-Teil): fügt eine Kamera über ihre IP-Adresse hinzu (Name/Port/Hostname optional), die die Suche nicht findet – z. B. in einem anderen Subnetz oder bei blockiertem mDNS. Die IP wird als „konfigurierte" Adresse übernommen (so verbindet sich „Kamera Einstellungen"), der Eintrag bleibt auch nach einer erneuten Suche erhalten und wird durch einen späteren mDNS-Fund derselben IP ersetzt. IP-Eingabe wird validiert (IPv4/IPv6), Duplikate werden abgefangen |
| 26.08.25 | Gebündeltes **OpenSSL auf 3.5.8** aktualisiert (Sicherheits-/Wartungsrelease; wird beim AppImage-Build aus dem Quellcode kompiliert und vom Python-`ssl`-Modul für die HTTPS-Verbindungen zu den Kameras genutzt). Übrige gebündelte Komponenten unverändert und aktuell (CPython 3.14.7, Tcl/Tk 9.0.4, libffi 3.8.0). Zusätzlich: `build_appimage.sh` wertet den dokumentierten Schalter `--bump` jetzt tatsächlich aus (Version vor dem Build hochzählen) |
| 26.08.10b1 | Neuer Reiter **Zeitzone** im Dialog „Kamera Einstellungen" + CLI-Befehle `set-timezone`/`timezone-show`: Die Zeitzone wird über die **Time API** (`POST time.cgi`, `setTimeZone`, IANA-Name; ab AXIS OS 9.30) gesetzt/ausgelesen — Ersatz für den in **AXIS OS 13 entfernten** `param.cgi`-Parameter `Time.POSIXTimeZone` (Sommerzeit automatisch). Die IANA-Auswahlliste kommt aus `zoneinfo` (mit Fallback) und lässt sich per „Von erster Kamera laden" durch die vom Gerät unterstützten Zonen ersetzen |
| 26.08.10 | **AXIS-OS-13-Vorbereitung** beim Konfig-Import: In AXIS OS 13 entfernte/obsolete `param.cgi`-Parameter (z. B. `Time.POSIXTimeZone`, alte PTZ-/Streaming-Parameter) ließen bisher den gesamten ADM-`.cfg`-Import scheitern, wenn sie in der Quelldatei standen. Wird der Sammel-Aufruf (`param.cgi?action=update`) abgelehnt, fährt `apply_parameters` jetzt **parameterweise** nach: gültige werden angewendet, abgelehnte übersprungen und im Ergebnis genannt. Ein 401 wird nur dann als Auth-Fehler behandelt, wenn ein Lesezugriff das falsche Passwort bestätigt (sonst = Parameter-Ablehnung, kein Einzel-Login-Sturm). Die übrigen genutzten APIs (`Network.*`, `pwdgrp.cgi`, `firmwaremanagement.cgi`, Geräte-Sicherung/DCA, ONVIF) stehen nicht auf der OS-13-Removal-Liste |
| 26.08.09b2 | Dialog „Kamera Einstellungen": Die **Reiter-Leiste scrollt jetzt horizontal**, wenn das Fenster zu schmal für alle Reiter ist (Reiter werden nicht mehr abgeschnitten). Es erscheinen bei Bedarf ‹/›-Pfeile, Mausrad scrollt ebenfalls, und der aktive Reiter wird automatisch in den sichtbaren Bereich gescrollt. Das Fenster lässt sich dadurch deutlich schmaler ziehen (Mindestbreite 720 → 480). Technisch: „tabloses" Notebook + eigene, in einem Canvas scrollbare Knopf-Leiste |
| 26.08.09b1 | Windows-Build repariert: Python 3.14 bringt **Tcl/Tk 9** mit, das nur ein **aktuelles PyInstaller** (≥ 6.11) korrekt bündelt – ein blankes `pip install` ließ eine alte Version stehen, wodurch die fertige `.exe` mit `Tcl data directory … _tcl_data not found` abbrach. `build_windows.ps1` und die CI installieren PyInstaller jetzt mit `--upgrade`; `BUILD_WINDOWS.md` um einen Hinweis ergänzt (nur Windows-Verpackung betroffen, App-Code unverändert) |
| 26.08.09 | Neuer Reiter **Geräte-Sicherung** im Dialog „Kamera Einstellungen": komplette Geräte-Sicherung (JSON aus AXIS OS „System > Wartung", ab AXIS OS 11.8) über die Device-Configuration-API `/config/rest/$export` bzw. `$import` (PATCH) **anlegen** (erste markierte Kamera) und **einspielen** (alle markierten, Modus *Zusammenführen*/*Zurücksetzen*). Neue CLI-Unterbefehle `backup` und `backup-restore`. Hinweis: Passwörter sind in einer Sicherung nicht enthalten; das Abbild ist gerätespezifisch |
| 26.08.08 | Gebündeltes **CPython auf 3.14.7** aktualisiert (Sicherheits-/Fehlerkorrekturen der Python-Foundation); übrige Toolchain (Tcl/Tk 9.0.4, OpenSSL 3.5.7, libffi 3.7.1) und Python-Wheels bereits aktuell |
| 26.07.22 | **Vollständige englische Übersetzung**: Der Dialog „Kamera Einstellungen" (alle Reiter IP/IPv6/Benutzer/ONVIF/Firmware/Konfiguration inkl. aller Hinweise, Bestätigungsdialoge, Fehler- und Ergebnismeldungen) und der Parameter-Auswahldialog folgen jetzt der Sprachwahl im Einstellungsmenü. Der `_apply`-Dispatch nutzt statt des (übersetzten) Reiter-Textes die Widget-ID des Reiters; die Worker-Threads übersetzen über eine gecachte Sprach-Kennung (kein Tk-Zugriff aus dem Thread) |
| 26.07.19b2 | Neuer Reiter **IPv6-Adresse** im Dialog „Kamera Einstellungen": IPv6 auf *automatisch* (SLAAC/Router-Advertisement), *feste Adresse* (mit Präfix + optionalem Gateway) oder *aus* stellen, plus *aktuelle IPv6-Konfiguration auslesen* (rein lesend, `param.cgi` `Network.IPv6`). Neue CLI-Unterbefehle `set-ipv6` und `ipv6-show` |
| 26.07.19b1 | Neue Spalte **IPv6 Adresse**: Die mDNS-Suche erkennt jetzt auch IPv6-Adressen (`parsed_addresses`, da zeroconfs `.addresses` aus Kompatibilitätsgründen nur IPv4 liefert) und zeigt sie an; ein-/ausblendbar über „Spalten…", im Export enthalten |
| 26.07.19 | Fehlerbehebungen aus einer Code-Prüfung: IP-Änderung las Tk-Variablen (Maske/Gateway) aus dem Hintergrund-Thread → jetzt thread-sicher im Haupt-Thread erfasst; Sprachmenü registrierte bei jedem Öffnen einen zusätzlichen Callback (Leck) → einmalig; Text-Export jetzt UTF-8 (Umlaute unter Windows); IPv6-Adressen der mDNS-Antwort werden gefiltert (statt als Zahlensalat angezeigt); doppelte Kamera-Meldungen werden entfernt und fehlende MAC-Angabe abgefangen; VAPIX-`auto`-Schema wiederholt bei einer echten HTTP-Antwort (z. B. 401 falsches Passwort) nicht mehr sinnlos über das andere Schema (halbe Wartezeit) |
| 26.07.18b1 | AppImage deutlich verkleinert (~58 MB → ~15 MB): statische Bibliotheken (`libpython*.a`, OpenSSL-`.a`), C-Header, man-Pages, ungenutzte Stdlib-Teile (IDLE, ensurepip, pydoc, Tests) und Tcl-DB-Erweiterungen entfernt; alle `.so` gestrippt (außer Tcl/Tk – deren angehängtes zipfs darf nicht abgeschnitten werden) |
| 26.07.18 | Oberfläche auf das moderne **Sun-Valley-Design** (`sv-ttk`, Windows-11-Look, Hell/Dunkel) umgestellt – aus dem Kamerakonfigurationsmanager übernommen; fällt ohne das Wheel auf das bisherige `clam`-Theme zurück |
| 26.07.11b3 | AppImage und Windows-Build auf **Python 3.14** umgestellt (vorher 3.13) |
| 26.07.11b2 | Abhängigkeiten aktualisiert: Tcl/Tk 9.0.4, libffi 3.7.1, zeroconf 0.150.0, prettytable 3.18.0, wcwidth 0.8.2 |
| 26.07.11b1 | Konfiguration anwenden: eigenes Häkchen „Bewegungserkennung (VMD4) mit übernehmen" (analog zu den Stream-Profilen); CLI `config --no-vmd4` |
| 26.07.11 | Konfiguration: **Bewegungserkennung (VMD4)** wird beim Auslesen mit exportiert und beim Anwenden mit übernommen (eigene VMD4-Steuer-API, GUI-Schalter + CLI `--no-vmd4`); schreibgeschützte `Properties.*`-Parameter werden beim Anwenden übersprungen (neuere Firmware wies sonst den gesamten Batch ab) |
| 26.07.10 | Windows: Einstellungen (`settings.json`) werden portabel neben der EXE gespeichert statt in `%APPDATA%` |
| 26.06.29b1 | Stapel-Import: reguläre Benutzer und ONVIF-Benutzer aus einer Textdatei anlegen (GUI-Buttons + CLI `user-import`/`onvif-import`) |
| 26.06.29 | Konfiguration einer Kamera auslesen und als ADM-`.cfg` speichern – mit Parameter-Auswahl und Suche (GUI) bzw. CLI `config-export` |
| 26.06.28b9 | UI: Fensterbreite auf 1250x550 + leere Endlos-Spalte; Bug #11 (Kamera-Suche) behoben |
| 26.06.28b8 | Refactor: Sprachmenü mit Untermenü für Deutsch/Englisch; SESSION.md aktualisiert |
| 26.06.28b7 | Fix: Spracheinstellung wird nach Neustart beachtet (Einstellungen/Kamera Einstellungen-Buttons) |
| 26.06.28b5 | – |
| 26.06.28b4 | Sprachauswahl (Deutsch/Englisch) implementiert |
| 26.06.28b3 | Dokumentation aktualisiert |
| 26.06.28b2 | Export orientiert sich an eingeblendeten Spalten (nur GUI); Disclaimer-Hinweis in Toolbar |
| 26.06.28b1 | Disclaimer-Hinweis in Toolbar hinzugefügt |
| 26.06.28 | Fix: Einstellungen-Dropdown zeigt keine Artefakte mehr an (0,0) |
| 26.06.21b29 | Windows-.exe vorbereiten (PyInstaller) |

</details>

---

## Lizenz

Dieses Programm steht unter der **GNU General Public License v3.0 oder später
(GPL-3.0-or-later)** – siehe [LICENSE](LICENSE).

Copyright (C) 2026 Mirik

Die im AppImage gebündelten Drittanbieter-Komponenten behalten ihre jeweils
eigenen Lizenzen, dokumentiert in
[THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md).

> **Hinweis:** Dieses Programm wurde mit Hilfe von KI (Claude Opus 4.8,
> Anthropic) entwickelt.
