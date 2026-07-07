#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

SOURCE="$ROOT_DIR/assets/wallpapers"

DEST="$HOME/Pictures/Wallpapers"

[[ ! -d "$SOURCE" ]] && exit 0

mkdir -p "$DEST"

cp -rn "$SOURCE/." "$DEST"

echo "Wallpapers installed."