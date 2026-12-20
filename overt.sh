#!/data/data/com.termux/files/usr/bin/bash
set -u
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
[ -f "$ROOT_DIR/lib/common.sh" ] && . "$ROOT_DIR/lib/common.sh" || true
RESET='\033[0m'; BOLD='\033[1m'; DIM='\033[2m'; CYAN='\033[1;36m'; GREEN='\033[1;32m'; YELLOW='\033[1;33m'; RED='\033[1;31m'; WHITE='\033[1;97m'
NO_ANIM="${OVERTOOL_NO_ANIM:-0}"
line(){ printf "${DIM}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"; }
pause(){ printf "\n${DIM}Press Enter to return to the console...${RESET}"; read -r _; }
section(){ printf "\n${CYAN}${BOLD}  ◈  %s${RESET}\n" "$1"; line; }
need(){ command -v "$1" >/dev/null 2>&1 || { printf "${RED}[ERROR]${RESET} Missing command: %s\nRun ./install.sh first.\n" "$1"; return 1; }; }
valid_host(){ [[ "$1" =~ ^[a-zA-Z0-9._:-]+$ ]]; }
ask_host(){ printf "${GREEN}target${RESET} ${DIM}›${RESET} "; read -r HOST; if ! valid_host "$HOST"; then printf "${RED}[!] Invalid host format.${RESET}\n"; return 1; fi; }
progress(){ local label="$1" i; [ "$NO_ANIM" = "1" ] && { printf "${GREEN}[OK]${RESET} %s\n" "$label"; return; }; printf "${CYAN}%s ${RESET}" "$label"; for ((i=0;i<18;i++)); do printf "${GREEN}▰${RESET}"; sleep 0.025; done; printf " ${GREEN}READY${RESET}\n"; }
boot(){
 [ "$NO_ANIM" = "1" ] && return
 clear 2>/dev/null || true
 printf "${CYAN}${BOLD}"
 cat <<'ART'
   ___                 _____           _
  / _ \__   _____ _ __|_   _|__   ___ | |
 | | | \ \ / / _ \ '__| | |/ _ \ / _ \| |
 | |_| |\ V /  __/ |    | | (_) | (_) | |
  \___/  \_/ \___|_|    |_|\___/ \___/|_|
ART
 printf "${RESET}${DIM}  TERMUX NETWORK / DEVICE DIAGNOSTICS CONSOLE${RESET}\n\n"
 progress "INITIALIZING CORE"; progress "LOADING MODULES"; progress "CHECKING ENVIRONMENT"; sleep 0.15
}
banner(){
 clear 2>/dev/null || true
 printf "${CYAN}${BOLD}╔══════════════════════════════════════════════════════════════╗\n"
 printf "║  OVERTOOL  ${RESET}${DIM}// FIELD CONSOLE${CYAN}${BOLD}                              ║\n"
 printf "║  ${RESET}${GREEN}● ONLINE${RESET}${DIM}  ${RESET}${CYAN}AUTHORIZED DIAGNOSTICS ONLY${CYAN}${BOLD}                       ║\n"
 printf "╚══════════════════════════════════════════════════════════════╝${RESET}\n"
 printf "${DIM}  DEVICE: %s  |  ARCH: %s${RESET}\n" "$(getprop ro.product.model 2>/dev/null || echo Android)" "$(uname -m)"
 line
}
device_info(){ banner; section "SYSTEM INTELLIGENCE"; printf "${GREEN}MODEL       ${RESET}%s\n" "$(getprop ro.product.model 2>/dev/null || echo unknown)"; printf "${GREEN}MAKER       ${RESET}%s\n" "$(getprop ro.product.manufacturer 2>/dev/null || echo unknown)"; printf "${GREEN}ANDROID     ${RESET}%s\n" "$(getprop ro.build.version.release 2>/dev/null || echo unknown)"; printf "${GREEN}API LEVEL   ${RESET}%s\n" "$(getprop ro.build.version.sdk 2>/dev/null || echo unknown)"; printf "${GREEN}ARCH        ${RESET}%s\n" "$(uname -m)"; printf "${GREEN}KERNEL      ${RESET}%s\n" "$(uname -r)"; printf "${GREEN}TERMUX      ${RESET}%s\n" "${PREFIX:-not detected}"; pause; }
network_info(){ banner; section "NETWORK TELEMETRY"; printf "${GREEN}PUBLIC IP${RESET}\n"; if command -v curl >/dev/null 2>&1; then curl -fsS --max-time 8 https://api.ipify.org || echo "Unavailable"; echo; else echo "Install curl."; fi; printf "\n${GREEN}INTERFACES${RESET}\n"; if command -v ip >/dev/null 2>&1; then ip -brief addr 2>/dev/null || ip addr; else ifconfig 2>/dev/null || echo "ip/ifconfig unavailable"; fi; pause; }
dns_lookup(){ banner; section "DNS RESOLUTION"; ask_host || { pause; return; }; if command -v dig >/dev/null 2>&1; then dig "$HOST" A +noall +answer; elif command -v nslookup >/dev/null 2>&1; then nslookup "$HOST"; else echo "Install dnsutils."; fi; pause; }
ping_host(){ banner; section "ICMP CONNECTIVITY"; ask_host || { pause; return; }; printf "Packet count (1-20) [4]: "; read -r COUNT; COUNT=${COUNT:-4}; [[ "$COUNT" =~ ^[0-9]+$ ]] && ((COUNT>=1 && COUNT<=20)) || { echo "Choose 1-20."; pause; return; }; ping -c "$COUNT" "$HOST"; pause; }
trace_host(){ banner; section "ROUTE MAPPING"; ask_host || { pause; return; }; if command -v traceroute >/dev/null 2>&1; then traceroute -m 12 "$HOST"; elif command -v tracepath >/dev/null 2>&1; then tracepath "$HOST"; else echo "Install traceroute."; fi; pause; }
whois_lookup(){ banner; section "REGISTRATION INTEL"; ask_host || { pause; return; }; need whois || { pause; return; }; whois "$HOST"; pause; }
http_headers(){ banner; section "HTTP INSPECTOR"; ask_host || { pause; return; }; need curl || { pause; return; }; local URL="$HOST"; [[ "$URL" == http://* || "$URL" == https://* ]] || URL="https://$URL"; curl -sSI --max-time 12 "$URL"; pause; }
tls_info(){ banner; section "TLS CERTIFICATE INSPECTOR"; ask_host || { pause; return; }; local HOSTNAME="${HOST%%:*}"; if command -v openssl >/dev/null 2>&1; then timeout 12 openssl s_client -connect "$HOSTNAME:443" -servername "$HOSTNAME" </dev/null 2>/dev/null | openssl x509 -noout -subject -issuer -dates; else echo "Install openssl."; fi; pause; }
tcp_check(){ banner; section "TCP CONNECTIVITY"; ask_host || { pause; return; }; printf "Port (1-65535): "; read -r PORT; [[ "$PORT" =~ ^[0-9]+$ ]] && ((PORT>=1 && PORT<=65535)) || { echo "Invalid port."; pause; return; }; if command -v nc >/dev/null 2>&1; then nc -vz -w 4 "$HOST" "$PORT"; else echo "Install netcat-openbsd."; fi; pause; }
boot
while true; do
 banner
 printf "${WHITE}${BOLD}  SELECT MODULE${RESET}  ${DIM}// choose a diagnostic operation${RESET}\n\n"
 printf "  ${CYAN}[01]${RESET}  System intelligence       ${CYAN}[06]${RESET}  WHOIS lookup\n"
 printf "  ${CYAN}[02]${RESET}  Network telemetry         ${CYAN}[07]${RESET}  HTTP inspector\n"
 printf "  ${CYAN}[03]${RESET}  DNS resolution            ${CYAN}[08]${RESET}  TLS certificate inspector\n"
 printf "  ${CYAN}[04]${RESET}  ICMP connectivity         ${CYAN}[09]${RESET}  TCP connectivity check\n"
 printf "  ${CYAN}[05]${RESET}  Route mapping\n"; line; printf "  ${DIM}[0] Exit console${RESET}\n\n"
 printf "${GREEN}overt${RESET}${DIM}@termux${RESET}:${CYAN}~${RESET}\$ "; read -r CHOICE
 case "$CHOICE" in 1|01) device_info;; 2|02) network_info;; 3|03) dns_lookup;; 4|04) ping_host;; 5|05) trace_host;; 6|06) whois_lookup;; 7|07) http_headers;; 8|08) tls_info;; 9|09) tcp_check;; 0) printf "${GREEN}Session closed. Stay curious.\n${RESET}"; exit 0;; *) printf "${YELLOW}[!] Unknown module. Choose 0-9.${RESET}\n"; sleep 0.8;; esac
done
