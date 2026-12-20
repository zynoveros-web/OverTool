# OverTool

**OverTool** is a Bash-based, menu-driven networking and device diagnostics toolkit designed for Termux on Android.

## Features

- Android device, OS, kernel, and Termux information
- Network interface information and public IP lookup
- DNS lookup
- Ping diagnostics
- Traceroute
- WHOIS lookup
- HTTP response headers
- TLS certificate summary
- Basic TCP connection checks

## Installation

Open Termux and run:

```bash
pkg update -y
pkg install -y git
git clone https://github.com/zynoveros-web/OverTool.git
cd OverTool
chmod +x install.sh overt.sh
./install.sh
```

Start the toolkit:

```bash
./overt.sh
```

## Requirements

- Android with Termux
- Internet access for online lookups
- Some checks require the packages installed by `install.sh`

## Disclaimer — Use at Your Own Risk

OverTool is provided for educational and authorized security testing and network diagnostics only.

The developer and contributors are not responsible or liable for misuse, damage, data loss, legal consequences, or other issues resulting from the use of this software.

You are solely responsible for how you use OverTool. Obtain permission before testing systems, networks, or devices that you do not own or administer.

**Use OverTool at your own risk. By using this software, you accept full responsibility for your actions.**

## Scope

OverTool currently provides diagnostic checks only. It does not include exploitation, credential theft, stealth, or destructive functionality. Results may be incomplete or inaccurate depending on the device, network, and installed packages.

## License

MIT. See [LICENSE](LICENSE).
