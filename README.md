<p align="center">
  <img src="appimage/Axis_Kamera_Discovery/Axis_Kamera_Discovery.png" alt="Axis_Kamera_Discovery icon" width="96">
</p>

<h1 align="center">Axis_Kamera_Discovery</h1>

<p align="center">
  <b>Finds Axis network cameras on the LAN via Zeroconf/mDNS and configures them via the VAPIX API.</b><br>
  Tkinter GUI + CLI – as a standalone AppImage (bundled Python 3.14 + Tcl/Tk 9) and Windows EXE.
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/odomiel/Axis_Kamera_Discovery" alt="License: GPL-3.0-or-later"></a>
  <a href="https://github.com/odomiel/Axis_Kamera_Discovery/releases"><img src="https://img.shields.io/github/v/release/odomiel/Axis_Kamera_Discovery" alt="Latest release"></a>
  <a href="https://github.com/odomiel/Axis_Kamera_Discovery/releases"><img src="https://img.shields.io/badge/platform-Linux%20x86__64%20%7C%20Windows%2011-lightgrey" alt="Platforms"></a>
  <img src="https://img.shields.io/badge/python-3.14-blue" alt="Python 3.14">
  <img src="https://img.shields.io/badge/Tcl%2FTk-9.0-blue" alt="Tcl/Tk 9">
</p>

<p align="center">
  <a href="README.de.md">Deutsche Version</a>
</p>

---

## Contents

- [About](#about)
- [Features](#features)
- [Requirements](#requirements)
- [Quick start](#quick-start)
- [GUI](#gui)
- [CLI](#cli)
- [Versioning scheme](#versioning-scheme)
- [Project structure](#project-structure)
- [Changelog](#changelog)
- [License](#license)

---

## About

Axis_Kamera_Discovery finds **Axis network cameras** on the local network via Zeroconf/mDNS
(`_axis-video._tcp.local.`) and displays them with the following columns:

| Column | Content |
|---|---|
| Name | Camera type/model (without serial number) |
| IP Address: Zeroconf | Link-local/zeroconf address (`169.254.x.x`) |
| IP Address: Configured | Configured (regular) IP address |
| IPv6 Address | Detected IPv6 address(es) of the camera (e.g. `fe80::…`) |
| Port | HTTP port |
| Hostname | mDNS hostname |
| MAC Address/Serial Number | MAC or serial number |

The project ships two interfaces with **identical functionality**:

- **GUI** (`axis_kamera_discovery_gui.py`) – graphical Tkinter interface
- **CLI** (`axis_kamera_discovery_cli.py`) – command-line tool

Both can be bundled as a **standalone AppImage** that includes a complete
Python 3.14 plus **Tcl/Tk 9** and all dependencies, so it runs
**independently of the system installation**.

---

## Features

| Feature | GUI | CLI |
|---|---|---|
| Camera search via Zeroconf/mDNS | "Search" button | Default action |
| Add camera manually by IP | "Search" button ▸ "Add camera manually…" | – |
| Configurable search duration | "Duration (s)" field | `--timeout/-t` |
| Show result table | always | `--show/-s` |
| Export as text table | Dialog (`.txt`) | `-o file.txt` |
| Export as CSV | Dialog (`.csv`) | `-o file.csv` / `--format csv` |
| Export (visible columns only) | always (GUI: only visible columns) | always (CLI: all columns) |
| Repeated search (auto-refresh) | Checkbox + interval | `--watch/-w SECONDS` |
| Open camera web interface in browser | Double-click on row | `--open` |
| Change camera IP (DHCP/static, multi-select) | "Camera Settings" | `set-ip` / `set-dhcp` |
| Set IPv6 (auto/static/off) & read out | "Camera Settings" | `set-ipv6` / `ipv6-show` |
| Set & read timezone (Time API, IANA; AXIS OS 13) | "Camera Settings" | `set-timezone` / `timezone-show` |
| Create users/ONVIF users or change password | "Camera Settings" | `user-add`/`user-passwd`/`onvif-add`/`onvif-passwd` |
| Import users/ONVIF users from text or encrypted AES-ZIP file (batch) | "Camera Settings" | `user-import`/`onvif-import` |
| Firmware update (multi-select) | "Camera Settings" | `firmware` |
| Apply ADM configuration file | "Camera Settings" | `config` |
| Read configuration & save as ADM `.cfg` | "Camera Settings" | `config-export` |
| Create & restore device backup (AXIS OS 11.8+, `.json`) | "Camera Settings" | `backup` / `backup-restore` |
| Dark mode (light/dark mode) | Settings → "Dark Mode" checkbox | – |
| Language (German/English) | Settings → radio buttons | – |
| Show version | in window title | `--version/-v` |

---

## Requirements

- **Using the AppImage:** none – Linux x86_64 only (FUSE2 recommended).
- **Running directly from source:** Python 3 with the `zeroconf` and
  `prettytable` packages plus Tkinter (`python3-tk`).
- **Building the AppImage yourself:** C compiler (`gcc`/`make`), X11 and
  Xft/fontconfig/freetype dev headers, and internet access. Tcl 9, Tk 9 and
  Python 3.14 are compiled from source (takes a few minutes).

---

## Quick start

### AppImage (Linux)

```bash
# Download from https://github.com/odomiel/Axis_Kamera_Discovery/releases
chmod +x Axis_Kamera_Discovery-*-x86_64.AppImage
./Axis_Kamera_Discovery-*-x86_64.AppImage          # GUI
./Axis_Kamera_Discovery-*-x86_64.AppImage --version # CLI
```

Build it yourself (Tcl/Tk 9 + Python 3.14 from source):

```bash
./build_appimage.sh
./dist/Axis_Kamera_Discovery-x86_64.AppImage        # GUI (symlink to the current version)
```

The build produces – all artifacts land in the `dist/` folder:

- `dist/Axis_Kamera_Discovery-<version>-x86_64.AppImage` – versioned artifact
- `dist/Axis_Kamera_Discovery-<version>-x86_64.AppImage.zsync` – delta update file (GearLever/AppImageUpdate)
- `dist/Axis_Kamera_Discovery-x86_64.AppImage` – symlink to the current version

### Windows (.exe)

For Windows 11 there is a **functionally identical** variant (two one-file exes:
GUI + CLI) in the [release section](https://github.com/odomiel/Axis_Kamera_Discovery/releases),
built with PyInstaller. Instructions and CI workflow: see [`BUILD_WINDOWS.md`](BUILD_WINDOWS.md).

---

## GUI

Starting without arguments opens the window:

```bash
./dist/Axis_Kamera_Discovery-x86_64.AppImage
# or directly from source:
python3 axis_kamera_discovery_gui.py
```

Usage:

- **Search** – starts the search in the background (the window stays usable).
  "Search" is a **split button**: the adjacent **arrow part** opens the sub-item
  **"Add camera manually…"**: adds a camera by its IP address (name/port/hostname
  optional) that the search does not find – e.g. in another subnet or when mDNS
  is blocked. The entry appears as a row in the table (usable for
  "Camera Settings") and **persists after a new search**; if the same IP is
  found via mDNS later, the discovery replaces the manual entry.
- **Duration (s)** – search duration (1–60 s, default 10).
- **Auto-refresh** + **every (s)** – repeats the search automatically at the
  configured interval (5–3600 s).
- **Red notice** – "Use of this program is at your own risk" (between auto-refresh and progress bar). Auto-refresh status, interval and search duration are saved (`settings.json`) and
  restored on the next start; if auto-refresh was active, the search continues automatically.
- **Column widths** automatically adapt to the widest content (including the header) after each search.
- **Click on a column header** – sorts the table by that column; clicking again reverses the direction (ascending/descending, arrow ▲/▼).
  Port is sorted numerically, IP addresses by octet.
- **Double-click** on a row – opens `http://<IP>` (the camera's web interface) in the browser.
- **Export…** – saves the results as CSV or text table
  (format follows the chosen file extension). **Only the currently visible
  columns are exported** (configurable via "Columns…").
- **Camera Settings** (button left of "Settings") – changes settings on the
  cameras **selected** in the list (multi-select possible). Opens a dialog with
  credentials (user/password, connection `auto`/`https`/`http`, optional port,
  timeout) and a "Test connection" button (read-only, no changes). The dialog has tabs
  for the individual actions:
  - **IP address** – change in three variants: *Switch to DHCP*,
    *Static IP starting from start IP, sequential* (assigns consecutive addresses) or
    *Individually per camera* (each camera gets its own IP field). Before sending,
    addresses, subnet mask and gateway are validated (valid IPv4, not network/broadcast
    address, contiguous mask, gateway in the same subnet, no duplicate IPs) – so a
    camera never ends up unreachable in the network due to a typo.
  - **IPv6 address** – set in three variants: *Automatic* (addresses assigned via
    SLAAC/router advertisement), *Static IPv6 address* (manual address with prefix,
    e.g. `2001:db8::10/64`, optional gateway) or *Disable IPv6*. The button *Read current
    IPv6 configuration* shows – read-only – the current status and assigned addresses
    of the selected camera(s) (via `param.cgi`, group `Network.IPv6`).
  - **Timezone** – sets the timezone of the selected camera(s) via the **Time API**
    (`POST time.cgi`, `setTimeZone`, AXIS OS 9.30+) with an **IANA name**
    (e.g. `Europe/Berlin`). This replaces the `param.cgi` parameter
    `Time.POSIXTimeZone` **removed in AXIS OS 13**; daylight saving time is applied
    automatically based on the IANA name. The dropdown is freely editable and
    pre-filled with the zones from Python's `zoneinfo` database (with a small fallback);
    *Load from first camera* – read-only – fetches the current zone and the zones
    supported by the device itself.
  - **Users** – *create* a regular Axis user (with role
    Administrator/Operator/Viewer) or *change password*. If the camera is still
    in its **factory state**, the *Factory state* checkbox helps: it first tries
    "without authentication" (modern factory-fresh devices) and then common
    **default credentials** (root/pass, root/root, …; older devices like the M7001
    answer to root/pass). In this case the (initial) user is created as
    **Administrator**; the result shows which access worked. This also applies to
    *change password* (e.g. replacing the default `root` password). For **initial
    setup**, the same procedure is sufficient for **all** camera types: tick
    *Factory state*, *create user* with user `root` + password. The tool
    automatically picks the right path:
    - **Modern cameras** (AXIS OS, no default account): creates the initial admin
      unauthenticated as administrator (internally `grp=root`, without `comment`,
      as required by AXIS OS).
    - **Older cameras** (e.g. M7001, answer to `root/pass`): since `root` already
      exists, its password is set instead.

    Via *Choose user list and create…* you can also **import multiple users at once
    from a text file**. One line per user: `Name,Password,Role` – the role is
    optional (default `viewer`); valid values are `administrator`/`operator`/`viewer`.
    Quote passwords containing commas in `"…"`; lines starting with `#` are comments.
    The ticked *Factory state* option also applies to the import (then creates as
    administrator). Each user is created on all selected cameras; the result is
    logged per camera/user.
    So that passwords do **not** have to be stored in plain text on disk, a
    **password-protected ZIP** (AES-256) can be chosen instead of the `.txt`/`.csv`;
    the archive password is then prompted. Such a ZIP is easy to create by hand –
    Windows: **7-Zip** (right-click → *Add…*, format *zip*, encryption *AES-256*,
    set password); Linux: `7z a -tzip -mem=AES256 -p users.zip users.txt` (package
    *p7zip*) or a archive manager with AES-ZIP. (Note: the camera technically needs
    the password in plain text to create the account – the ZIP only prevents a
    permanent plain-text file.)
  - **ONVIF users** – *create* an ONVIF user (level
    Administrator/Operator/User) or *change password*. Here too, a **batch import
    from a text file** is possible via *Choose user list and create…*
    (`Name,Password,Level`; level optional, default `User`; valid:
    `Administrator`/`Operator`/`User`).

  - **Firmware** – uploads a firmware file (`.bin`) to the selected cameras
    (modern JSON API `firmwaremanagement.cgi`, with fallback to the older
    `firmwareupgrade.cgi`). ⚠️ The firmware must match the camera model; only
    select cameras of the same model together. The process takes a few minutes,
    after which the camera reboots. Optional "factory default".

  - **Configuration** – applies a configuration file (`.cfg`) from the Axis Device
    Manager. After selection, the dialog shows model, firmware and the number of
    contained parameters/profiles (and whether a **motion detection (VMD4)** is
    included). The contained parameters are set via `param.cgi`; with a checkbox,
    the **stream profiles** can additionally be applied (uniformly via `param.cgi`):
    existing profiles with the same name are **overwritten**, new ones created.
    Read-only `Properties.*` parameters are automatically skipped (newer firmware
    otherwise rejected the whole batch). **Individual parameters rejected by the
    device** (e.g. parameters removed/obsolete in newer firmware like **AXIS OS 13**,
    such as `Time.POSIXTimeZone`) no longer make the import fail: if the batch call
    is rejected, the parameters are applied **one by one**, valid ones are applied,
    rejected ones skipped and listed in the result. If the file contains a
    **motion detection (VMD4)**, it can – also via checkbox – be applied via the
    VMD4 control API (the VMD application is started first if needed). The file
    should match the model.

    In the same tab you can also **read out a camera's configuration and save it as
    an ADM `.cfg`**: "Read from camera and save…" reads the complete parameter list
    of the **first selected** camera. A selection dialog then opens in which the
    parameters to save can be checked/unchecked and filtered via a **search field**
    ("All/None (filtered)" applies to the currently shown matches); optionally the
    **stream profiles** and – if present on the camera – the **motion detection
    (VMD4)** are saved as well. ⚠️ A full export also contains device-specific or
    read-only values (e.g. serial number/MAC) – when transferring to **other**
    cameras, select only suitable parameters. The generated file can be applied
    again via "Configuration".

  - **Device backup** – creates a **complete device backup** or restores it (the
    JSON format from AXIS OS "System > Maintenance", AXIS OS 11.8+, via the
    Device Configuration API `/config/rest/$export` or `$import`). "Save backup of
    the **first** camera…" reads the complete configuration of the first selected
    camera and writes it as `.json`. "Restore backup" selects a `.json` file and
    applies it to **all** selected cameras – either in **Merge** mode (only backed-up
    values are overwritten) or **Reset** mode (affected areas are reset to default,
    then the backup is applied). Unlike the ADM `.cfg` (a selectable parameter
    template for rollout), a device backup is a **device-specific full image**
    (including IP, hostname, event rules, time, user management). ⚠️ **Passwords
    are not included** for security reasons and are not restored; applied to
    multiple cameras, IP/name conflicts can occur, and the camera may reboot
    itself after the restore.

  The calls go through the Axis VAPIX API or the ONVIF service (HTTPS with
  self-signed certificates is supported); the result is shown per camera.
- **Settings** (menu button right of "Export") with the entries:
  - **Columns…** – opens a dialog with a checkbox for each table column; unchecked
    columns are hidden. The selection is saved in `settings.json` (at least one
    column remains visible).
  - **Dark Mode** – checkbox; when ticked, the interface switches to dark mode,
    without the tick the light mode applies. The interface uses the modern
    **Sun-Valley design** (Windows-11 look, light/dark).
  - **Language** – radio buttons for "Deutsch" and "English"; the selection is
    saved in `settings.json` and restored on the next start. The setting persists
    across restarts – it is stored in the shared settings file
    `~/.config/axis_kamera_discovery/settings.json` (or `$XDG_CONFIG_HOME`), where
    future settings are stored as well. The **entire** interface is now translated –
    besides the main window also the "Camera Settings" dialog (all tabs, messages
    and status texts) as well as the parameter selection dialog of the configuration
    export.
  - **Info** – program name and version
  - **Help** – shows this README in a window
  - **Licenses** – shows `THIRD_PARTY_LICENSES.md` (licenses of the bundled
    components) in a window

---

## CLI

Via the AppImage, the CLI is invoked with the keyword `cli` **or** simply by
passing a flag:

```bash
./Axis_Kamera_Discovery-x86_64.AppImage cli --help
./Axis_Kamera_Discovery-x86_64.AppImage --show          # a flag is enough -> CLI

# Directly from source:
python3 axis_kamera_discovery_cli.py --help
```

### Options

| Option | Description |
|---|---|
| `-o, --output FILE` | Export results to file |
| `-f, --format {txt,csv}` | Force export format (otherwise from file extension, default `txt`) |
| `-t, --timeout SECONDS` | Search duration (default 10) |
| `-w, --watch SECONDS` | Repeat search at interval (abort with `Ctrl+C`) |
| `--open` | Open found cameras in the browser (once per IP) |
| `-s, --show` | Show result table in the console |
| `-v, --version` | Show version |
| `-h, --help` | Show help |

### Examples

```bash
# One-time search, table in the console
python3 axis_kamera_discovery_cli.py --show

# Search for 15 seconds and export as CSV
python3 axis_kamera_discovery_cli.py -t 15 -o cameras.csv

# Export as text table (format forced by flag)
python3 axis_kamera_discovery_cli.py -o cameras.txt -f txt

# Search every 30 seconds and show result
python3 axis_kamera_discovery_cli.py --watch 30 --show

# Open found cameras in the browser
python3 axis_kamera_discovery_cli.py --open

# Via the AppImage
./Axis_Kamera_Discovery-x86_64.AppImage cli -t 20 -o cameras.csv
```

### Camera configuration (subcommands)

The same actions as in the GUI "Camera Settings" dialog are available as
subcommands. Each takes **one or more target IPs** and shared connection options:
`-u/--user` (default `root`), `-p/--password` (prompted interactively if omitted),
`--scheme {auto,https,http}`, `--port`, `--conn-timeout`, `--allow-basic`
(allow Basic auth over **unencrypted HTTP** – insecure, password in plain text;
only for very old devices that only support Basic/HTTP) and `--no-pinning`
(disable certificate pinning for this action).

**Certificate pinning (TOFU):** On first HTTPS contact, the SHA-256 fingerprint of
the camera certificate is stored per target IP in `known_certs.json` (next to
`settings.json`) and compared on every further connection. If it differs, the
connection is **aborted before credentials are sent** (protection against a
substituted device); additionally, there is no fallback to unencrypted HTTP for a
pinned IP (downgrade protection). After a firmware update, the camera often
generates a new certificate – the old entry is then discarded automatically.
Management: GUI → Settings → "Manage certificates…", CLI → `pins`.

For password-setting commands, `--new-password` is **optional**: if omitted, the
password is read from the `AXIS_NEW_PASSWORD` environment variable or prompted
hidden – so it does not appear in the process list or shell history.

| Subcommand | Purpose | Important options |
|---|---|---|
| `set-ip` | Set static IP (exactly **one** camera IP; address/mask/gateway are validated beforehand) | `--new-ip` (required), `--mask`, `--gateway` |
| `set-dhcp` | Switch to DHCP | – |
| `set-ipv6` | Set IPv6 | `--mode auto\|manual\|off` (required), `--address` (with prefix, `manual` only), `--router` |
| `ipv6-show` | Read current IPv6 configuration | – |
| `set-timezone` | Set timezone (Time API, IANA) | `--timezone` (e.g. `Europe/Berlin`, required) |
| `timezone-show` | Read current timezone | – |
| `user-add` | Create user | `--name`, `--new-password`, `--role`, `--factory` |
| `user-passwd` | Change user password | `--name`, `--new-password` |
| `user-import` | Create users from text file | `--file` (name,password[,role]; also encrypted AES-ZIP → password prompt), `--factory` |
| `onvif-add` | Create ONVIF user | `--name`, `--new-password`, `--level` |
| `onvif-passwd` | Change ONVIF password | `--name`, `--new-password`, `--level` |
| `onvif-import` | Create ONVIF users from text file | `--file` (name,password[,level]) |
| `firmware` | Upload firmware | `--file` (.bin), `--factory-default` |
| `config` | Apply ADM configuration | `--file` (.cfg), `--no-profiles`, `--no-vmd4` |
| `config-export` | Read configuration & save as ADM `.cfg` | `--output`/`-o` (.cfg, required), `--grep` (name regex), `--no-profiles`, `--no-vmd4` |
| `backup` | Save device backup (`.json`) of one camera | `--output`/`-o` (.json, required) |
| `backup-restore` | Restore device backup (`.json`) onto camera(s) | `--file` (.json, required), `--import-type merge\|default` |
| `pins` | Show/forget stored camera certificates (TOFU), no camera connection | `--forget IP…`, `--forget-all` |

```bash
# Set IP of two cameras (password will be prompted)
python3 axis_kamera_discovery_cli.py set-ip 192.168.0.90 --new-ip 192.168.0.50 --gateway 192.168.0.1

# IPv6: set static address or read current configuration
python3 axis_kamera_discovery_cli.py set-ipv6 192.168.0.90 --mode manual --address 2001:db8::10/64 -p pw
python3 axis_kamera_discovery_cli.py ipv6-show 192.168.0.90 -p pw

# Set timezone / read current timezone (Time API, IANA)
python3 axis_kamera_discovery_cli.py set-timezone 192.168.0.90 --timezone Europe/Berlin -p pw
python3 axis_kamera_discovery_cli.py timezone-show 192.168.0.90 -p pw

# Initial user on a factory-fresh camera (without login / default credentials)
python3 axis_kamera_discovery_cli.py user-add 192.168.0.90 --name root --new-password 'Secret123' --factory

# Create multiple users from a text file (name,password[,role] per line)
python3 axis_kamera_discovery_cli.py user-import 192.168.0.50 192.168.0.51 --file users.txt -p pw
# ONVIF users as batch (name,password[,level])
python3 axis_kamera_discovery_cli.py onvif-import 192.168.0.50 --file onvif.txt -p pw

# Firmware to multiple cameras of the same model
./Axis_Kamera_Discovery-x86_64.AppImage cli firmware 192.168.0.50 192.168.0.51 --file fw.bin -u root -p pw

# Apply ADM configuration (incl. stream profiles)
./Axis_Kamera_Discovery-x86_64.AppImage cli config 192.168.0.50 --file Config.cfg -p pw

# Read a camera's configuration and save it as .cfg
./Axis_Kamera_Discovery-x86_64.AppImage cli config-export 192.168.0.50 -o Config.cfg -p pw
# export only network parameters (name regex), without stream profiles
./Axis_Kamera_Discovery-x86_64.AppImage cli config-export 192.168.0.50 -o Net.cfg -p pw --grep '^Network\.' --no-profiles

# Create device backup (AXIS OS 11.8+) and restore it
./Axis_Kamera_Discovery-x86_64.AppImage cli backup 192.168.0.50 -o device_setting_M7104.json -p pw
./Axis_Kamera_Discovery-x86_64.AppImage cli backup-restore 192.168.0.50 --file device_setting_M7104.json -p pw
```

---

## Versioning scheme

Format **`YY.MM.DD`** (two-digit year). If several releases appear on one day, an
incrementing suffix `b1`, `b2`, … is appended (e.g. `26.06.20`, then `26.06.20b1`,
`26.06.20b2`).

The version is managed via `bump_version.py`:

```bash
python3 bump_version.py --print     # show current version
python3 bump_version.py --dry-run   # compute next version (do not write)
python3 bump_version.py             # set next version and write it into the code

# Automatically increment during the build:
./build_appimage.sh --bump
```

---

## Project structure

```
axis_IP_Utility/
├── axis_kamera_discovery_cli.py        # Discovery core logic + CLI
├── axis_kamera_discovery_gui.py        # Tkinter GUI (uses the core logic)
├── bump_version.py              # Version management (YY.MM.DD + bN)
├── build_appimage.sh            # Build (Tcl/Tk 9 + Python 3.14 from source)
├── release.sh                   # Release: tag + Forgejo release + AppImage asset
├── appimage/Axis_Kamera_Discovery/
│   └── Axis_Kamera_Discovery.png        # Icon for the AppImage
├── THIRD_PARTY_LICENSES.md      # Licenses of the bundled components
├── LICENSE                      # GPL-3.0 license text
├── README.md                    # English documentation (this file)
└── README.de.md                 # German documentation
```

> Note: `.tk9build/`, `*.AppImage` and `__pycache__/` are excluded from the
> repository via `.gitignore`. The build creates `AppRun` and the `.desktop`
> entry itself.

---

## Changelog

<details>
<summary>Expand/collapse all versions</summary>

| Version | Changes |
|---|---|
| 26.12.30b1 | **English is now the default README:** `README.md` is the English documentation, the German one moved to `README.de.md` (bundled as before in AppImage + Windows exes; GitHub shows the English README) |
| 26.12.30 | **Documentation reworked:** README (German + English) in modern GitHub style – header with icon and badges, table of contents, collapsible changelog; content unchanged |
| 26.12.29b3 | **Release script:** GitHub releases are no longer automatically marked as prerelease when the version has a `bN` suffix – every release is a full release (`release.sh`) |
| 26.12.29b2 | **English README now shipped too:** `README.en.md` is now bundled into the AppImage (`build_appimage.sh`) and the Windows exes (PyInstaller spec) next to the German `README.md` |
| 26.12.29b1 | **English README** (`README.en.md`) added – complete English translation of the documentation incl. changelog, with a cross-link in the German README |
| 26.12.29 | **Rebuild with updated toolchain:** The AppImage now actually bundles the pinned updates **Python 3.14.11**, **Tcl/Tk 9.0.5**, **OpenSSL 3.5.10**, **libffi 3.8.3** as well as **zeroconf 0.154.1** and **wcwidth 0.9.6** (prepared in the 26.12.03/26.12.10 pre-build checks). Under the hood only, no behavior change |
| 26.12.10 | **Dependencies updated:** bundled **Python 3.14.10 → 3.14.11**, **Tcl/Tk 9.0.4 → 9.0.5**, **libffi 3.8.2 → 3.8.3** (patch releases within the same series; SHA-256 tracked in the build script) and **zeroconf 0.154.0 → 0.154.1**. Under the hood only, no behavior change |
| 26.12.03 | **Dependencies updated:** bundled **OpenSSL 3.5.9 → 3.5.10** (security/bugfix patch of the same LTS series; SHA-256 verified against openssl.org in the build script) and **wcwidth 0.9.4 → 0.9.6**. Under the hood only, no behavior change |
| 26.11.28 | **Dependency updated:** bundled **libffi 3.8.1 → 3.8.2** (bugfix within the same series; SHA-256 checksum tracked in the build script). Under the hood only, no behavior change |
| 26.11.23b2 | The **hamburger symbol (☰)** is now drawn manually – three exactly equal-length and equal-width strokes – instead of the font glyph whose strokes looked uneven depending on the font. The stroke color follows the light/dark theme |
| 26.11.23b1 | **Toolbar: hamburger menu instead of wrapping.** If the width is not sufficient for the action buttons (Export, Camera Settings, Settings), they are now grouped into a **hamburger menu (☰)** at the right edge instead of wrapping into a second row. The red **notice** still moves to the second row if there is no room in the first. With sufficient width everything stays in one row as before |
| 26.11.23 | **Responsive interface:** The top toolbar now **wraps automatically into multiple rows** when the window gets too narrow – previously buttons (e.g. "Export"/"Settings") overlapped or disappeared at the right edge. The action buttons stay right-aligned. In the **Camera Settings** dialog, the input and path fields stretch with the window width (the "Browse" buttons always stay visible), and in low windows all content is reachable via a **vertical scrollbar / mouse wheel**; if the window is tall enough, the result field expands as before |
| 26.11.17b1 | The search progress bar is now a **round, rotating spinner** (circle) instead of a bar. Purely visual; the animation runs as before during the camera search and follows the light/dark theme |
| 26.11.09 | **Security hardening part 2 (audit findings 2b & 6):** (1) **New password no longer in the URL** – `user-add`/`user-passwd` now send the `pwdgrp.cgi` parameters (incl. `pwd=`) in the **POST body** instead of the query, so the password does not end up in proxy/camera access logs; older firmware that only answers GET (HTTP 405/501) is detected and **falls back once** to the query variant (no second login attempt → no brute-force lockout). ONVIF was never affected (password in the SOAP body). (2) **Supply chain:** The AppImage build now **verifies all downloads via SHA-256** – the toolchain tarballs (Tcl/Tk, Python, libffi, OpenSSL) against hard-coded checksums (OpenSSL & Python additionally checked against upstream), the PyPI wheels against the checksum in the PyPI JSON; the latter especially secures the `files.pythonhosted.org` reference routed around a DNS sinkhole. If a hash does not match, the build aborts |
| 26.11.08b1 | **Certificate pinning (trust-on-first-use)** – the open item from the security hardening (audit finding 3): On first HTTPS contact, the SHA-256 fingerprint of the camera certificate is remembered per target IP (`known_certs.json`, permissions 0600) and compared on every further connection. If it differs, the connection is **aborted before credentials are sent** – so a substituted device cannot be fed the admin password. For a pinned IP there is also **no fallback to unencrypted HTTP** (downgrade protection), and after a firmware update the old fingerprint is discarded automatically. Management: GUI → Settings → "Pin certificates (TOFU)" + "Manage certificates…", CLI → `pins` subcommand (`--forget`/`--forget-all`) or `--no-pinning` per action |
| 26.11.08 | **Security hardening of the camera connection** (from a code audit): (1) **Basic auth over unencrypted HTTP is refused** – previously a LAN eavesdropper could sniff the admin password in plain text by demanding "Basic"; digest over HTTP remains allowed, and for very old devices Basic/HTTP can be explicitly enabled (GUI: Settings → "Allow Basic auth over HTTP", CLI: `--allow-basic`). (2) **No HTTP fallback for password-setting operations**: if in "auto" mode HTTPS is unreachable (e.g. port 443 blocked), it aborts instead of sending the **new** password in plain text over HTTP (affects regular **and** ONVIF users). (3) CLI `--new-password` is now **optional** – otherwise `AXIS_NEW_PASSWORD` or a hidden prompt (no longer in process list/history). (4) **CSV export masks formula characters** (`= + - @`) in device names (protection against formula injection in Excel/LibreOffice). (5) Device backups (`.json`) and `.cfg` exports are written with permissions **0600**. (6) Device responses are read with a **size limit** (protection against memory DoS). *Open (separate round):* certificate pinning (TOFU). Also bundled wheels updated: **zeroconf 0.154.0**, **pycryptodomex 3.24.2** (other components unchanged) |
| 26.10.26 | Bundled components updated: **CPython 3.14.10** (from 3.14.8 – skips 3.14.9; maintenance/security releases, compiled from source during the AppImage build) and **wcwidth 0.9.4** (from 0.9.2). Other components unchanged and current: OpenSSL 3.5.9, Tcl/Tk 9.0.4, libffi 3.8.0, zeroconf 0.151.5, ifaddr 0.2.0, prettytable 3.18.0, sv-ttk 2.6.1, pyzipper 0.4.0, pycryptodomex 3.24.1 |
| 26.10.18 | **Static test suite** (`tests/`, runnable with the system `python3` without third-party packages and without a build: `python3 -m unittest discover -s tests -t .`, ~0.1 s). It does not test runtime behavior but parses packaging and modules for invariants that repeatedly drift apart: version consistency, license/dependency completeness (every bundled wheel documented, toolchain pins == `THIRD_PARTY_LICENSES.md`, full Apache-2.0/LGPL-2.1 texts present), build-script promises (Tcl/Tk not stripped, CA bundle, update info, `X-AppImage-Version`, zsync), `release.sh` mirror cleanliness, **mirror hygiene** (no `/home/` paths or infrastructure in tracked files), de/en translation completeness and "vapix stdlib-only". The suite now runs **before every AppImage build** (`build_appimage.sh`, before the expensive compiling) – a broken invariant aborts the build immediately; `--ohne-tests` skips it as an emergency brake. Also wheels updated: **wcwidth 0.9.2**, **pycryptodomex 3.24.1** (other components unchanged and current: CPython 3.14.8, OpenSSL 3.5.9, Tcl/Tk 9.0.4, libffi 3.8.0, zeroconf 0.151.5) |
| 26.10.04 | Bundled components updated: **CPython 3.14.8**, **OpenSSL 3.5.9**, **zeroconf 0.151.5**, **pycryptodomex 3.24.0** (others unchanged: Tcl/Tk 9.0.4, libffi 3.8.0, ifaddr 0.2.0, prettytable 3.18.0, wcwidth 0.9.1, sv-ttk 2.6.1, pyzipper 0.4.0). Maintenance/security releases, compiled from source or pulled as current PyPI wheels |
| 26.09.22 | **Validation of the IPv4 settings before sending** (GUI "IP address" tab and CLI `set-ip`): target address(es), subnet mask and gateway are validated – valid IPv4 (no loopback/multicast/reserved address), not the network or broadcast address of the subnet, contiguous mask (/1–/31), gateway in the same subnet and different from the device address, no duplicate IPs. Previously inputs went unchecked to `param.cgi`; in "individually per camera" mode typos were not detected and a start IP like `1.300.1.1` was silently turned into `2.44.1.1`. CLI `set-ip` rejects multiple camera IPs (otherwise all would get the same address). Also: the mDNS search now always closes Zeroconf (`try/finally`), dead code (`on_service_state_change`) removed, and if the update check fails due to a missing CA certificate bundle, the message names that cause |
| 26.09.20 | User import can now read an **encrypted file**: instead of a plain-text `.txt`/`.csv`, a **password-protected AES-256 ZIP** can be chosen (easily created with 7-Zip/WinZip or `7z … -mem=AES256`) – the archive password is prompted (GUI: masked dialog; CLI: `getpass`), the plain text only exists in memory. Applies to user **and** ONVIF import. Newly bundled: `pyzipper` (MIT) + `pycryptodomex` (BSD/Public-Domain, reduced to AES/SHA/KDF). *Note:* the camera technically needs the password in plain text to create the account – the ZIP only prevents a permanent plain-text file |
| 26.09.16b1 | **Smaller packages**: The "slimming" step additionally removes unused parts – Tk demos, Python build configuration, `unittest`, `_pyrepl`, `pydoc`, the C module `_decimal` (falls back to pure Python), the CJK codecs (`_codecs_jp/hk/cn/kr/tw/iso2022`) and `_remote_debugging`. The **AppImage shrinks by ~7 % (~1.1 MB)** to ~14 MB without loss of function (verified by smoke test). The Windows spec additionally excludes `unittest`/`pydoc`/`pdb`/`doctest`/`lib2to3`/`ensurepip` |
| 26.09.16 | **License compliance completed**: The full license texts of the **Apache License 2.0** (OpenSSL) and the **GNU LGPL 2.1** (zeroconf) are now fully included in `THIRD_PARTY_LICENSES.md` – LGPL and Apache require the license text to be included, not just a link. The file (with `LICENSE`/`README`) is shipped with both the **AppImage** and the **Windows `.exe`s**; the introduction now covers both program packages. All bundled licenses are GPL-3-compatible (OpenSSL 3.x = Apache 2.0 → no "OpenSSL exception" needed) |
| 26.09.10b4 | New **update check** (can be disabled): at startup – and anytime manually via "Settings → Check for updates" – the latest **GitHub** release version is queried; if a newer one is available, one click takes you straight to the GitHub download page. Can be toggled via the "Check for updates at startup" checkbox (saved). The **Info dialog** also names the **project page** `https://github.com/odomiel/Axis_Kamera_Discovery`. (The AppImage now bundles a CA bundle so the verified HTTPS query to GitHub succeeds.) |
| 26.09.10b3 | `release.sh` now also attaches **Windows `.exe`s from `dist/`** to the release (Forgejo *and* GitHub) if their file name matches the current version (`Axis_Kamera_Discovery[_cli]_<ver>.exe`) – so the GUI and CLI exe land in the release automatically, each with a SHA-256 cross-check. Without a matching exe only the AppImage is published |
| 26.09.10b2 | Windows CI workflow moved from `.github/workflows/` to **`.forgejo/workflows/`**: GitHub rejects a push mirror if it contains a `.github/workflows/` file and the token has no `workflow` scope. Under `.forgejo/` GitHub ignores the file (mirror push goes through, token stays minimal), while Forgejo/Gitea Actions still read it |
| 26.09.10b1 | `release.sh` can optionally also create a release on **GitHub** (for a push mirror – it only mirrors refs, not releases/assets): triggers the mirror sync, waits until the tag is there, creates the release and uploads the AppImage to `uploads.github.com` (with SHA-256 cross-check). Token/slug come from `$GITHUB_TOKEN`/`$GITHUB_SLUG` or the github.com line in `~/.git-credentials`; without configuration the step is skipped, `--no-github` disables it |
| 26.09.10 | Cleanup for a public mirror: `release.sh` now derives target host, owner/repo and token at runtime from the git remote or `~/.git-credentials` (overridable via `FORGEJO_*` environment variables) instead of hard-coding them in the script; internal session note `SESSION.md` is no longer tracked |
| 26.09.08 | Dependencies updated: bundled **zeroconf 0.151.3** and **wcwidth 0.8.3** (maintenance releases, pulled as current PyPI wheels during the AppImage build). Other bundled components unchanged and current (CPython 3.14.7, Tcl/Tk 9.0.4, OpenSSL 3.5.8, libffi 3.8.0) |
| 26.08.29 | New sub-item **"Add camera manually…"** on the "Search" button (split button: "Search" plus adjacent arrow part): adds a camera by its IP address (name/port/hostname optional) that the search does not find – e.g. in another subnet or with blocked mDNS. The IP is adopted as the "configured" address (so "Camera Settings" connects), the entry persists after a new search and is replaced by a later mDNS discovery of the same IP. IP input is validated (IPv4/IPv6), duplicates are caught |
| 26.08.25 | Bundled **OpenSSL updated to 3.5.8** (security/maintenance release; compiled from source during the AppImage build and used by Python's `ssl` module for the HTTPS connections to the cameras). Other bundled components unchanged and current (CPython 3.14.7, Tcl/Tk 9.0.4, libffi 3.8.0). Additionally: `build_appimage.sh` now actually evaluates the documented `--bump` switch (increment version before the build) |
| 26.08.10b1 | New **Timezone** tab in the "Camera Settings" dialog + CLI commands `set-timezone`/`timezone-show`: The timezone is set/read via the **Time API** (`POST time.cgi`, `setTimeZone`, IANA name; AXIS OS 9.30+) – replacement for the `param.cgi` parameter `Time.POSIXTimeZone` **removed in AXIS OS 13** (daylight saving time automatic). The IANA dropdown comes from `zoneinfo` (with fallback) and can be replaced via "Load from first camera" with the zones supported by the device |
| 26.08.10 | **AXIS OS 13 preparation** for config import: `param.cgi` parameters removed/obsolete in AXIS OS 13 (e.g. `Time.POSIXTimeZone`, old PTZ/streaming parameters) previously made the whole ADM `.cfg` import fail when present in the source file. If the batch call (`param.cgi?action=update`) is rejected, `apply_parameters` now retries **parameter by parameter**: valid ones are applied, rejected ones skipped and listed in the result. A 401 is only treated as an auth error if a read access confirms the wrong password (otherwise = parameter rejection, no individual login storm). The other APIs used (`Network.*`, `pwdgrp.cgi`, `firmwaremanagement.cgi`, device backup/DCA, ONVIF) are not on the OS-13 removal list |
| 26.08.09b2 | "Camera Settings" dialog: The **tab bar now scrolls horizontally** when the window is too narrow for all tabs (tabs are no longer cut off). ‹/› arrows appear when needed, the mouse wheel scrolls too, and the active tab is automatically scrolled into view. The window can thus be made much narrower (minimum width 720 → 480). Technically: "tabless" notebook + custom button bar scrollable in a canvas |
| 26.08.09b1 | Windows build fixed: Python 3.14 ships **Tcl/Tk 9**, which only a **current PyInstaller** (≥ 6.11) bundles correctly – a bare `pip install` left an old version installed, so the finished `.exe` aborted with `Tcl data directory … _tcl_data not found`. `build_windows.ps1` and the CI now install PyInstaller with `--upgrade`; `BUILD_WINDOWS.md` supplemented with a note (only Windows packaging affected, app code unchanged) |
| 26.08.09 | New **Device backup** tab in the "Camera Settings" dialog: complete device backup (JSON from AXIS OS "System > Maintenance", AXIS OS 11.8+) via the Device Configuration API `/config/rest/$export` or `$import` (PATCH) – **create** (first selected camera) and **restore** (all selected, mode *Merge*/*Reset*). New CLI subcommands `backup` and `backup-restore`. Note: passwords are not included in a backup; the image is device-specific |
| 26.08.08 | Bundled **CPython updated to 3.14.7** (security/bugfix releases of the Python Foundation); other toolchain (Tcl/Tk 9.0.4, OpenSSL 3.5.7, libffi 3.7.1) and Python wheels already current |
| 26.07.22 | **Complete English translation**: The "Camera Settings" dialog (all tabs IP/IPv6/Users/ONVIF/Firmware/Configuration incl. all notes, confirmation dialogs, error and result messages) and the parameter selection dialog now follow the language selection in the settings menu. The `_apply` dispatch uses the tab's widget ID instead of the (translated) tab text; the worker threads translate via a cached language code (no Tk access from the thread) |
| 26.07.19b2 | New **IPv6 address** tab in the "Camera Settings" dialog: set IPv6 to *automatic* (SLAAC/router advertisement), *static address* (with prefix + optional gateway) or *off*, plus *read current IPv6 configuration* (read-only, `param.cgi` `Network.IPv6`). New CLI subcommands `set-ipv6` and `ipv6-show` |
| 26.07.19b1 | New **IPv6 Address** column: The mDNS search now also detects IPv6 addresses (`parsed_addresses`, because zeroconf's `.addresses` only returns IPv4 for compatibility reasons) and displays them; can be shown/hidden via "Columns…", included in export |
| 26.07.19 | Bugfixes from a code review: IP change read Tk variables (mask/gateway) from the background thread → now captured thread-safely in the main thread; language menu registered an additional callback on every open (leak) → once only; text export now UTF-8 (umlauts under Windows); IPv6 addresses of the mDNS response are filtered (instead of being shown as a jumble of numbers); duplicate camera messages are removed and a missing MAC is handled; VAPIX `auto` scheme no longer pointlessly retries via the other scheme on a real HTTP response (e.g. 401 wrong password) (half the waiting time) |
| 26.07.18b1 | AppImage significantly smaller (~58 MB → ~15 MB): static libraries (`libpython*.a`, OpenSSL `.a`), C headers, man pages, unused stdlib parts (IDLE, ensurepip, pydoc, tests) and Tcl DB extensions removed; all `.so` stripped (except Tcl/Tk – their attached zipfs must not be cut off) |
| 26.07.18 | Interface switched to the modern **Sun-Valley design** (`sv-ttk`, Windows-11 look, light/dark) – adopted from the camera configuration manager; falls back to the previous `clam` theme without the wheel |
| 26.07.11b3 | AppImage and Windows build switched to **Python 3.14** (previously 3.13) |
| 26.07.11b2 | Dependencies updated: Tcl/Tk 9.0.4, libffi 3.7.1, zeroconf 0.150.0, prettytable 3.18.0, wcwidth 0.8.2 |
| 26.07.11b1 | Apply configuration: dedicated checkbox "Also apply motion detection (VMD4)" (analogous to the stream profiles); CLI `config --no-vmd4` |
| 26.07.11 | Configuration: **motion detection (VMD4)** is exported when reading and applied when importing (dedicated VMD4 control API, GUI switch + CLI `--no-vmd4`); read-only `Properties.*` parameters are skipped when applying (newer firmware otherwise rejected the whole batch) |
| 26.07.10 | Windows: settings (`settings.json`) are stored portably next to the EXE instead of in `%APPDATA%` |
| 26.06.29b1 | Batch import: create regular users and ONVIF users from a text file (GUI buttons + CLI `user-import`/`onvif-import`) |
| 26.06.29 | Read a camera's configuration and save it as ADM `.cfg` – with parameter selection and search (GUI) or CLI `config-export` |
| 26.06.28b9 | UI: window width to 1250x550 + empty endless column; bug #11 (camera search) fixed |
| 26.06.28b8 | Refactor: language menu with submenu for German/English; SESSION.md updated |
| 26.06.28b7 | Fix: language setting is respected after restart (Settings/Camera Settings buttons) |
| 26.06.28b5 | – |
| 26.06.28b4 | Language selection (German/English) implemented |
| 26.06.28b3 | Documentation updated |
| 26.06.28b2 | Export respects visible columns (GUI only); disclaimer notice in toolbar |
| 26.06.28b1 | Disclaimer notice added to the toolbar |
| 26.06.28 | Fix: settings dropdown no longer shows artifacts (0,0) |
| 26.06.21b29 | Prepare Windows .exe (PyInstaller) |

</details>

---

## License

This program is licensed under the **GNU General Public License v3.0 or later
(GPL-3.0-or-later)** – see [LICENSE](LICENSE).

Copyright (C) 2026 Mirik

The third-party components bundled in the AppImage keep their respective licenses,
documented in [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md).

> **Note:** This program was developed with the help of AI (Claude Opus 4.8,
> Anthropic).
