# Arch Linux Maintenance Guide

## Update system packages

```bash
sudo pacman -Syu
```

Synchronizes the package databases and updates installed packages.

## Update AUR packages

If you use an AUR helper, use one of these commands:

```bash
yay -Syu
paru -Syu
```

These update system packages and AUR packages. The maintenance script uses
`yay` first, then `paru`, and falls back to `pacman` when neither is installed.

## Clear unused package cache

```bash
sudo pacman -Sc
```

Removes cached package files that are no longer installed.

If you use an AUR helper, also clean its cache when needed:

```bash
yay -Sc
paru -Sc
```

## List explicitly installed packages

```bash
pacman -Qe
```

Lists packages explicitly installed by the user.

## Check failed system services

```bash
systemctl --failed
```

Lists failed system services.

To check failed services for the current user:

```bash
systemctl --failed --user
```

## Update Flatpak applications

```bash
flatpak update -y
```

Updates all installed Flatpak applications. The maintenance script skips this
step when Flatpak is not installed.

## Maintenance script

```bash
chmod +x arch-maintance/maintenance.sh
./arch-maintance/maintenance.sh
```

The script asks for confirmation, requests the `sudo` password once, updates
system and AUR packages, and updates Flatpaks when available.
