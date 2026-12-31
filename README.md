# Linux Maintenance Notes

Short guides and maintenance scripts for keeping Linux systems updated.

## What's inside

- **[Arch Linux maintenance guide](./arch-maintance/update-guide.md)** — Package updates, cache cleanup, package listing, and troubleshooting.
- **[Ubuntu / Linux Mint maintenance guide](./ubuntu-maintance/update-guide-ubuntu.md)** — Package cleanup, updates, and Flatpak maintenance.
- **[Arch Linux maintenance script](./arch-maintance/maintenance.sh)** — Updates system packages, AUR packages, and Flatpaks.
- **[Ubuntu / Linux Mint maintenance script](./ubuntu-maintance/maintenance.sh)** — Updates and cleans system packages and Flatpaks.
- **[lazyupdate setup guide](./lazyupdate-guide.md)** — Installs a command for running the appropriate maintenance script from any directory.

## How to use

1. Open the guide for your distribution.
2. Review each command before running it.
3. Run the commands in a terminal (some require `sudo`).

### Run a maintenance script

```bash
chmod +x <path-to-maintenance.sh>
./<path-to-maintenance.sh>
```

Replace `<path-to-maintenance.sh>` with either:

- `arch-maintance/maintenance.sh`
- `ubuntu-maintance/maintenance.sh`

Both scripts ask for confirmation, request the `sudo` password once, and stop
when an update command fails.

### Install the `lazyupdate` command

To install a command that detects whether the system is Arch Linux or Linux
Mint and runs the appropriate maintenance script:

```bash
./setup-lazyupdate.sh
```

The command is copied to `~/.local/bin/lazyupdate` and can then be run from any
directory:

```bash
lazyupdate
```

See the [lazyupdate setup guide](./lazyupdate-guide.md) for details.

## Notes

- Commands that use `sudo` make system changes—review them first.
- Flatpak commands are skipped when Flatpak is not installed.

## Contributing

Suggestions and improvements are welcome. If you spot an error or want to add a guide for another distro, feel free to open an issue or pull request.
