#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
OVERTOOL_VERSION="6.0.0"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export OVERTOOL_ROOT="$ROOT_DIR"
case "${1:-}" in
 --version|-v) echo "OverTool $OVERTOOL_VERSION — Redline Edition"; exit 0;;
 --help|-h) echo "OverTool $OVERTOOL_VERSION | ./overt.sh [--no-anim|--version|--help]"; exit 0;;
 --no-anim) export OVERTOOL_NO_ANIM=1;;
 "") ;;
 *) echo "Unknown option: $1" >&2; exit 2;;
esac
for f in common.sh system.sh network.sh web.sh malware.sh; do
 [[ -s "$ROOT_DIR/lib/$f" ]] || { echo "[!] Missing lib/$f. Run ./install.sh"; exit 1; }
 . "$ROOT_DIR/lib/$f"
done
ot_phone_intel(){ ot_header; ot_title "PHONE INTELLIGENCE"; python "$ROOT_DIR/phone_intel.py"; ot_pause; }
ot_network_menu(){ while true; do ot_header; ot_title "NETWORK INTELLIGENCE"; echo "1) Network overview"; echo "2) DNS lookup"; echo "3) Ping / latency"; echo "4) Route mapping"; echo "5) TCP connectivity"; echo "6) WHOIS lookup"; echo "0) Back"; printf 'network » '; IFS= read -r c || return; case "$c" in 1) ot_network_intel;; 2) ot_dns;; 3) ot_ping;; 4) ot_trace;; 5) ot_tcp;; 6) ot_whois;; 0) return;; *) echo "Invalid option"; sleep 1;; esac; done; }
ot_web_menu(){ while true; do ot_header; ot_title "WEB INTELLIGENCE"; echo "1) Website inspector"; echo "2) HTTP security headers"; echo "3) TLS certificate"; echo "0) Back"; printf 'web » '; IFS= read -r c || return; case "$c" in 1) ot_web_inspector;; 2) ot_security_headers;; 3) ot_tls;; 0) return;; *) echo "Invalid option"; sleep 1;; esac; done; }
ot_security_menu(){ while true; do ot_header; ot_title "SECURITY DIAGNOSTICS"; echo "1) Authorized TCP port check"; echo "2) WHOIS lookup"; echo "3) Route trace"; echo "4) HTTP header review"; echo "5) TLS certificate review"; echo "6) JSON system report"; echo "7) Malware scan (ClamAV)"; echo "0) Back"; printf 'security » '; IFS= read -r c || return; case "$c" in 1) ot_tcp;; 2) ot_whois;; 3) ot_trace;; 4) ot_security_headers;; 5) ot_tls;; 6) ot_json_report;; 7) ot_malware_scan;; 0) return;; *) echo "Invalid option"; sleep 1;; esac; done; }
ot_update_check(){
 command -v git >/dev/null 2>&1 || return 0
 git -C "$ROOT_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1 || return 0
 local branch local_sha remote_sha
 branch="$(git -C "$ROOT_DIR" branch --show-current 2>/dev/null)"; [[ -n "$branch" ]] || return 0
 local_sha="$(git -C "$ROOT_DIR" rev-parse HEAD 2>/dev/null)" || return 0
 remote_sha="$(timeout 8 git -C "$ROOT_DIR" ls-remote origin "refs/heads/$branch" 2>/dev/null | awk 'NR==1{print $1}')"
 [[ -n "$remote_sha" ]] || { echo "GitHub update check unavailable."; return 0; }
 if [[ "$local_sha" != "$remote_sha" ]]; then
  printf '\n%b[ UPDATE AVAILABLE ]%b GitHub has a different build on %s.\n' "$OT_BRIGHT_RED" "$OT_RESET" "$branch"
  echo "Replace the old version with GitHub: ./update.sh"
  echo "Full non-interactive replacement: ./update.sh --replace"
  echo "The updater preserves reports/; --replace overwrites local edits and removes untracked project files."
 else printf '%b[ UP TO DATE ]%b OverTool matches origin/%s.\n' "$OT_DIM" "$OT_RESET" "$branch"; fi
}
ot_boot(){
 [[ "${OVERTOOL_NO_ANIM:-0}" == 1 ]] && return
 clear 2>/dev/null || true
 printf '%b\n' "$OT_BRIGHT_RED"
 cat <<'ART'
   ___                 _____           _
  / _ \__   _____ _ __|_   _|__   ___ | |
 | | | \ \ / / _ \ '__| | |/ _ \ / _ \| |
 | |_| |\ V /  __/ |    | | (_) | (_) | |_
  \___/  \_/ \___|_|    |_|\___/ \___/|_(_)
ART
 printf '%b\n' "$OT_RESET"
 ot_progress "INITIALIZING REDLINE"; ot_progress "LOADING FIVE CORE TOOLS"; ot_progress "CHECKING ENVIRONMENT"
}
ot_boot
CHECKED=0
while true; do
 ot_header
 if [[ "$CHECKED" == 0 ]]; then ot_update_check; CHECKED=1; fi
 printf '\n%b FIVE CORE TOOLS%b\n\n' "$OT_WHITE" "$OT_RESET"
 printf '  %b01%b PHONE INTELLIGENCE     Numbering metadata lookup\n' "$OT_BRIGHT_RED" "$OT_RESET"
 printf '  %b02%b DEVICE INTELLIGENCE    This device and system details\n' "$OT_BRIGHT_RED" "$OT_RESET"
 printf '  %b03%b NETWORK INTELLIGENCE   DNS, ping, routes and connectivity\n' "$OT_BRIGHT_RED" "$OT_RESET"
 printf '  %b04%b WEB INTELLIGENCE       HTTP, redirects and TLS inspection\n' "$OT_BRIGHT_RED" "$OT_RESET"
 printf '  %b05%b SECURITY DIAGNOSTICS   Authorized checks and reports\n' "$OT_BRIGHT_RED" "$OT_RESET"
 ot_line
 printf '  %b06%b CHECK GITHUB UPDATES\n  %b00%b EXIT\n\n' "$OT_BRIGHT_RED" "$OT_RESET" "$OT_BRIGHT_RED" "$OT_RESET"
 printf '%b' "${OT_BRIGHT_RED}overt@termux${OT_RESET}:${OT_WHITE}~${OT_RESET}\$ "
 IFS= read -r choice || exit 0
 case "$choice" in
  1|01) ot_phone_intel;; 2|02) ot_header; ot_title "DEVICE INTELLIGENCE"; ot_device_intel;; 3|03) ot_network_menu;; 4|04) ot_web_menu;; 5|05) ot_security_menu;; 6|06) ot_update_check; ot_pause;; 0|00) echo "OverTool session closed. Use responsibly."; exit 0;; *) echo "Invalid selection."; sleep 1;;
 esac
done
