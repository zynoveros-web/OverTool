#!/data/data/com.termux/files/usr/bin/bash
set -u

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
[ -f "$ROOT_DIR/lib/common.sh" ] && . "$ROOT_DIR/lib/common.sh" || true

C_RESET='\033[0m'; C_CYAN='\033[1;36m'; C_GREEN='\033[1;32m'; C_YELLOW='\033[1;33m'; C_RED='\033[1;31m'
banner() {
  clear 2>/dev/null || true
  printf "${C_CYAN}╔══════════════════════════════════════╗\n"
  printf "║              OVERTOOL                ║\n"
  printf "║     Termux Network & System Toolkit  ║\n"
  printf "╚══════════════════════════════════════╝${C_RESET}\n"
}
pause(){ printf "\nPress Enter to continue..."; read -r _; }
need(){ command -v "$1" >/dev/null 2>&1 || { printf "${C_RED}Missing command: %s${C_RESET}\n" "$1"; printf "Run ./install.sh first.\n"; return 1; }; }
valid_host(){ [[ "$1" =~ ^[a-zA-Z0-9._:-]+$ ]]; }
ask_host(){ printf "Host or IP: "; read -r HOST; if ! valid_host "$HOST"; then echo "Invalid host format."; return 1; fi; }

device_info(){
  banner; echo "DEVICE & TERMUX INFORMATION"
  printf "Device: %s\n" "$(getprop ro.product.model 2>/dev/null || echo unknown)"
  printf "Manufacturer: %s\n" "$(getprop ro.product.manufacturer 2>/dev/null || echo unknown)"
  printf "Android: %s\n" "$(getprop ro.build.version.release 2>/dev/null || echo unknown)"
  printf "API level: %s\n" "$(getprop ro.build.version.sdk 2>/dev/null || echo unknown)"
  printf "Architecture: %s\n" "$(uname -m)"
  printf "Kernel: %s\n" "$(uname -r)"
  printf "Shell: %s\n" "$SHELL"
  printf "Termux: %s\n" "${PREFIX:-not detected}"
  pause
}
network_info(){
  banner; echo "NETWORK INFORMATION"
  echo "Public IP (if curl and internet are available):"
  if command -v curl >/dev/null 2>&1; then curl -fsS --max-time 8 https://api.ipify.org || echo "Unavailable"; echo; else echo "Install curl."; fi
  echo "\nInterfaces:"
  if command -v ip >/dev/null 2>&1; then ip -brief addr 2>/dev/null || ip addr; else ifconfig 2>/dev/null || echo "ip/ifconfig unavailable"; fi
  pause
}
dns_lookup(){
  banner; echo "DNS LOOKUP"; ask_host || { pause; return; }
  if command -v dig >/dev/null 2>&1; then dig "$HOST" A +noall +answer
  elif command -v nslookup >/dev/null 2>&1; then nslookup "$HOST"
  else echo "Install dnsutils."; fi
  pause
}
ping_host(){
  banner; echo "PING"; ask_host || { pause; return; }
  printf "Packet count (1-20) [4]: "; read -r COUNT; COUNT=${COUNT:-4}
  [[ "$COUNT" =~ ^[0-9]+$ ]] && ((COUNT>=1 && COUNT<=20)) || { echo "Choose 1-20."; pause; return; }
  ping -c "$COUNT" "$HOST"
  pause
}
trace_host(){
  banner; echo "ROUTE TRACE"; ask_host || { pause; return; }
  if command -v traceroute >/dev/null 2>&1; then traceroute -m 12 "$HOST"
  elif command -v tracepath >/dev/null 2>&1; then tracepath "$HOST"
  else echo "Install traceroute."; fi
  pause
}
whois_lookup(){
  banner; echo "WHOIS"; ask_host || { pause; return; }
  need whois || { pause; return; }; whois "$HOST"; pause
}
http_headers(){
  banner; echo "HTTP RESPONSE HEADERS"; ask_host || { pause; return; }
  need curl || { pause; return; }
  local URL="$HOST"; [[ "$URL" == http://* || "$URL" == https://* ]] || URL="https://$URL"
  curl -sSI --max-time 12 "$URL"; pause
}
tls_info(){
  banner; echo "TLS CERTIFICATE SUMMARY"; ask_host || { pause; return; }
  local HOSTNAME="${HOST%%:*}"
  if command -v openssl >/dev/null 2>&1; then
    timeout 12 openssl s_client -connect "$HOSTNAME:443" -servername "$HOSTNAME" </dev/null 2>/dev/null | openssl x509 -noout -subject -issuer -dates
  else echo "Install openssl."; fi
  pause
}
tcp_check(){
  banner; echo "TCP CONNECTIVITY CHECK"; ask_host || { pause; return; }
  printf "Port (1-65535): "; read -r PORT
  [[ "$PORT" =~ ^[0-9]+$ ]] && ((PORT>=1 && PORT<=65535)) || { echo "Invalid port."; pause; return; }
  if command -v nc >/dev/null 2>&1; then nc -vz -w 4 "$HOST" "$PORT"
  else echo "Install netcat-openbsd."; fi
  pause
}
while true; do
  banner
  printf "  1) Device & Termux information\n  2) Network interfaces & public IP\n  3) DNS lookup\n  4) Ping host\n  5) Traceroute\n  6) WHOIS lookup\n  7) HTTP response headers\n  8) TLS certificate summary\n  9) TCP port connectivity check\n  0) Exit\n\nSelect: "
  read -r CHOICE
  case "$CHOICE" in
    1) device_info;; 2) network_info;; 3) dns_lookup;; 4) ping_host;; 5) trace_host;; 6) whois_lookup;; 7) http_headers;; 8) tls_info;; 9) tcp_check;; 0) echo "Goodbye."; exit 0;; *) echo "Invalid choice."; sleep 1;;
  esac
done
