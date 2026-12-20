#!/data/data/com.termux/files/usr/bin/bash
# Shared OverTool helpers.
ot_info(){ printf '[*] %s\n' "$*"; }
ot_ok(){ printf '[+] %s\n' "$*"; }
ot_warn(){ printf '[!] %s\n' "$*"; }
ot_error(){ printf '[-] %s\n' "$*"; }
