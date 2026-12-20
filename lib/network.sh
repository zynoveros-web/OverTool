#!/data/data/com.termux/files/usr/bin/bash
ot_network_intel(){
  ot_header; ot_title "NETWORK INTELLIGENCE"
  echo "Public IP:"
  if command -v curl >/dev/null 2>&1; then curl -fsS --max-time 8 https://api.ipify.org || echo "Unavailable"; echo; fi
  echo
  echo "Local addresses:"
  ip -brief address 2>/dev/null || ip addr 2>/dev/null || echo "ip command unavailable"
  echo
  echo "Default route:"
  ip route 2>/dev/null | head -n 5 || echo "Route details unavailable"
  echo
  echo "Neighbor cache:"
  ip neigh 2>/dev/null | head -n 20 || true
  ot_pause
}
ot_dns(){
  ot_header; ot_title "DNS INTELLIGENCE"
  ot_ask_host || { ot_pause; return; }
  local type
  printf 'Record type [A/AAAA/MX/NS/TXT/CNAME/SOA/CAA] (default A): '; IFS= read -r type || true; type="${type:-A}"; type="$(printf '%s' "$type" | tr '[:lower:]' '[:upper:]')"
  case "$type" in A|AAAA|MX|NS|TXT|CNAME|SOA|CAA) ;; *) echo "Unsupported record type."; ot_pause; return;; esac
  if command -v dig >/dev/null 2>&1; then dig +time=3 +tries=1 "$OT_HOST" "$type" +noall +answer
  elif command -v nslookup >/dev/null 2>&1; then nslookup -type="$type" "$OT_HOST"
  else echo "Install dnsutils."; fi
  ot_pause
}
ot_ping(){
  ot_header; ot_title "LATENCY / ICMP CHECK"; ot_ask_host || { ot_pause; return; }
  printf 'Packet count (1-20) [4]: '; IFS= read -r count || true; count="${count:-4}"
  [[ "$count" =~ ^[0-9]+$ ]] && ((count>=1 && count<=20)) || { echo "Enter a number from 1 to 20."; ot_pause; return; }
  ping -c "$count" -W 3 "$OT_HOST" 2>&1
  ot_pause
}
ot_trace(){
  ot_header; ot_title "ROUTE MAPPING"; ot_ask_host || { ot_pause; return; }
  if command -v traceroute >/dev/null 2>&1; then traceroute -m 15 -w 2 "$OT_HOST"
  elif command -v tracepath >/dev/null 2>&1; then tracepath "$OT_HOST"
  else echo "Install traceroute."; fi
  ot_pause
}
ot_tcp(){
  ot_header; ot_title "TCP CONNECTIVITY CHECK"; ot_ask_host || { ot_pause; return; }
  printf 'TCP port (1-65535): '; IFS= read -r port || true
  [[ "$port" =~ ^[0-9]+$ ]] && ((port>=1 && port<=65535)) || { echo "Invalid port."; ot_pause; return; }
  if command -v nc >/dev/null 2>&1; then nc -vz -w 4 "$OT_HOST" "$port" 2>&1
  else echo "Install netcat-openbsd."; fi
  ot_pause
}
ot_whois(){
  ot_header; ot_title "WHOIS REGISTRATION LOOKUP"; ot_ask_host || { ot_pause; return; }
  if command -v whois >/dev/null 2>&1; then whois "$OT_HOST" | head -n 100; else echo "Install whois."; fi
  ot_pause
}
