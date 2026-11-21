# Managing Arch Linux (Guide)
Hello, guide on maintaining your arch linux system. 

Objective/format:
* Tell you the command
* Explain the command
* Provide a script

I use `pacman` so all commands will be related to it

## Update System/packages
```
sudo pacman -Syu
```

Require root privledges
update all packages on the system. Use this command often or it could take time to update. The command synchronizes the repository databases _and_ updates the system's packages.

PS: if you have [yay](https://linuxvox.com/blog/yay-linux/) then this command will also update your packages

## Clear Cache packages (not in use)
```
sudo pacman -Sc
```

This will help in support for clearing out your cache drives helping to clean up pacakges and repositories that are no longer in use by the system helping to keep your system maintained for active use

PS: if you have [yay](https://linuxvox.com/blog/yay-linux/) then run `yay -Sc` because it will also cleanyay packages that pacman won't know about

## List all installed packages
```
pacman -Qe
```

This lists all your avaliable packages that exist


## Troublshooting
```
systemctl --failed
```

This command it used to check if any [Systemd](https://wiki.archlinux.org/title/Systemd) services have failed ie. have any core systems failed.

I recommend adding the `--user` flag to check for your package failures
the command is:
```
systemctl --failed --user
```
