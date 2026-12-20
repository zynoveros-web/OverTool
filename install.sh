#!/data/data/com.termux/files/usr/bin/bash
set -e
cd "$(dirname "$0")"
echo "[OverTool 4.1] Updating Termux packages..."
pkg update -y
pkg install -y bash coreutils curl dnsutils iproute2 net-tools traceroute whois openssl netcat-openbsd procps jq
echo
echo "Optional Wi-Fi integration:"
echo "  Install the Termux:API Android app from the same trusted source as Termux."
echo "  Then run: pkg install termux-api"
chmod +x overt.sh install.sh
mkdir -p reports
echo
echo "[+] OverTool 4.1 installed."
echo "Run: ./overt.sh"
