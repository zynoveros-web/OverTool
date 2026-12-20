#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
cd "$(dirname "$0")"
VERSION="6.1.0"
RED='\033[1;91m'; WHITE='\033[1;97m'; DIM='\033[2m'; RESET='\033[0m'
clear 2>/dev/null || true
printf '%b\n' "${RED}╔══════════════════════════════════════════════════════════════╗"
printf '%b\n' "${WHITE}║                  OVERTOOL // REDLINE                         ║"
printf '%b\n' "${RED}║                       INSTALLER 6.1                           ║"
printf '%b\n' "╚══════════════════════════════════════════════════════════════╝${RESET}"
progress(){ local label="$1" i; printf '\n%b  %-34s%b ' "$RED" "$label" "$RESET"; for ((i=0;i<22;i++)); do printf '%b█%b' "$RED" "$RESET"; sleep 0.025; done; printf ' %bDONE%b\n' "$RED" "$RESET"; }
fail(){ printf '\n%b[!] %s%b\n' "$RED" "$1" "$RESET"; exit 1; }
[[ -n "${PREFIX:-}" && "$PREFIX" == *com.termux* ]] || fail "Run this installer inside Termux."
command -v pkg >/dev/null 2>&1 || fail "Termux pkg was not found."
progress "Refreshing Termux packages"
pkg update -y || fail "Package update failed."
progress "Installing core diagnostic tools"
pkg install -y bash coreutils curl dnsutils iproute2 net-tools traceroute whois openssl netcat-openbsd procps jq git python termux-api || fail "Dependency installation failed."
progress "Checking optional malware scanner"
if pkg install -y clamav; then echo "ClamAV installed."; else echo "[INFO] ClamAV is unavailable in this Termux repository; other tools will still work."; fi
progress "Installing phone metadata library"
python -m pip install --user --upgrade phonenumbers || fail "Could not install phonenumbers."
progress "Preparing OverTool directories"
mkdir -p reports; chmod +x overt.sh install.sh update.sh
progress "Verifying required project files"
for f in overt.sh update.sh phone_intel.py lib/common.sh lib/network.sh lib/system.sh lib/web.sh lib/malware.sh; do [[ -s "$f" ]] || fail "Missing or empty file: $f"; done
progress "Running syntax and dependency checks"
for f in overt.sh install.sh update.sh lib/*.sh; do bash -n "$f" || fail "Bash syntax error in $f"; done
python -m py_compile phone_intel.py || fail "Phone Intelligence Python syntax check failed."
python -c 'import phonenumbers' >/dev/null 2>&1 || fail "Phone metadata library is not importable."
printf '\n%b OVERTOOL %s INSTALLED%b\n' "$RED" "$VERSION" "$RESET"
printf '  Launch: ./overt.sh\n  Update: ./update.sh\n  Replace old version: ./update.sh --replace\n  Help:   ./overt.sh --help\n'
printf '\n%bUse only on systems and networks you are authorized to inspect.%b\n' "$DIM" "$RESET"
