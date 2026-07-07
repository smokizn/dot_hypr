#!/usr/bin/env bash

set -Eeuo pipefail

sudo pacman -Sy --needed --noconfirm \
git \
curl \
base-devel

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

PACKAGE_FILE="$ROOT_DIR/packages/pacman.txt"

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

if [[ ! -f "$PACKAGE_FILE" ]]; then
    error "packages/pacman.txt not found."
fi

step "Reading package list"

PACKAGES=()

while IFS= read -r line; do

    line="${line%%#*}"

    line="$(echo "$line" | xargs)"

    [[ -z "$line" ]] && continue

    PACKAGES+=("$line")

done < "$PACKAGE_FILE"

success "${#PACKAGES[@]} package(s) found"

########################################
# CHECK INSTALLED
########################################

step "Checking installed packages"

MISSING=()

for pkg in "${PACKAGES[@]}"; do

    if pacman -Qi "$pkg" >/dev/null 2>&1; then

        printf "  ${GREEN}✔${RESET} %s\n" "$pkg"

    else

        printf "  ${YELLOW}○${RESET} %s\n" "$pkg"

        MISSING+=("$pkg")

    fi

done

########################################
# INSTALL
########################################

if [[ ${#MISSING[@]} -eq 0 ]]; then

    success "All packages are already installed."

    exit 0

fi

echo

echo "Packages to install: ${#MISSING[@]}"

printf ' - %s\n' "${MISSING[@]}"

echo

read -rp "Continue? [Y/n]: " ans

ans=${ans:-Y}

[[ "$ans" =~ ^[Nn]$ ]] && exit 0

step "Installing packages"

sudo pacman -Syu --needed --noconfirm "${MISSING[@]}"

########################################
# VERIFY
########################################

step "Verifying installation"

FAILED=()

for pkg in "${MISSING[@]}"; do

    if pacman -Qi "$pkg" >/dev/null 2>&1; then

        printf "  ${GREEN}✔${RESET} %s\n" "$pkg"

    else

        printf "  ${RED}✖${RESET} %s\n" "$pkg"

        FAILED+=("$pkg")

    fi

done

########################################
# RESULT
########################################

if [[ ${#FAILED[@]} -gt 0 ]]; then

    echo

    error "Some packages failed to install."

fi

success "Pacman packages installed successfully."
step "Enabling system services"

sudo systemctl enable --now NetworkManager
sudo systemctl enable --now bluetooth

success "System services enabled"
exit 0