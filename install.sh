#!/usr/bin/env bash
# Link dotfiles into $HOME (backing up existing files) and load GNOME settings.
# Safe to re-run. For a fresh system, run bootstrap.sh instead (it calls this).
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {  # link <source> <target>
  local src="$1" target="$2"
  mkdir -p "$(dirname "$target")"
  if [[ -e "$target" && ! -L "$target" ]]; then
    mv "$target" "$target.bak"
    echo "Backed up $target -> $target.bak"
  fi
  ln -sfn "$src" "$target"
  echo "Linked $target"
}

# Bash
for f in "$DIR"/bash/.bash*; do
  link "$f" "$HOME/$(basename "$f")"
done

# App configs
link "$DIR/starship/starship.toml"        "$HOME/.config/starship.toml"
link "$DIR/config/ghostty/config"         "$HOME/.config/ghostty/config"
link "$DIR/config/vicinae/settings.json"  "$HOME/.config/vicinae/settings.json"
link "$DIR/config/mimeapps.list"          "$HOME/.config/mimeapps.list"
link "$DIR/config/vscode/settings.json"   "$HOME/.config/Code/User/settings.json"

# Appearance
link "$DIR/themes/luiizot"                "$HOME/.local/share/themes/luiizot"
link "$DIR/gnome/background.jpg"          "$HOME/.config/background"

# GNOME settings (keybindings, theme, extensions and their settings)
if command -v dconf >/dev/null; then
  dconf load /org/gnome/ < "$DIR/gnome/dconf-gnome.ini"
  echo "Loaded GNOME settings"
fi
