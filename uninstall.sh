#!/usr/bin/env bash

set -Eeuo pipefail

CONFIGS=(
hypr
waybar
kitty
walker
rofi
)

for cfg in "${CONFIGS[@]}"
do

rm -rf "$HOME/.config/$cfg"

done

rm -f "$HOME/.local/bin/fluxcap"

echo "Dotfiles removed."

echo "Backups are located in ~/.config-backup"