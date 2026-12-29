#!/usr/bin/env bash
set -e

read -r -p "Update and clean system? [Y/n] " answer
[[ "$answer" =~ ^[Nn]$ ]] && exit 0

echo
echo "Requesting administrator access..."
sudo -v

echo
echo "Refreshing package information..."
sudo apt update

echo
echo "Updating system packages..."
sudo apt full-upgrade -y

echo
echo "Removing unused packages..."
sudo apt autoremove --purge -y

echo
echo "Cleaning package cache..."
sudo apt clean

echo
echo "Checking for Flatpak updates..."
if command -v flatpak >/dev/null 2>&1; then
  flatpak update -y
  flatpak uninstall --unused -y
  echo "Flatpak applications updated."
else
  echo "Flatpak is not installed; skipping Flatpak updates."
fi

echo
echo "System maintenance is complete."
