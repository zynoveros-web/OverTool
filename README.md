# OverTool

A Bash-based networking and device diagnostics toolkit for Termux.

Designed for devices and systems you own or have explicit permission to test.

## Features
- Device and Termux information
- Public/local IP and network information
- DNS lookup, ping, traceroute and WHOIS
- HTTP response headers and TLS certificate summary
- Limited TCP port checks for one authorized host

## Install
```bash
pkg update && pkg upgrade
pkg install git
git clone https://github.com/zynoveros-web/OverTool.git
cd OverTool
bash install.sh
```

Run with `bash overt.sh`.

## Safety
Only test systems you own or are authorized to assess. OverTool is not an exploitation or vulnerability-scanning tool.

## Disclaimer
OverTool is provided for educational and authorized security testing purposes only. The developer and contributors are not responsible or liable for misuse, damage, data loss, legal consequences, or other issues resulting from use of this software. You are solely responsible for your actions and must obtain permission before testing systems, networks, or devices you do not own. **Use OverTool at your own risk.**

See [DISCLAIMER.md](DISCLAIMER.md) for the full disclaimer.

## Project layout
```text
OverTool/
├── overt.sh
├── install.sh
├── README.md
├── DISCLAIMER.md
├── LICENSE
├── .gitignore
└── lib/common.sh
```

## License
MIT. See `LICENSE`.
