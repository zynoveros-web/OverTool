<div align="center">

<img src="assets/overtool-banner.svg" alt="OverTool — Redline Edition" width="100%">

# OVERTOOL 4.2 · REDLINE

### TERMUX NETWORK & SECURITY DIAGNOSTICS CONSOLE

[![Platform](https://img.shields.io/badge/PLATFORM-TERMUX%20%2F%20ANDROID-171717?style=for-the-badge&logo=android&logoColor=white)](https://termux.dev/)
[![Language](https://img.shields.io/badge/BUILT_WITH-BASH-171717?style=for-the-badge&logo=gnubash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Edition](https://img.shields.io/badge/EDITION-REDLINE-B91C1C?style=for-the-badge)](https://github.com/zynoveros-web/OverTool)
[![License](https://img.shields.io/badge/LICENSE-MIT-333333?style=for-the-badge)](LICENSE)
[![Shell validation](https://github.com/zynoveros-web/OverTool/actions/workflows/shell-validation.yml/badge.svg)](https://github.com/zynoveros-web/OverTool/actions/workflows/shell-validation.yml)

**INSPECT / DIAGNOSE / UNDERSTAND**

[INSTALL](#-deploy) · [FEATURES](#-operations-deck) · [USAGE](#-quick-commands) · [SECURITY](SECURITY.md) · [CONTRIBUTE](CONTRIBUTING.md)

</div>

---

## 00 — SYSTEM BRIEF

**OverTool** is a modular, all-in-one Bash console built for **Termux on Android**. It brings everyday device, network, DNS, web and TLS diagnostics into one keyboard-driven interface with a distinctive black-and-red terminal experience.

> A cinematic interface backed by real command-line diagnostics. No fabricated diagnostic findings and no plugin framework.

- **Built-in only:** modules ship with the repository; no plugin system or external module marketplace.
- **Transparent:** uses familiar Termux utilities and displays their output.
- **Local-first:** reports are saved on the device in the `reports/` directory.
- **Permission-minded:** intended for systems and networks you own or are explicitly authorized to assess.

## 01 — OPERATIONS DECK

| Module | Capability |
|---|---|
| 01 · System dashboard | Android/device details, uptime, memory, storage and battery snapshot |
| 02 · Network intelligence | Public IP, local interfaces, default route and neighbour cache |
| 03 · DNS intelligence | A, AAAA, MX, NS, TXT, CNAME, SOA and CAA queries |
| 04 · Latency check | Bounded ICMP reachability and packet timing |
| 05 · Route mapping | Traceroute / tracepath diagnostics |
| 06 · TCP connectivity | Check a single selected host and TCP port |
| 07 · WHOIS | Public domain/IP registration lookup |
| 08 · Web inspector | HTTP response headers, redirects and server hints |
| 09 · Header review | Presence review of common browser security headers |
| 10 · TLS analysis | Certificate subject, issuer, serial, validity and SHA-256 fingerprint |
| 11 · Device intelligence | Android build properties, storage and process snapshot |
| 12 · Wi-Fi analyzer | Current connection and nearby scan through optional Termux:API |
| 13 · Report center | Generate and browse local text reports |
| 14 · Settings | Session animation toggle and report-directory access |
| 15 · JSON report export | Validated JSON snapshot of device and network metadata |

## 02 — DEPLOY

### Fresh installation

Open Termux and run:

```bash
pkg update -y
pkg install -y git
git clone https://github.com/zynoveros-web/OverTool.git
cd OverTool
chmod +x install.sh overt.sh
./install.sh
./overt.sh
```

### Update an existing installation

```bash
cd ~/OverTool
git pull --ff-only
./install.sh
./overt.sh
```

OverTool checks the GitHub `origin` branch at startup. If the local checkout is behind, it displays an **UPDATE AVAILABLE** notice with the update command. The check needs an internet connection and a Git clone; it never silently overwrites your files.

The installer shows a staged loading bar, installs required command-line dependencies, checks required project files and runs `bash -n` syntax checks. It does not install a plugin manager or third-party module framework.

## 03 — QUICK COMMANDS

```bash
# Launch the interactive console
./overt.sh

# Launch without the animated startup
OVERTOOL_NO_ANIM=1 ./overt.sh

# Show command-line help
./overt.sh --help

# Show installed version
./overt.sh --version
```

## 04 — HOSTNAME INPUT

Enter a hostname such as `example.com` or an IP address such as `1.1.1.1`. Do not include `https://`, a URL path or query string. OverTool validates host labels and IPv4 octets before running a diagnostic.

## 05 — OPTIONAL WI-FI SUPPORT

Wi-Fi information uses the official Termux:API integration and is optional.

1. Install the Termux:API Android app from the same trusted distribution source as your Termux app.
2. Install the Termux package:

   ```bash
   pkg install termux-api
   ```

3. Grant Android permissions requested by the API app, including nearby Wi-Fi or location permissions where applicable.
4. Reopen OverTool and select **12 · Wi-Fi analyzer**.

Android version, device vendor restrictions and permission settings can limit scan results. OverTool should report when the API is unavailable rather than inventing results.

## 06 — REPOSITORY MAP

```text
OverTool/
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.yml
│   │   └── feature_request.yml
│   ├── workflows/
│   │   └── shell-validation.yml
│   └── PULL_REQUEST_TEMPLATE.md
├── assets/
│   └── overtool-banner.svg
├── lib/
│   ├── common.sh
│   ├── network.sh
│   ├── system.sh
│   └── web.sh
├── reports/                 # generated locally; ignored by Git
├── CONTRIBUTING.md
├── DISCLAIMER.md
├── LICENSE
├── README.md
├── SECURITY.md
├── CHANGELOG.md
├── install.sh
└── overt.sh
```

## 07 — VALIDATION & QUALITY

Every push and pull request runs the repository's shell-validation workflow. It checks Bash syntax for tracked shell scripts using `bash -n`.

This is a syntax check, not a full device integration test. Real command behaviour can vary across Android versions, Termux releases, permissions and device vendors.

[View workflow runs →](https://github.com/zynoveros-web/OverTool/actions/workflows/shell-validation.yml)

## 08 — RESPONSIBLE USE

OverTool is a diagnostics utility, not an exploitation framework. It does not provide credential theft, persistence, stealth, destructive actions or unauthorized access features.

Only inspect devices, domains and networks you own or have explicit permission to assess. Connectivity checks, DNS requests and web inspection generate traffic and may be logged by remote systems. A missing HTTP security header is not, by itself, proof of a vulnerability.

Read the full [Disclaimer](DISCLAIMER.md) and [Security Policy](SECURITY.md).

## 09 — ROADMAP

- [x] Modular Bash core and 15 built-in diagnostic modules
- [x] Red terminal interface and optional Wi-Fi integration
- [x] Local text report generation
- [x] Automated Bash syntax workflow
- [x] Repository contribution and issue templates
- [x] Structured JSON report export
- [ ] More robust input and network error handling
- [ ] Automated shell linting and test fixtures
- [ ] Tagged releases with installation notes

Roadmap items are plans, not promises or claims of completed functionality.

## 10 — CONTRIBUTING

Bug reports, documentation fixes and practical feature proposals are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request. Keep additions Bash-native, documented, permission-based and compatible with Termux.

---

<div align="center">

**OVERTOOL // REDLINE**

*BUILT FOR TERMUX · POWERED BY BASH · RUN WITH PERMISSION*

[Repository](https://github.com/zynoveros-web/OverTool) · [Issues](https://github.com/zynoveros-web/OverTool/issues) · [Actions](https://github.com/zynoveros-web/OverTool/actions)

</div>
