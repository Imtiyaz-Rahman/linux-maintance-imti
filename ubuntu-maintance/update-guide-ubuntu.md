# Ubuntu / Linux Mint Maintenance Guide

## Update package information

```bash
sudo apt update
```

Updates the list of available packages.

## Upgrade system packages

```bash
sudo apt full-upgrade -y
```

Installs available package updates and handles dependency changes.

## Remove unused packages

```bash
sudo apt autoremove --purge -y
```

Removes unused packages and their configuration files.

## Clean the package cache

```bash
sudo apt clean
```

Removes downloaded package files from the local cache.

## Update Flatpak applications

```bash
flatpak update -y
```

Updates all installed Flatpak applications. The maintenance script skips this
step when Flatpak is not installed.

## Remove unused Flatpak runtimes

```bash
flatpak uninstall --unused -y
```

Removes Flatpak runtimes that are no longer needed.

## Maintenance script

```bash
chmod +x ubuntu-maintance/maintenance.sh
./ubuntu-maintance/maintenance.sh
```

The script asks for confirmation, requests the `sudo` password once, updates
packages, removes unused packages, cleans the package cache, and updates
Flatpaks when available.

