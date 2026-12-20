#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"
RED='\033[1;91m'; WHITE='\033[1;97m'; RESET='\033[0m'
say(){ printf '%b\n' "$*"; }
fail(){ say "${RED}[!] $* ${RESET}"; exit 1; }
MODE="${1:-}"
case "$MODE" in ""|--replace) ;; *) fail "Usage: ./update.sh [--replace]";; esac
command -v git >/dev/null 2>&1 || fail "Git is required. Install it with: pkg install git"
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || fail "Run this from your cloned OverTool folder."
UPSTREAM="$(git rev-parse --abbrev-ref --symbolic-full-name '@{u}' 2>/dev/null || true)"
if [[ -z "$UPSTREAM" ]]; then
  BRANCH="$(git branch --show-current)"
  [[ -n "$BRANCH" ]] || fail "Could not detect the current branch."
  git remote get-url origin >/dev/null 2>&1 || fail "GitHub origin remote is missing."
  UPSTREAM="origin/$BRANCH"
fi
say "${WHITE}OVERTOOL // FULL VERSION REPLACER${RESET}"
say "Fetching the latest GitHub version from $UPSTREAM ..."
git fetch --prune origin || fail "GitHub fetch failed. Check your connection."
git rev-parse --verify "$UPSTREAM" >/dev/null 2>&1 || fail "Remote branch $UPSTREAM was not found."
LOCAL="$(git rev-parse HEAD)"
REMOTE="$(git rev-parse "$UPSTREAM")"
if [[ "$LOCAL" == "$REMOTE" && "$MODE" != "--replace" ]]; then
  say "OverTool is already up to date."
  exit 0
fi
say "${RED}[ UPDATE FOUND ]${RESET} Replacing the installed project with the GitHub version."
if [[ "$MODE" != "--replace" ]]; then
  if ! git diff --quiet || ! git diff --cached --quiet; then
    say "WARNING: local tracked edits will be overwritten."
  fi
  say "Untracked files that will be removed (reports/ is preserved):"
  git clean -nd -e reports/ || true
  printf 'Type REPLACE to continue; anything else cancels: '
  IFS= read -r answer
  [[ "$answer" == "REPLACE" ]] || { say "Update cancelled. No files were replaced."; exit 0; }
else
  say "Explicit --replace mode: local tracked edits and untracked files will be removed (reports/ is preserved)."
fi
git reset --hard "$UPSTREAM" || fail "Could not replace tracked project files."
git clean -fd -e reports/ || fail "Could not remove obsolete untracked project files."
chmod +x install.sh overt.sh update.sh
say "GitHub version installed. Running the installer ..."
./install.sh
say "${WHITE}Update complete. Launch with: ./overt.sh${RESET}"
