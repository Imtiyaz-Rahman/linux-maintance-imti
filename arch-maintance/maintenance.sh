#!/usr/bin/env bash
set -euo pipefail

read -r -p "Update the system, AUR packages, and Flatpaks? [Y/n] " answer
[[ "$answer" =~ ^[Nn]$ ]] && exit 0

echo
echo "Requesting administrator access..."
sudo -v

echo
echo "Updating system packages..."
if command -v yay >/dev/null 2>&1; then
  yay -Syu --noconfirm
elif command -v paru >/dev/null 2>&1; then
  paru -Syu --noconfirm
else
  sudo pacman -Syu --noconfirm
fi
echo "System packages updated."

echo
echo "Checking for Flatpak updates..."
if command -v flatpak >/dev/null 2>&1; then
  flatpak update -y
  echo "Flatpak applications updated."
else
  echo "Flatpak is not installed; skipping Flatpak updates."
fi

echo
echo "All available updates are complete."
