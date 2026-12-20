#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
cd "$(dirname "$0")"
VERSION="4.2.0"
RED='\\033[1;91m'; DIM='\\033[2m'; WHITE='\\033[1;97m'; RESET='\\033[0m'
clear 2>/dev/null || true
printf '%b\\n' "${RED}╔══════════════════════════════════════════════════════════════╗"
printf '%b\\n' "${WHITE}║                    OVERTOOL INSTALLER                        ║"
printf '%b\\n' "${RED}║                     REDLINE // 4.2.0                          ║"
printf '%b\\n' "╚══════════════════════════════════════════════════════════════╝${RESET}"
progress(){
  local label="$1" i
  printf '\\n%b  %-32s%b ' "$RED" "$label" "$RESET"
  for ((i=0;i<24;i++)); do printf '%b█%b' "$RED" "$RESET"; sleep 0.025; done
  printf ' %bDONE%b\\n' "$RED" "$RESET"
}
fail(){ printf '\\n%b[!] Installation stopped: %s%b\\n' "$RED" "$1" "$RESET"; exit 1; }
[[ -n "${PREFIX:-}" && "$PREFIX" == *com.termux* ]] || fail "Run this installer inside Termux."
command -v pkg >/dev/null 2>&1 || fail "Termux pkg command was not found."
progress "Refreshing package lists"
pkg update -y || fail "Package index update failed."
progress "Installing diagnostic dependencies"
pkg install -y bash coreutils curl dnsutils iproute2 net-tools traceroute whois openssl netcat-openbsd procps jq git || fail "Dependency installation failed."
progress "Preparing OverTool directories"
mkdir -p reports
chmod +x overt.sh install.sh
progress "Checking project files"
for file in overt.sh lib/common.sh lib/network.sh lib/system.sh lib/web.sh; do [[ -s "$file" ]] || fail "Missing or empty file: $file"; done
for file in overt.sh install.sh lib/*.sh; do bash -n "$file" || fail "Bash syntax error in $file"; done
printf '\\n%b  INSTALLATION COMPLETE%b\\n' "$RED" "$RESET"
printf '  Version : %s\\n  Launch  : ./overt.sh\\n  Help    : ./overt.sh --help\\n' "$VERSION"
printf '\\n%b  Use only on systems and networks you are authorized to test.%b\\n' "$DIM" "$RESET"