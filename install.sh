#!/usr/bin/env bash
# Restore dotfiles: symlinks bash files into $HOME (backing up existing ones)
# and loads GNOME settings.
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for f in "$DIR"/bash/.bash*; do
  target="$HOME/$(basename "$f")"
  if [[ -e "$target" && ! -L "$target" ]]; then
    mv "$target" "$target.bak"
    echo "Backed up $target -> $target.bak"
  fi
  ln -sfn "$f" "$target"
  echo "Linked $target"
done

if command -v dconf >/dev/null; then
  dconf load /org/gnome/ < "$DIR/gnome/dconf-gnome.ini"
  echo "Loaded GNOME settings"
fi

echo
echo "GNOME extensions used (install from extensions.gnome.org if missing):"
cat "$DIR/gnome/extensions.txt"
