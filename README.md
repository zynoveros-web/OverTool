<div align="center">

<img src="assets/overtool-banner.svg" alt="OverTool Redline" width="100%">

# OVERTOOL 6.0 — REDLINE CONTROL

### FIVE-TOOL TERMUX DIAGNOSTICS CONSOLE

[![Platform](https://img.shields.io/badge/PLATFORM-TERMUX%20%2F%20ANDROID-171717?style=for-the-badge&logo=android)](https://termux.dev/)
[![Language](https://img.shields.io/badge/BUILT_WITH-BASH%20%2B%20PYTHON-171717?style=for-the-badge)](https://www.gnu.org/software/bash/)
[![Edition](https://img.shields.io/badge/EDITION-REDLINE-B91C1C?style=for-the-badge)](https://github.com/zynoveros-web/OverTool)

**FIVE CORE TOOLS. ONE TERMINAL. NO PLUGIN SYSTEM.**\n\nVersion 6.0 adds an optional ClamAV-based malware scan to the Security Diagnostics suite, alongside Bluetooth discovery. Malware scanning is limited to files Termux can access.

[INSTALL](#installation) · [TOOLS](#five-core-tools) · [UPDATING](#updating) · [RESPONSIBLE-USE](#responsible-use)
</div>

## Overview
OverTool is a black-and-red Termux diagnostics console. Version 5.1 is organized around exactly five main tools, with focused sub-tools inside network, web and security sections.

- Bash-first terminal interface with a Python helper for phone-number metadata.
- Animated installer with dependency and syntax checks.
- Startup GitHub update notice with a dedicated full-replacement updater.
- Local reports; no plugin manager or module marketplace.
- No silent background scans or automatic updates.

## Five core tools

| # | Tool | Features |
|---|---|---|
| 01 | **Phone Intelligence** | International number parsing, calling code, region description, carrier metadata when available, number type, validity and time zones |
| 02 | **Device Intelligence** | This Android device details, storage, processes, memory, battery and nearby discoverable Bluetooth devices |
| 03 | **Network Intelligence** | Public/local IP, interfaces, routes, DNS, ping, traceroute, TCP connectivity and WHOIS |
| 04 | **Web Intelligence** | Website headers, redirects, server hints, HTTP security headers and TLS certificate details |
| 05 | **Security Diagnostics** | Authorized TCP checks, WHOIS, route tracing, HTTP/TLS review, JSON report and optional ClamAV malware scan |

### Phone Intelligence — important limits
Phone Intelligence uses the Python phonenumbers metadata library. A phone number can provide numbering-plan information: country calling code, region description, possible/valid status, number type and sometimes carrier metadata.

**A phone number does not reveal the handset model, device name, live GPS position or a person's home address.** The tool labels handset and home-address data as unavailable rather than guessing. Numbering location is not a person's current location or residence. Carrier metadata may be unavailable or stale, especially after number portability.

## Installation
Run inside Termux:

```bash
pkg update -y
pkg install -y git
git clone https://github.com/zynoveros-web/OverTool.git
cd OverTool
chmod +x install.sh overt.sh
./install.sh
./overt.sh
```

The installer installs Termux command-line dependencies, Python, the Termux:API command package and the phonenumbers library. It attempts to install ClamAV when available in the configured Termux repositories, prepares reports, and checks Bash and Python syntax. For Bluetooth discovery, also install the **Termux:API Android app** from the same trusted source as Termux and grant Nearby devices/Bluetooth permissions.

## Bluetooth discovery\n\nOpen **Device Intelligence → Discover nearby Bluetooth devices**. Enable Bluetooth and grant Android permissions when prompted. Only discoverable nearby devices may appear, and names/addresses can be unavailable. This feature does not connect to devices, bypass pairing, or guess PINs/passwords.\n\n## Malware Defense

Choose **Security Diagnostics → Malware scan (ClamAV)**. The scanner uses ClamAV signatures when the `clamscan` command is installed and attempts to refresh definitions with `freshclam`. If ClamAV is unavailable, install it with `pkg install clamav` if your configured Termux repository provides the package. Scan only folders you are authorized to inspect. The scan does not delete or quarantine files automatically. Android app-private storage is generally inaccessible without Android-level privileges, and a clean scan is not a guarantee that a device is malware-free. No scanner can promise to detect or remove every threat in seconds.

## Updating
From the cloned repository directory, run the updater:

```bash
./update.sh
```

It fetches GitHub, checks for a newer commit, replaces tracked project files with the latest branch, removes obsolete untracked project files, preserves `reports/`, and reruns the installer. It asks for confirmation before replacing files.

To explicitly skip the confirmation and replace the old version in one command:

```bash
./update.sh --replace
```

**Warning:** `--replace` overwrites local edits and deletes untracked files inside the OverTool folder, except `reports/`. Back up anything important first. At startup, OverTool displays these updater commands when GitHub has a newer build. Updates are never applied automatically.

## Quick commands
```bash
./overt.sh
./overt.sh --no-anim
./overt.sh --version
./overt.sh --help
./update.sh
./update.sh --replace
```

## Reports and optional integrations
Reports are saved locally in reports/. Wi-Fi information may be available through the optional Termux:API app and Android permissions. Results depend on device, Android release and permissions.

## Responsible use
OverTool is intended for device information and authorized network diagnostics. Only inspect devices, domains and networks you own or have explicit permission to assess. It does not provide unauthorized device tracking, private subscriber lookups, credential theft, stealth or exploitation functionality.

Phone-number metadata is not identity verification. Do not use numbering descriptions to infer a person's home, movements or identity.

Read [DISCLAIMER.md](DISCLAIMER.md), [SECURITY.md](SECURITY.md) and [CONTRIBUTING.md](CONTRIBUTING.md).

[GitHub repository](https://github.com/zynoveros-web/OverTool) · [Issues](https://github.com/zynoveros-web/OverTool/issues) · [Actions](https://github.com/zynoveros-web/OverTool/actions)
