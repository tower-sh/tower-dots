#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "==> Installing packages from the official repos"
mapfile -t pkgs < packages-pacman.txt
sudo pacman -S --needed "${pkgs[@]}"

echo "==> Installing AUR packages"
if command -v yay >/dev/null; then
  mapfile -t aur < packages-aur.txt
  yay -S --needed "${aur[@]}"
else
  echo "yay not found, skipping AUR packages"
fi

echo "==> Linking configs with stow"
stow -v hypr waybar kitty rofi swaync starship zsh wallpapers

echo "==> Installing greetd config (needs sudo)"
sudo install -Dm644 system/etc/greetd/config.toml /etc/greetd/config.toml

echo "Done."
