# lazyupdate Setup Guide

`lazyupdate` installs the maintenance script for the supported distribution as
an executable command. Once installed, it can be run from any directory.

The first version supports:

- Arch Linux
- Linux Mint

## Install lazyupdate

From the root of this repository, run:

```bash
./setup-lazyupdate.sh
```

The installer:

1. Detects the operating system using `/etc/os-release`.
2. Selects the Arch Linux or Linux Mint maintenance script.
3. Copies it to `~/.local/bin/lazyupdate`.
4. Makes the copied script executable.
5. Adds `~/.local/bin` to the appropriate shell configuration when needed.

The installer uses Zsh configuration when Zsh is the active and available
shell. Otherwise, it uses Bash configuration.

The executable is stored at:

```text
~/.local/bin/lazyupdate
```

After installation, open a new terminal and run:

```bash
lazyupdate
```

The command then asks for confirmation before starting maintenance.

## Run future updates

After installation, run:

```bash
lazyupdate
```

The command can be run from any location. It displays a confirmation prompt
before updating the system and requests administrator access with `sudo` when
needed.

## Updating the installed command

The installer copies the maintenance script rather than linking to the
repository. If a newer version of a maintenance script is added to this
repository, run the installer again to replace the installed command.

The installer asks for confirmation before replacing an existing
`~/.local/bin/lazyupdate`.

## Unsupported distributions

The installer currently supports only Arch Linux and Linux Mint. It reports
unsupported distributions and exits without installing or running an update.

## Safety notes

Review the maintenance scripts before running them. They update system
packages and may remove unused packages or update Flatpak applications.
Commands requiring administrator access use `sudo`.
