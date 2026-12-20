#!/data/data/com.termux/files/usr/bin/bash
ot_url(){
  local value="$1"
  [[ "$value" == http://* || "$value" == https://* ]] && printf '%s' "$value" || printf 'https://%s' "$value"
}
ot_web_inspector(){
  ot_header; ot_title "WEB INSPECTOR"; ot_ask_host || { ot_pause; return; }
  local url; url="$(ot_url "$OT_HOST")"
  echo "Response headers: $url"
  curl -sSIL --max-time 15 --max-redirs 5 "$url" 2>&1 | head -n 45
  echo
  echo "Basic server / technology hints:"
  curl -sSI --max-time 12 "$url" 2>/dev/null | grep -iE '^(server|x-powered-by|content-type|content-security-policy|strict-transport-security|x-frame-options|x-content-type-options|referrer-policy):' || true
  ot_pause
}
ot_security_headers(){
  ot_header; ot_title "HTTP SECURITY HEADER REVIEW"; ot_ask_host || { ot_pause; return; }
  local url headers
  url="$(ot_url "$OT_HOST")"
  headers="$(curl -sSI --max-time 12 "$url" 2>/dev/null)"
  if [[ -z "$headers" ]]; then echo "Could not retrieve headers."; ot_pause; return; fi
  printf '%s\n' "$headers" | grep -iE '^(HTTP/|strict-transport-security:|content-security-policy:|x-frame-options:|x-content-type-options:|referrer-policy:|permissions-policy:)' || true
  echo
  for h in strict-transport-security content-security-policy x-frame-options x-content-type-options referrer-policy permissions-policy; do
    if printf '%s\n' "$headers" | grep -qi "^$h:"; then printf '[+] Present: %s\n' "$h"; else printf '[-] Not observed: %s\n' "$h"; fi
  done
  echo
  echo "Informational review only; missing headers are not proof of a vulnerability."
  ot_pause
}
ot_tls(){
  ot_header; ot_title "TLS CERTIFICATE ANALYSIS"; ot_ask_host || { ot_pause; return; }
  local host="${OT_HOST%%:*}"
  if command -v openssl >/dev/null 2>&1; then
    timeout 15 openssl s_client -connect "$host:443" -servername "$host" </dev/null 2>/dev/null | openssl x509 -noout -subject -issuer -serial -dates -fingerprint -sha256
  else echo "Install openssl."; fi
  ot_pause
}
