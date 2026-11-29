# dotfiles

My Arch Linux + GNOME setup: WhiteSur theme, custom top bar, Space Bar workspaces,
Ghostty, Starship, Vicinae launcher.

## Fresh install

1. Boot the Arch ISO and install the base system:
   ```bash
   archinstall --config user_configuration.json   # from archinstall/
   ```
   It asks for disk encryption, a root password and your user, which the config leaves out.
2. Reboot, log in to GNOME, and run:
   ```bash
   git clone https://github.com/LuiizOt/dotfiles ~/dotfiles
   ~/dotfiles/bootstrap.sh
   ```
3. Log out and back in.

`bootstrap.sh` installs the extra packages, `yay` and the AUR packages, the WhiteSur
GTK theme and icons, and the GNOME extensions. It then runs `install.sh`.

## Layout

| Path | What |
| --- | --- |
| `archinstall/user_configuration.json` | archinstall config for the base system |
| `packages/pacman.txt`, `packages/aur.txt` | Extra packages that `bootstrap.sh` installs |
| `bash/` | `.bashrc`, `.bash_profile`, `.bash_logout` |
| `starship/starship.toml` | [Starship](https://starship.rs) prompt |
| `config/ghostty/config` | Ghostty terminal |
| `config/vicinae/settings.json` | Vicinae launcher (Super+Space) |
| `config/mimeapps.list` | Default apps (Brave as browser) |
| `config/vscode/` | VS Code `settings.json` and extension list |
| `themes/luiizot/` | Custom GNOME Shell theme (top bar) |
| `gnome/dconf-gnome.ini` | GNOME settings: keybindings, theme, dock, extension settings |
| `gnome/extensions.txt` | GNOME Shell extensions to install |
| `gnome/background.jpg` | Wallpaper |

## Day to day

After installing a VS Code extension, update the list:

```bash
code --list-extensions > ~/dotfiles/config/vscode/extensions.txt
```


`install.sh` symlinks everything into place, so edits to `~/.bashrc` and the other
configs land straight in this repo. Commit and push as usual.

GNOME settings aren't symlinked. After changing them, refresh the snapshot:

```bash
dconf dump /org/gnome/ > ~/dotfiles/gnome/dconf-gnome.ini
```

Then review the diff before committing, because a raw dump also includes machine
state like your weather location and window sizes.
