#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

SOURCE="$ROOT_DIR/.config"
TARGET="$HOME/.config"

RED="\033[1;31m"
GREEN="\033[1;32m"
BLUE="\033[1;34m"
YELLOW="\033[1;33m"
RESET="\033[0m"

success() {
    printf "${GREEN}✔ %s${RESET}\n" "$1"
}

warn() {
    printf "${YELLOW}⚠ %s${RESET}\n" "$1"
}

error() {
    printf "${RED}✖ %s${RESET}\n" "$1"
    exit 1
}

step() {
    printf "\n${BLUE}▶ %s${RESET}\n" "$1"
}

mkdir -p "$TARGET"

step "Creating symbolic links"

find "$SOURCE" -mindepth 1 -maxdepth 1 | while read -r item
do

    NAME="$(basename "$item")"

    DEST="$TARGET/$NAME"

    #######################################
    # Existing symlink
    #######################################

    if [[ -L "$DEST" ]]; then

        rm "$DEST"

    fi

    #######################################
    # Existing file/folder
    #######################################

    if [[ -e "$DEST" ]]; then

        warn "$NAME already exists"

        read -rp "Replace it? [y/N]: " answer

        if [[ "$answer" =~ ^[Yy]$ ]]; then

            rm -rf "$DEST"

        else

            warn "Skipping $NAME"

            continue

        fi

    fi

    #######################################
    # Create symlink
    #######################################

    ln -s "$item" "$DEST"

    success "$NAME linked"

done

########################################
# Verify
########################################

step "Verifying symbolic links"

FAILED=0

find "$SOURCE" -mindepth 1 -maxdepth 1 | while read -r item
do

    NAME="$(basename "$item")"

    DEST="$TARGET/$NAME"

    if [[ -L "$DEST" ]]; then

        success "$NAME"

    else

        warn "$NAME"

        FAILED=1

    fi

done

########################################
# FluxCap
########################################

if [[ -f "$ROOT_DIR/bin/fluxcap" ]]; then

    step "Installing FluxCap"

    mkdir -p "$HOME/.local/bin"

    install -Dm755 \
        "$ROOT_DIR/bin/fluxcap" \
        "$HOME/.local/bin/fluxcap"

    success "FluxCap installed"

fi

########################################
# Wallpapers
########################################

mkdir -p "$HOME/Pictures/Wallpapers"

if [[ -d "$ROOT_DIR/assets/wallpapers" ]]; then

    cp -rn \
        "$ROOT_DIR/assets/wallpapers/." \
        "$HOME/Pictures/Wallpapers/"

    success "Wallpapers copied"

fi

########################################

echo

success "Symlink installation completed."

exit 0