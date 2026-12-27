#!/usr/bin/env bash
# Link the i3 and Polybar configs into ~/.config.
# Existing configs are moved to <name>.bak-<timestamp>, never deleted.
# Usage: ./install.sh [--packages]
set -euo pipefail

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
target="$HOME/.config"   # the configs refer to ~/.config directly

packages=(
  i3 i3lock xss-lock dex-autostart dmenu polybar xfce4-terminal htop
  network-manager-applet nm-connection-editor
  wireplumber pulseaudio-utils pavucontrol brightnessctl bluez
  psmisc procps-ng
  jetbrains-mono-fonts fontawesome-7-free-fonts fontawesome-7-brands-fonts
  google-noto-sans-symbols-2-fonts
)

case "${1:-}" in
  '') ;;
  --packages) sudo dnf install "${packages[@]}" ;;
  *) echo "Usage: $0 [--packages]" >&2; exit 2 ;;
esac

mkdir -p "$target"
for name in i3 polybar; do
  src="$repo/$name"
  dest="$target/$name"
  if [ "$(readlink -f "$dest" || true)" = "$src" ]; then
    echo "ok      $dest"
    continue
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    backup="$dest.bak-$(date +%Y%m%d-%H%M%S)"
    mv "$dest" "$backup"
    echo "backup  $backup"
  fi
  ln -s "$src" "$dest"
  echo "linked  $dest -> $src"
done
echo "Done. Log in to i3, or press Super+Shift+r if it is already running."
