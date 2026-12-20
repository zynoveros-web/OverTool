<div align="center">

# <code>OVERTOOL</code>

### ◈ A neon-lit network & device diagnostics console for Termux ◈

**INSPECT · DIAGNOSE · UNDERSTAND**

[![Platform](https://img.shields.io/badge/platform-Termux%20%2F%20Android-00d9ff?style=for-the-badge&logo=android&logoColor=white)](https://termux.dev/)
[![Language](https://img.shields.io/badge/language-Bash-39ff88?style=for-the-badge&logo=gnubash&logoColor=white)](https://www.gnu.org/software/bash/)
[![License](https://img.shields.io/badge/license-MIT-9b7bff?style=for-the-badge)](LICENSE)
[![Status](https://img.shields.io/badge/status-active-39ff88?style=for-the-badge)](https://github.com/zynoveros-web/OverTool)

[ INSTALL ](#-quick-install) · [ FEATURES ](#-modules) · [ DISCLAIMER ](#-disclaimer)

</div>

---

## 01 // SYSTEM ONLINE

OverTool is a menu-driven Bash toolkit built for **Termux on Android**. It wraps useful system and network diagnostics in a slick, neon-styled terminal interface with an animated startup sequence.

> A cyberpunk-inspired security operations console aesthetic — focused on legitimate diagnostics, not breaking into systems.

## 02 // CONSOLE PREVIEW

```text
   ___                 _____           _
  / _ \__   _____ _ __|_   _|__   ___ | |
 | | | \ \ / / _ \ '__| | |/ _ \ / _ \| |
 | |_| |\ V /  __/ |    | | (_) | (_) | |
  \___/  \_/ \___|_|    |_|\___/ \___/|_|

  TERMUX NETWORK / DEVICE DIAGNOSTICS CONSOLE

  INITIALIZING CORE  ▰▰▰▰▰▰▰▰▰▰▰▰▰▰▰▰▰▰ READY
  LOADING MODULES    ▰▰▰▰▰▰▰▰▰▰▰▰▰▰▰▰▰▰ READY

  ╔══════════════════════════════════════════════════════════════╗
  ║  OVERTOOL  // FIELD CONSOLE                                  ║
  ║  ● ONLINE  AUTHORIZED DIAGNOSTICS ONLY                       ║
  ╚══════════════════════════════════════════════════════════════╝

  [01] System intelligence       [06] WHOIS lookup
  [02] Network telemetry         [07] HTTP inspector
  [03] DNS resolution            [08] TLS certificate inspector
  [04] ICMP connectivity         [09] TCP connectivity check
  [05] Route mapping
```

## 03 // MODULES

| Module | Capability |
|:--|:--|
| **System intelligence** | Android model, manufacturer, OS, API, architecture and kernel |
| **Network telemetry** | Public IP and local network interfaces |
| **DNS resolution** | Resolve a hostname to DNS records |
| **ICMP connectivity** | Ping a host with a bounded packet count |
| **Route mapping** | Trace the network route to a host |
| **WHOIS lookup** | Retrieve public domain/IP registration data |
| **HTTP inspector** | View HTTP response headers |
| **TLS inspector** | Display certificate subject, issuer and validity dates |
| **TCP connectivity** | Check whether a selected TCP port accepts a connection |

## 04 // QUICK INSTALL

Run these commands in **Termux**:

```bash
pkg update -y && pkg install -y git
git clone https://github.com/zynoveros-web/OverTool.git
cd OverTool
chmod +x install.sh overt.sh
./install.sh
./overt.sh
```

### Animation control

Disable the animated startup sequence for a faster launch:

```bash
OVERTOOL_NO_ANIM=1 ./overt.sh
```

## 05 // REQUIREMENTS

- Android device with Termux
- Internet connection for online lookups
- Bash and the dependencies installed by `install.sh`

## 06 // PROJECT STRUCTURE

```text
OverTool/
├── overt.sh          # Main animated terminal interface
├── install.sh        # Termux dependency installer
├── lib/
│   └── common.sh     # Shared helpers
├── DISCLAIMER.md     # Use-at-your-own-risk notice
├── LICENSE           # MIT license
└── README.md
```

## 07 // DISCLAIMER

OverTool is provided for educational and authorized security testing and network diagnostics only.

The developer and contributors are not responsible or liable for misuse, damage, data loss, legal consequences, or other issues resulting from use of this software. You are solely responsible for your actions. Obtain permission before testing systems, networks, or devices that you do not own or administer.

**Use OverTool at your own risk. By using this software, you accept full responsibility for your actions.**

This project provides diagnostic functionality. It is not an exploitation framework and does not include credential theft, stealth, or destructive features.

Full notice: [DISCLAIMER.md](DISCLAIMER.md).

---

<div align="center">

### END OF TRANSMISSION // OVERTOOL

Made for Termux · Built with Bash · Use responsibly

</div>
