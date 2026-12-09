#!/usr/bin/env bash
# bootstrap-wsl.sh — Install baseline tools for this course on Ubuntu/WSL.
# Usage: bash scripts/bootstrap-wsl.sh
set -euo pipefail

readonly PACKAGES=(
  git
  curl
  wget
  vim
  tree
  jq
  shellcheck
  python3
  python3-pip
  python3-venv
  net-tools
  dnsutils
  htop
  unzip
)

if [[ $EUID -eq 0 ]]; then
  echo "Run this script as your normal user; it will use sudo when needed." >&2
  exit 1
fi

if ! command -v apt-get >/dev/null 2>&1; then
  echo "This script supports Debian/Ubuntu (apt) only." >&2
  exit 1
fi

echo "Updating package index..."
sudo apt-get update -y

echo "Installing baseline packages..."
sudo apt-get install -y "${PACKAGES[@]}"

echo "Cleaning up..."
sudo apt-get autoremove -y
sudo apt-get clean

echo "Done. Run 'bash scripts/check-env.sh' to verify."
