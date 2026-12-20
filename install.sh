#!/data/data/com.termux/files/usr/bin/bash
set -e
echo "Installing OverTool dependencies..."
pkg update -y
pkg install -y bash coreutils curl dnsutils iproute2 net-tools traceroute whois openssl netcat-openbsd
chmod +x overt.sh
echo "Done. Start OverTool with: ./overt.sh"
