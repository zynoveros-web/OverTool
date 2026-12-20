<div align="center">

# <code>OVERTOOL 3.0</code>

### RED TEAM EDITION · TERMUX SECURITY & NETWORK OPERATIONS CONSOLE

**OBSERVE // INSPECT // DIAGNOSE**

![Platform](https://img.shields.io/badge/PLATFORM-TERMUX%20%2F%20ANDROID-b91c1c?style=for-the-badge&logo=android&logoColor=white)
![Language](https://img.shields.io/badge/LANGUAGE-BASH-ef4444?style=for-the-badge&logo=gnubash&logoColor=white)
![Edition](https://img.shields.io/badge/EDITION-ULTIMATE-991b1b?style=for-the-badge)
![License](https://img.shields.io/badge/LICENSE-MIT-6b7280?style=for-the-badge)

[ INSTALL ](#-quick-deploy) · [ MODULES ](#-operations-deck) · [ DISCLAIMER ](#-responsible-use)

</div>

---

## 00 // ACCESS GRANTED

OverTool is a modular Bash toolkit for Termux. Version 3.0 brings a red-team-inspired terminal interface, animated startup, system telemetry, network diagnostics, web inspection, Wi-Fi integration, and local report generation.

The interface is cinematic; the tools perform real diagnostic operations. It is not an intrusion or exploitation framework.

## 01 // TERMINAL PREVIEW

```text
   ___                 _____           _
  / _ \__   _____ _ __|_   _|__   ___ | |
 | | | \ \ / / _ \ '__| | |/ _ \ / _ \| |
 | |_| |\ V /  __/ |    | | (_) | (_) | |
  \___/  \_/ \___|_|    |_|\___/ \___/|_|

  ULTIMATE RED EDITION // TERMUX SECURITY CONSOLE

  BOOTING CORE              ▰▰▰▰▰▰▰▰▰▰▰▰▰▰ OK
  LOADING DIAGNOSTIC MODULES ▰▰▰▰▰▰▰▰▰▰▰▰ OK

  ╔══════════════════════════════════════════════════════════════════╗
  ║  OVERTOOL 3.0  // RED TEAM FIELD CONSOLE                         ║
  ║  ● SYSTEM READY  |  AUTHORIZED DIAGNOSTICS ONLY                  ║
  ╚══════════════════════════════════════════════════════════════════╝

  [01] Live system dashboard     [08] Web inspector
  [02] Network intelligence      [09] HTTP security headers
  [03] DNS intelligence          [10] TLS certificate analysis
  [04] Latency / ping            [11] Device intelligence
  [05] Route mapping             [12] Wi-Fi analyzer
  [06] TCP connectivity          [13] Report center
  [07] WHOIS lookup              [14] Settings
```

## 02 // OPERATIONS DECK

| Module | Real functionality |
|---|---|
| **Live dashboard** | Device identity, Android version, uptime, memory, storage and battery snapshot |
| **Network intelligence** | Public IP, local interfaces, default routes and neighbor cache |
| **DNS intelligence** | A, AAAA, MX, NS, TXT, CNAME, SOA and CAA lookups |
| **Latency / ping** | Bounded ICMP reachability and latency check |
| **Route mapping** | Traceroute / tracepath |
| **TCP connectivity** | Check one user-selected TCP port on a host |
| **WHOIS lookup** | Public registration data |
| **Web inspector** | HTTP response headers and basic server hints |
| **HTTP security headers** | Presence review of common browser security headers |
| **TLS analysis** | Certificate subject, issuer, serial, dates and SHA-256 fingerprint |
| **Device intelligence** | Android build properties, storage and process snapshot |
| **Wi-Fi analyzer** | Current connection and nearby scan through optional Termux:API |
| **Report center** | Generate and list local system snapshot reports |
| **Settings** | Toggle startup animation and open report directory |

## 03 // QUICK DEPLOY

Run in Termux:

```bash
pkg update -y && pkg install -y git
git clone https://github.com/zynoveros-web/OverTool.git
cd OverTool
chmod +x install.sh overt.sh
./install.sh
./overt.sh
```

Update an existing installation:

```bash
cd OverTool
git pull
chmod +x install.sh overt.sh
./install.sh
./overt.sh
```

Disable the animated startup:

```bash
OVERTOOL_NO_ANIM=1 ./overt.sh
```

## 04 // OPTIONAL WI-FI INTEGRATION

Wi-Fi details and scan features use Termux:API.

1. Install the **Termux:API Android app** from the same trusted source used for Termux.
2. In Termux, run:

```bash
pkg install termux-api
```

3. Grant the required Android permissions (including location / nearby Wi-Fi permissions where requested).
4. Reopen OverTool and choose **Wi-Fi analyzer**.

Availability depends on Android version, device vendor restrictions and permissions. OverTool shows a fallback if the API is unavailable.

## 05 // PROJECT MAP

```text
OverTool/
├── overt.sh
├── install.sh
├── lib/
│   ├── common.sh
│   ├── system.sh
│   ├── network.sh
│   └── web.sh
├── reports/             # Generated locally; ignored by Git
├── README.md
├── DISCLAIMER.md
└── LICENSE
```

## 06 // SAFETY & SCOPE

OverTool performs diagnostics such as DNS queries, connectivity checks, certificate inspection and HTTP header review. Only test systems and networks you own or have explicit permission to assess. Port checks and route diagnostics can generate network traffic and may be logged by the destination.

No credential theft, exploitation, persistence, stealth, destructive actions or unauthorized access functionality is included.

## 07 // DISCLAIMER

OverTool is provided for educational and authorized security testing and network diagnostics only.

The developer and contributors are not responsible or liable for misuse, damage, data loss, legal consequences, or other issues resulting from use of this software. You are solely responsible for your actions. Obtain permission before testing systems, networks, or devices that you do not own or administer.

**Use OverTool at your own risk. By using this software, you accept full responsibility for your actions.**

See [DISCLAIMER.md](DISCLAIMER.md).

---

<div align="center">

### END OF TRANSMISSION // OVERTOOL 3.0

BUILT FOR TERMUX · POWERED BY BASH · USE RESPONSIBLY

</div>
