#!/bin/bash
set -euo pipefail

EMOJI_DATA_FILE="~/.config/hypr/hyprland/scripts/emoji.txt"


MODE="${1:-copy}"

if [[ ! -f "$EMOJI_DATA_FILE" ]]; then
    echo "Error: Emoji file not found at $EMOJI_DATA_FILE"
    exit 1
fi


emoji_list=$(cat "$EMOJI_DATA_FILE")
selected=$(echo "$emoji_list" | rofi -dmenu -i -p "Emoji" -show-icons -theme ~/.config/rofi/launchers/type-4/style-4.rasi | cut -d ' ' -f 1 | tr -d '\n')

if [[ -z "$selected" ]]; then
    exit 0
fi

case "$MODE" in
    type)
        wtype "${selected}" || wl-copy "${selected}"
        ;;
    copy)
        wl-copy "${selected}"
        ;;
    both)
        wtype "${selected}" || true
        wl-copy "${selected}"
        ;;
    *)
        echo "Usage: $0 [type|copy|both]"
        exit 1
        ;;
esac
