#!/data/data/com.termux/files/usr/bin/bash
set -u
OVERTOOL_VERSION="4.2.0"
case "${1:-}" in
  --version|-v) printf 'OverTool %s — Redline Edition\n' "$OVERTOOL_VERSION"; exit 0 ;;
  --help|-h)
    cat <<'HELP'
OverTool 4.2.0 — Redline Edition

Usage:
  ./overt.sh              Launch the interactive console
  ./overt.sh --no-anim    Launch without startup animation
  ./overt.sh --version    Print version information
  ./overt.sh --help       Show this help

Environment:
  OVERTOOL_NO_ANIM=1      Disable the animated startup

All diagnostics are built in. No plugin system is used.
HELP
    exit 0 ;;
  --no-anim) export OVERTOOL_NO_ANIM=1 ;;
  "") ;;
  *) printf 'Unknown option: %s\nUse ./overt.sh --help for usage.\n' "$1" >&2; exit 2 ;;
esac
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$ROOT_DIR/lib/common.sh"
. "$ROOT_DIR/lib/system.sh"
. "$ROOT_DIR/lib/network.sh"
. "$ROOT_DIR/lib/web.sh"
boot(){
  [[ "${OVERTOOL_NO_ANIM:-0}" == 1 ]] && return
  clear 2>/dev/null || true
  printf '%b\n' "${OT_BRIGHT_RED}"
  cat <<'ART'
   ___                 _____           _
  / _ \__   _____ _ __|_   _|__   ___ | |
 | | | \ \ / / _ \ '__| | |/ _ \ / _ \| |
 | |_| |\ V /  __/ |    | | (_) | (_) | |
  \___/  \_/ \___|_|    |_|\___/ \___/|_|
ART
  printf '%b\n\n' "${OT_RESET}${OT_DIM}  REDLINE EDITION // TERMUX SECURITY CONSOLE${OT_RESET}"
  ot_progress "BOOTING CORE"; ot_progress "LOADING DIAGNOSTIC MODULES"; ot_progress "CHECKING TERMUX ENVIRONMENT"
  sleep 0.15
}
ot_check_updates(){
  command -v git >/dev/null 2>&1 || return 0
  git -C "$ROOT_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1 || return 0
  local local_commit remote_commit
  local_commit="$(git -C "$ROOT_DIR" rev-parse HEAD 2>/dev/null)" || return 0
  remote_commit="$(git -C "$ROOT_DIR" ls-remote origin HEAD 2>/dev/null | cut -f1 | head -n1)"
  [[ -n "$remote_commit" ]] || return 0
  if [[ "$local_commit" != "$remote_commit" ]]; then
    printf '\n%b  UPDATE AVAILABLE %b  A newer OverTool build is on GitHub.\n' "$OT_BRIGHT_RED" "$OT_RESET"
    printf '  Update with: cd ~/OverTool && git pull --ff-only && ./install.sh\n\n'
  else
    printf '%b  OverTool is up to date. %b\n' "$OT_DIM" "$OT_RESET"
  fi
}
ot_reports(){
  ot_header; ot_title "REPORT CENTER"
  mkdir -p "$OT_REPORT_DIR"
  local count
  count="$(find "$OT_REPORT_DIR" -maxdepth 1 -type f -name '*.txt' 2>/dev/null | wc -l | tr -d ' ')"
  echo "Saved reports: $count"
  if ((count>0)); then ls -lt "$OT_REPORT_DIR"/*.txt 2>/dev/null | head -n 15; else echo "No reports saved yet."; fi
  echo
  echo "Generate a system snapshot report? [y/N]"
  IFS= read -r answer || true
  if [[ "$answer" == y || "$answer" == Y ]]; then
    local body
    body="$(printf 'DEVICE\nModel: %s\nAndroid: %s\nKernel: %s\nArchitecture: %s\n\nMEMORY\n' "$(getprop ro.product.model 2>/dev/null)" "$(getprop ro.build.version.release 2>/dev/null)" "$(uname -r)" "$(uname -m)"; free -h 2>/dev/null; printf '\nSTORAGE\n'; df -h "$HOME" 2>/dev/null; printf '\nNETWORK\n'; ip -brief address 2>/dev/null; printf '\nROUTES\n'; ip route 2>/dev/null)"
    ot_save_text "system_snapshot" "$body"
  fi
  ot_pause
}
ot_settings(){
  ot_header; ot_title "CONSOLE SETTINGS"
  echo "Theme: RED TEAM (fixed in this edition)"
  echo "Animations: ${OVERTOOL_NO_ANIM:-0}"
  echo
  echo "1) Toggle startup animation for this session"
  echo "2) Open reports directory"
  echo "0) Back"
  printf 'setting » '; IFS= read -r choice || true
  case "$choice" in
    1) if [[ "${OVERTOOL_NO_ANIM:-0}" == 1 ]]; then export OVERTOOL_NO_ANIM=0; else export OVERTOOL_NO_ANIM=1; fi; echo "Animation setting for this session: $OVERTOOL_NO_ANIM"; sleep 1;;
    2) mkdir -p "$OT_REPORT_DIR"; echo "Reports: $OT_REPORT_DIR"; command -v termux-open >/dev/null 2>&1 && termux-open "$OT_REPORT_DIR" || true; ot_pause;;
    0) :;;
    *) echo "Unknown setting."; sleep 1;;
  esac
}
boot
ot_check_updates
while true; do
  ot_header
  printf '%b\n' "${OT_WHITE}  ULTIMATE OPERATIONS MENU${OT_RESET} ${OT_DIM}// select a module${OT_RESET}"
  printf '\n'
  ot_menu_item 01 "Live system dashboard"; ot_menu_item 02 "Network intelligence"; printf '\n'
  ot_menu_item 03 "DNS intelligence"; ot_menu_item 04 "Latency / ping"; printf '\n'
  ot_menu_item 05 "Route mapping"; ot_menu_item 06 "TCP connectivity"; printf '\n'
  ot_menu_item 07 "WHOIS lookup"; ot_menu_item 08 "Web inspector"; printf '\n'
  ot_menu_item 09 "HTTP security headers"; ot_menu_item 10 "TLS certificate analysis"; printf '\n'
  ot_menu_item 11 "Device intelligence"; ot_menu_item 12 "Wi-Fi analyzer"; printf '\n'
  ot_menu_item 13 "Report center"; ot_menu_item 14 "Settings"; printf '\n'
  ot_menu_item 15 "JSON report export"; printf '\n'
  ot_line
  printf '\n  %b\n\n' "${OT_DIM}[00] Exit OverTool${OT_RESET}"
  printf '%b' "${OT_BRIGHT_RED}overt@termux${OT_RESET}:${OT_WHITE}~${OT_RESET}\$ "
  IFS= read -r choice || exit 0
  case "$choice" in
    1|01) ot_dashboard;; 2|02) ot_network_intel;; 3|03) ot_dns;; 4|04) ot_ping;; 5|05) ot_trace;; 6|06) ot_tcp;; 7|07) ot_whois;; 8|08) ot_web_inspector;; 9|09) ot_security_headers;; 10) ot_tls;; 11) ot_device_intel;; 12) ot_wifi;; 13) ot_reports;; 14) ot_settings;; 15) ot_json_report;; 0|00) printf '%b\n' "${OT_BRIGHT_RED}Session terminated. Use responsibly.${OT_RESET}"; exit 0;; *) printf '%b\n' "${OT_BRIGHT_RED}[!] Unknown module.${OT_RESET}"; sleep 1;;
  esac
done
