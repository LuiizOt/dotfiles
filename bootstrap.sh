#!/usr/bin/env bash
# Turn a fresh archinstall (archinstall/user_configuration.json) into my full setup.
# Run once as your normal user, inside a GNOME session, after the first boot:
#   git clone https://github.com/LuiizOt/dotfiles ~/dotfiles && ~/dotfiles/bootstrap.sh
# Then log out and back in.
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$(mktemp -d)"
trap 'rm -rf "$SRC"' EXIT

pkglist() { grep -vE '^\s*(#|$)' "$1"; }
step() { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }

[[ $EUID -eq 0 ]] && { echo "Run as your normal user, not root."; exit 1; }

step "Official-repo packages"
sudo pacman -S --needed --noconfirm git base-devel curl unzip jq
sudo pacman -S --needed --noconfirm $(pkglist "$DIR/packages/pacman.txt")

step "yay (AUR helper)"
if ! command -v yay >/dev/null; then
  git clone --depth 1 https://aur.archlinux.org/yay-bin.git "$SRC/yay-bin"
  (cd "$SRC/yay-bin" && makepkg -si --noconfirm)
fi

step "AUR packages"
yay -S --needed --noconfirm $(pkglist "$DIR/packages/aur.txt")

step "WhiteSur GTK theme (incl. libadwaita/GTK4) and icons"
git clone --depth 1 https://github.com/vinceliuice/WhiteSur-gtk-theme.git "$SRC/whitesur-gtk"
"$SRC/whitesur-gtk/install.sh" -l
git clone --depth 1 https://github.com/vinceliuice/WhiteSur-icon-theme.git "$SRC/whitesur-icons"
"$SRC/whitesur-icons/install.sh"

step "GNOME extensions"
shell_ver="$(gnome-shell --version | grep -oE '[0-9]+' | head -1)"
while read -r uuid; do
  [[ -z "$uuid" ]] && continue
  if gnome-extensions info "$uuid" >/dev/null 2>&1; then
    echo "$uuid: already installed"; continue
  fi
  url="$(curl -fsSL "https://extensions.gnome.org/extension-info/?uuid=$uuid&shell_version=$shell_ver" | jq -r '.download_url // empty')"
  if [[ -z "$url" ]]; then
    echo "WARNING: $uuid has no release for GNOME $shell_ver, skipped" >&2; continue
  fi
  curl -fsSL "https://extensions.gnome.org$url" -o "$SRC/ext.zip"
  gnome-extensions install --force "$SRC/ext.zip"
  echo "$uuid: installed"
done < "$DIR/gnome/extensions.txt"

step "VS Code extensions"
while read -r ext; do
  [[ -n "$ext" ]] && code --install-extension "$ext" --force
done < "$DIR/config/vscode/extensions.txt"

step "Dotfiles and GNOME settings"
"$DIR/install.sh"

step "Services"
sudo systemctl enable --now ratbagd.service   # backend for Piper (mouse config)
systemctl --user enable vicinae.service

step "Done"
echo "Log out and back in so GNOME loads the extensions, shell theme and settings."
