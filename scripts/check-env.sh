#!/usr/bin/env bash
# check-env.sh — Verify your Linux learning environment.
# Usage: bash scripts/check-env.sh
set -euo pipefail

readonly GREEN='\033[0;32m'
readonly RED='\033[0;31m'
readonly YELLOW='\033[0;33m'
readonly RESET='\033[0m'

pass=0
warn=0
fail=0

ok()   { printf "%b[PASS]%b %s\n" "$GREEN" "$RESET" "$1"; pass=$((pass + 1)); }
warn() { printf "%b[WARN]%b %s\n" "$YELLOW" "$RESET" "$1"; warn=$((warn + 1)); }
bad()  { printf "%b[FAIL]%b %s\n" "$RED" "$RESET" "$1"; fail=$((fail + 1)); }

check_cmd() {
  local cmd="$1"
  if command -v "$cmd" >/dev/null 2>&1; then
    ok "$cmd found ($(command -v "$cmd"))"
  else
    warn "$cmd not installed (see scripts/bootstrap-wsl.sh)"
  fi
}

echo "== Operating system =="
if [[ -r /etc/os-release ]]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  ok "Distribution: ${PRETTY_NAME:-unknown}"
else
  bad "/etc/os-release not readable; unsupported system?"
fi

if grep -qiE "microsoft|wsl" /proc/version 2>/dev/null; then
  ok "Running under WSL"
  if [[ "$(cat /proc/version)" == *WSL2* ]] || [[ -d /run/WSL ]]; then
    ok "WSL2 detected"
  else
    warn "Could not confirm WSL2; run 'wsl --set-version Ubuntu 2' from PowerShell"
  fi
else
  warn "Not running under WSL (native Linux or other environment)"
fi

if pidof systemd >/dev/null 2>&1; then
  ok "systemd is running"
else
  warn "systemd not running; enable it in /etc/wsl.conf (see docs/WSL-SETUP.md)"
fi

echo
echo "== Shell =="
ok "Shell: ${SHELL:-unknown} (bash ${BASH_VERSION})"

echo
echo "== Tools =="
for tool in git curl wget vim nano tree jq shellcheck python3; do
  check_cmd "$tool"
done

echo
echo "== Summary =="
printf "Passed: %d   Warnings: %d   Failed: %d\n" "$pass" "$warn" "$fail"

if (( fail > 0 )); then
  exit 1
fi
