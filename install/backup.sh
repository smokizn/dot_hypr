#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

CONFIG_SOURCE="$ROOT_DIR/.config"

BACKUP_ROOT="$HOME/.config-backup"
TIMESTAMP="$(date +%Y-%m-%d_%H-%M-%S)"
BACKUP_DIR="$BACKUP_ROOT/$TIMESTAMP"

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

step() {
    printf "\n${BLUE}▶ %s${RESET}\n" "$1"
}

mkdir -p "$BACKUP_DIR"

step "Backing up existing configurations"

while IFS= read -r dir
do
    name="$(basename "$dir")"

    if [[ -e "$HOME/.config/$name" ]]; then

        echo "Backing up $name"

        mv "$HOME/.config/$name" "$BACKUP_DIR/"

        success "$name backed up"

    else

        warn "$name not found, skipping"

    fi

done < <(find "$CONFIG_SOURCE" -mindepth 1 -maxdepth 1 -type d)

########################################
# Single config files
########################################

FILES=(
hypr/hyprlock.conf
hypr/hypridle.conf
hypr/hyprpaper.conf
)

for file in "${FILES[@]}"
do
    if [[ -f "$HOME/.config/$file" ]]; then

        mkdir -p "$BACKUP_DIR/$(dirname "$file")"

        mv \
            "$HOME/.config/$file" \
            "$BACKUP_DIR/$file"

        success "$(basename "$file") backed up"

    fi
done

########################################

echo
success "Backup completed"

echo
echo "Backup location:"
echo "$BACKUP_DIR"

exit 0