#!/data/data/com.termux/files/usr/bin/bash
ot_dashboard(){
  ot_header; ot_title "LIVE SYSTEM DASHBOARD"
  printf '%b\n' "${OT_BRIGHT_RED}SYSTEM${OT_RESET}"
  printf '  Device       : %s\n' "$(getprop ro.product.model 2>/dev/null || echo unknown)"
  printf '  Manufacturer : %s\n' "$(getprop ro.product.manufacturer 2>/dev/null || echo unknown)"
  printf '  Android      : %s (API %s)\n' "$(getprop ro.build.version.release 2>/dev/null || echo unknown)" "$(getprop ro.build.version.sdk 2>/dev/null || echo unknown)"
  printf '  Kernel       : %s\n' "$(uname -r)"
  printf '  Architecture : %s\n' "$(uname -m)"
  printf '  Uptime       : %s\n' "$(uptime -p 2>/dev/null || uptime 2>/dev/null || echo unavailable)"
  printf '\n%b\n' "${OT_BRIGHT_RED}RESOURCE SNAPSHOT${OT_RESET}"
  if command -v free >/dev/null 2>&1; then free -h; else awk '/MemTotal|MemAvailable/ {print}' /proc/meminfo 2>/dev/null; fi
  df -h "$HOME" 2>/dev/null | head -n 2
  printf '\n%b\n' "${OT_BRIGHT_RED}BATTERY${OT_RESET}"
  if command -v termux-battery-status >/dev/null 2>&1; then termux-battery-status 2>/dev/null || echo "Battery API unavailable"; else dumpsys battery 2>/dev/null | grep -E 'level:|status:|temperature:' | head -n 3 || echo "Battery details unavailable"; fi
  ot_pause
}
ot_device_intel(){
  while true; do
    ot_header; ot_title "DEVICE INTELLIGENCE"
    echo "1) This device details"
    echo "2) Discover nearby Bluetooth devices"
    echo "0) Back"
    printf '\\ndevice » '; IFS= read -r choice || return
    case "$choice" in
      1) ot_device_details;;
      2) ot_bluetooth_scan;;
      0) return;;
      *) echo "Invalid option"; sleep 1;;
    esac
  done
}
ot_device_details(){
  ot_header; ot_title "DEVICE DETAILS"
  printf 'Brand: %s\nModel: %s\nProduct: %s\nDevice: %s\nBoard: %s\n' "$(getprop ro.product.brand)" "$(getprop ro.product.model)" "$(getprop ro.product.name)" "$(getprop ro.product.device)" "$(getprop ro.product.board)"
  printf '\nAndroid: %s\nBuild: %s\nSecurity patch: %s\nBootloader: %s\n' "$(getprop ro.build.version.release)" "$(getprop ro.build.display.id)" "$(getprop ro.build.version.security_patch)" "$(getprop ro.bootloader)"
  printf '\nKernel: %s\nArchitecture: %s\nShell: %s\nTermux prefix: %s\n' "$(uname -r)" "$(uname -m)" "$SHELL" "${PREFIX:-unknown}"
  printf '\nStorage:\n'; df -h 2>/dev/null | head -n 8
  printf '\nProcesses (top CPU snapshot):\n'; ps -A -o PID,USER,CPU,NAME 2>/dev/null | head -n 12 || ps | head -n 12
  ot_pause
}
ot_wifi(){
  ot_header; ot_title "WI-FI ANALYZER"
  if command -v termux-wifi-connectioninfo >/dev/null 2>&1; then
    echo "Current Wi-Fi connection:"
    termux-wifi-connectioninfo 2>&1
    echo
    echo "Nearby scan (requires Termux:API app + Android location permission):"
    if command -v termux-wifi-scaninfo >/dev/null 2>&1; then termux-wifi-scaninfo 2>&1; else echo "Wi-Fi scan command unavailable."; fi
  else
    echo "Termux:API is not installed or not connected."
    echo "Install the Termux:API app from the same trusted source as Termux, then run:"
    echo "  pkg install termux-api"
    echo "Grant the required Android permissions before scanning."
    echo
    echo "Fallback interface details:"
    ip -brief link 2>/dev/null || true
  fi
  ot_pause
}

ot_json_report(){
  ot_header; ot_title "STRUCTURED JSON EXPORT"
  ot_need jq || { ot_pause; return; }
  local stamp path
  stamp="$(date '+%Y%m%d_%H%M%S')"
  path="$OT_REPORT_DIR/${stamp}_system_snapshot.json"
  jq -n \
    --arg generated "$(date -Iseconds 2>/dev/null || date)" \
    --arg device "$(getprop ro.product.model 2>/dev/null || echo unknown)" \
    --arg manufacturer "$(getprop ro.product.manufacturer 2>/dev/null || echo unknown)" \
    --arg android "$(getprop ro.build.version.release 2>/dev/null || echo unknown)" \
    --arg sdk "$(getprop ro.build.version.sdk 2>/dev/null || echo unknown)" \
    --arg kernel "$(uname -r)" \
    --arg architecture "$(uname -m)" \
    --arg hostname "$(hostname 2>/dev/null || echo unknown)" \
    --arg network "$(ip -brief address 2>/dev/null || echo unavailable)" \
    --arg routes "$(ip route 2>/dev/null || echo unavailable)" \
    '{schema_version:"1.0",generated_at:$generated,device:{model:$device,manufacturer:$manufacturer,android:$android,api_level:$sdk,kernel:$kernel,architecture:$architecture,hostname:$hostname},network:{interfaces:$network,routes:$routes}}' > "$path"
  if [[ -s "$path" ]] && jq empty "$path" >/dev/null 2>&1; then
    echo "JSON report created: $path"
    jq . "$path"
  else
    rm -f "$path"
    echo "Could not create a valid JSON report."
  fi
  ot_pause
}

ot_bluetooth_scan(){
  ot_header; ot_title "BLUETOOTH DISCOVERY"
  echo "Scans for nearby discoverable Bluetooth devices using Android's Termux:API."
  echo "This does not pair, connect to, authenticate to, or guess passwords for devices."
  echo
  if ! command -v termux-bluetooth-scan >/dev/null 2>&1; then
    echo "Bluetooth scan command is not installed."
    echo "Run: pkg install termux-api"
    echo "Also install the Termux:API Android app from the same trusted source as Termux."
    ot_pause; return
  fi
  echo "Make sure Bluetooth is enabled and Android permissions are granted."
  echo "Only devices currently discoverable by Android may appear."
  echo
  termux-bluetooth-scan 2>&1 || echo "Scan unavailable. Check Bluetooth state and Android Nearby devices permissions."
  echo
  echo "Note: names and addresses may be missing; a scan cannot reveal a device's passwords."
  ot_pause
}
