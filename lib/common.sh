#!/data/data/com.termux/files/usr/bin/bash
# OverTool 4.0 shared helpers
OT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OT_REPORT_DIR="$OT_DIR/reports"
mkdir -p "$OT_REPORT_DIR" 2>/dev/null || true
OT_RESET='\033[0m'
OT_RED='\033[1;31m'
OT_BRIGHT_RED='\033[1;91m'
OT_DIM_RED='\033[0;31m'
OT_WHITE='\033[1;97m'
OT_DIM='\033[2m'
ot_line(){ printf '%b\n' "${OT_DIM_RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${OT_RESET}"; }
ot_title(){ printf '\n%b\n' "${OT_BRIGHT_RED}  ▰  $1${OT_RESET}"; ot_line; }
ot_pause(){ printf '\n%b' "${OT_DIM}Press Enter to return...${OT_RESET}"; IFS= read -r _ || true; }
ot_need(){ command -v "$1" >/dev/null 2>&1 || { printf '%b\n' "${OT_BRIGHT_RED}[!] Missing dependency: $1 (run ./install.sh)"; return 1; }; }
ot_valid_host(){
  local host="$1" label
  [[ -n "$host" && "${#host}" -le 253 ]] || return 1
  [[ "$host" != -* && "$host" != *- && "$host" != *..* ]] || return 1
  if [[ "$host" =~ ^[0-9.]+$ ]]; then
    local IFS=.
    local -a octets
    read -r -a octets <<< "$host"
    [[ "${#octets[@]}" -eq 4 ]] || return 1
    for label in "${octets[@]}"; do [[ "$label" =~ ^[0-9]{1,3}$ ]] && ((10#$label <= 255)) || return 1; done
    return 0
  fi
  if [[ "$host" == *:* ]]; then [[ "$host" =~ ^[0-9a-fA-F:]+$ ]]; return; fi
  [[ "$host" =~ ^[A-Za-z0-9.-]+$ ]] || return 1
  local IFS=.
  local -a labels
  read -r -a labels <<< "$host"
  for label in "${labels[@]}"; do [[ -n "$label" && "${#label}" -le 63 && "$label" =~ ^[A-Za-z0-9]([A-Za-z0-9-]*[A-Za-z0-9])?$ ]] || return 1; done
}
ot_ask_host(){
  printf '%b' "${OT_BRIGHT_RED}hostname or IP (no https:// or path) ${OT_RESET}» "
  IFS= read -r OT_HOST || return 1
  OT_HOST="$(printf '%s' "$OT_HOST" | tr '[:upper:]' '[:lower:]' | tr -d '[:space:]')"
  if ! ot_valid_host "$OT_HOST"; then printf '%b\n' "${OT_BRIGHT_RED}[!] Invalid hostname or IP address.${OT_RESET}"; return 1; fi
}
ot_safe_name(){ printf '%s' "$1" | tr -cs 'a-zA-Z0-9._-' '_' | cut -c1-48; }
ot_report_path(){
  local label stamp safe
  label="$1"; stamp="$(date '+%Y%m%d_%H%M%S')"; safe="$(ot_safe_name "$label")"
  printf '%s/%s_%s.txt' "$OT_REPORT_DIR" "$stamp" "$safe"
}
ot_save_text(){
  local label="$1" body="$2" path
  path="$(ot_report_path "$label")"
  { printf 'OVERTOOL 4.0 REPORT\nModule: %s\nGenerated: %s\nDevice: %s\n\n' "$label" "$(date)" "$(getprop ro.product.model 2>/dev/null || echo Android)"; printf '%s\n' "$body"; } > "$path"
  printf '\n%b Saved report: %s%b\n' "$OT_BRIGHT_RED" "$path" "$OT_RESET"
}
ot_header(){
  clear 2>/dev/null || true
  printf '%b\n' "${OT_BRIGHT_RED}╔══════════════════════════════════════════════════════════════════╗"
  printf '%b\n' "${OT_WHITE}║  OVERTOOL 4.0  ${OT_BRIGHT_RED}// REDLINE FIELD CONSOLE                  ║"
  printf '%b\n' "${OT_BRIGHT_RED}║  ● SYSTEM READY  |  AUTHORIZED DIAGNOSTICS ONLY                  ║"
  printf '%b\n' "╚══════════════════════════════════════════════════════════════════╝${OT_RESET}"
  printf '%b\n' "${OT_DIM}  DEVICE: $(getprop ro.product.model 2>/dev/null || echo Android)  |  ARCH: $(uname -m)  |  $(date '+%H:%M:%S')${OT_RESET}"
  ot_line
}
ot_progress(){
  local label="$1" i
  if [[ "${OVERTOOL_NO_ANIM:-0}" == 1 ]]; then printf '%b\n' "${OT_BRIGHT_RED}[READY]${OT_RESET} $label"; return; fi
  printf '%b ' "${OT_BRIGHT_RED}$label${OT_RESET}"
  for ((i=0;i<16;i++)); do printf '%b' "${OT_BRIGHT_RED}▰${OT_RESET}"; sleep 0.025; done
  printf ' %b\n' "${OT_BRIGHT_RED}OK${OT_RESET}"
}
ot_menu_item(){ printf '  %b %-25s' "${OT_BRIGHT_RED}[$1]${OT_RESET}" "$2"; }
