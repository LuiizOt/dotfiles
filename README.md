# dotfiles

My Arch Linux + GNOME setup.

| Path | What |
| --- | --- |
| `bash/` | `.bashrc`, `.bash_profile`, `.bash_logout` |
| `gnome/dconf-gnome.ini` | GNOME settings (`dconf dump /org/gnome/`), incl. keybindings and extension settings |
| `gnome/extensions.txt` | Enabled GNOME Shell extensions |
| `gnome/background.jpg` | Wallpaper |
| `starship/starship.toml` | [Starship](https://starship.rs) prompt config |
| `archinstall/user_configuration.json` | archinstall config used to install the system |

## Restore

```bash
git clone https://github.com/LuiizOt/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

Reinstall the base system with `archinstall --config archinstall/user_configuration.json`.

## Update GNOME settings

```bash
dconf dump /org/gnome/ > ~/dotfiles/gnome/dconf-gnome.ini
```
