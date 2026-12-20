<div align="center">

<img src="assets/overtool-banner.svg" alt="OverTool Redline" width="100%">

# OVERTOOL 6.1 — REDLINE CONTROL

### THE TERMUX DIAGNOSTICS COMMAND DECK

[![Platform](https://img.shields.io/badge/PLATFORM-TERMUX%20%2F%20ANDROID-111111?style=for-the-badge&logo=android)](https://termux.dev/)
[![Shell](https://img.shields.io/badge/CORE-BASH-111111?style=for-the-badge&logo=gnubash)](https://www.gnu.org/software/bash/)
[![Python](https://img.shields.io/badge/ENGINE-PYTHON-111111?style=for-the-badge&logo=python)](https://www.python.org/)
[![Version](https://img.shields.io/badge/VERSION-6.1.0-DC2626?style=for-the-badge)](https://github.com/zynoveros-web/OverTool/releases)
[![License](https://img.shields.io/badge/USE-AUTHORIZED%20ONLY-7F1D1D?style=for-the-badge)](DISCLAIMER.md)

**INSPECT · DIAGNOSE · UNDERSTAND**

[ INSTALL ](#-quick-install)　[ FEATURES ](#-the-five-core-tools)　[ UPDATES ](#-update--replace)　[ CHANGELOG ](CHANGELOG.md)　[ REPORT ISSUE ](https://github.com/zynoveros-web/OverTool/issues)

</div>

---

## ◈ The experience

OverTool is a black-and-red terminal diagnostics suite for Termux on Android. Its Redline interface combines animated startup feedback, a refreshed command deck, device status, GitHub update notices and five focused diagnostic tools.

> **One command deck. Five core tools. No plugin system.**

| Capability | Included |
|---|---|
| Animated terminal interface | Redline boot sequence, progress animation and refreshed status header |
| GitHub update awareness | Startup update check with clear update instructions |
| Full replacement updater | Replace the old project with the current GitHub version |
| Local reports | Save diagnostic output under `reports/` |
| Safe-by-design workflow | No silent scans, automatic deletion or background updates |

## ◈ The five core tools

| ID | Module | What it does |
|:--:|---|---|
| 01 | **Phone Intelligence** | Numbering-plan metadata, region description, number type, validity and time zones |
| 02 | **Device Intelligence** | Android device details, storage, processes, memory, battery and discoverable Bluetooth devices |
| 03 | **Network Intelligence** | IP information, interfaces, routes, DNS, ping, traceroute, TCP connectivity and WHOIS |
| 04 | **Web Intelligence** | Website headers, redirects, server hints, HTTP security headers and TLS certificates |
| 05 | **Security Diagnostics** | Authorized TCP checks, WHOIS, route tracing, HTTP/TLS review, JSON reports and optional ClamAV scan |

### Phone-number privacy limits

A phone number does not reveal a handset model, device name, live GPS position or home address. Numbering-plan location is not a person's current location or residence. Carrier metadata can be unavailable or outdated.

### Bluetooth discovery

Bluetooth discovery lists nearby devices that are discoverable and visible to Android. Install the Termux:API Android companion app from the same trusted source as Termux and grant the required Android permissions. It does not pair with devices, bypass pairing or guess PINs/passwords.

### Malware scanning

The optional malware scanner uses ClamAV signatures when available. It scans only files Termux can access, may attempt a signature update, and saves scan output locally. It does not automatically delete or quarantine files. A clean scan is not a guarantee that a device is malware-free.

## ◈ Quick install

Run in Termux:

```bash
pkg update -y
pkg install -y git
git clone https://github.com/zynoveros-web/OverTool.git
cd OverTool
chmod +x install.sh overt.sh update.sh
./install.sh
./overt.sh
```

## ◈ Update / replace

Update an existing installation:

```bash
cd ~/OverTool
./update.sh
```

Full replacement from GitHub:

```bash
cd ~/OverTool
./update.sh --replace
```

The updater fetches the latest GitHub branch, replaces tracked project files, removes obsolete untracked project files and reruns the installer. The `reports/` folder is preserved.

**Important:** `--replace` overwrites local tracked edits and removes untracked files inside the OverTool directory, except `reports/`. Back up anything important first.

## ◈ Terminal controls

```bash
./overt.sh             # Launch Redline
./overt.sh --no-anim   # Launch without startup animation
./overt.sh --version   # Show installed version
./overt.sh --help      # Show command help
./update.sh            # Update with confirmation
./update.sh --replace  # Full replacement
```

## ◈ Project quality

- Bash syntax validation for project scripts.
- Python syntax and dependency checks during installation.
- Optional dependencies fail gracefully where supported.
- Reports are stored locally in `reports/`.
- No plugin manager, hidden background service or automatic file deletion.

## ◈ Responsible use

OverTool is for device information and authorized diagnostics. Only inspect devices, domains and networks you own or have explicit permission to assess. It is not an exploitation framework and does not provide unauthorized tracking, credential theft, stealth or access bypass features.

See [DISCLAIMER.md](DISCLAIMER.md), [SECURITY.md](SECURITY.md) and [CONTRIBUTING.md](CONTRIBUTING.md).

---

<div align="center">

**OVERTOOL // REDLINE CONTROL**

[GitHub](https://github.com/zynoveros-web/OverTool) · [Issues](https://github.com/zynoveros-web/OverTool/issues) · [Actions](https://github.com/zynoveros-web/OverTool/actions)

<sub>Built for Termux. Use responsibly.</sub>

</div>
