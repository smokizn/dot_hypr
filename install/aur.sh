#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

PACKAGE_FILE="$ROOT_DIR/packages/aur.txt"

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

########################################
# AUR HELPER
########################################

if command -v yay >/dev/null 2>&1; then
    AUR="yay"
elif command -v paru >/dev/null 2>&1; then
    AUR="paru"
else
    step "Installing yay"

    sudo pacman -S --needed --noconfirm git base-devel

    TMP="$(mktemp -d)"

    git clone https://aur.archlinux.org/yay.git "$TMP/yay"

    (
        cd "$TMP/yay"
        makepkg -si --noconfirm
    )

    rm -rf "$TMP"

    AUR="yay"

    success "yay installed"
fi

########################################
# PACKAGE FILE
########################################

if [[ ! -f "$PACKAGE_FILE" ]]; then
    warn "packages/aur.txt not found."
    exit 0
fi

PACKAGES=()

while IFS= read -r line
do
    line="${line%%#*}"
    line="$(echo "$line" | xargs)"

    [[ -z "$line" ]] && continue

    PACKAGES+=("$line")

done < "$PACKAGE_FILE"

if [[ ${#PACKAGES[@]} -eq 0 ]]; then
    success "No AUR packages."
    exit 0
fi

########################################
# CHECK INSTALLED
########################################

step "Checking AUR packages"

MISSING=()

for pkg in "${PACKAGES[@]}"
do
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
    success "All AUR packages already installed."
    exit 0
fi

echo
echo "Packages to install:"
printf " - %s\n" "${MISSING[@]}"
echo

read -rp "Continue? [Y/n]: " ans
ans=${ans:-Y}

[[ "$ans" =~ ^[Nn]$ ]] && exit 0

step "Installing AUR packages"

"$AUR" -S --needed --noconfirm "${MISSING[@]}"

########################################
# VERIFY
########################################

FAILED=()

for pkg in "${MISSING[@]}"
do
    if pacman -Qi "$pkg" >/dev/null 2>&1; then
        printf "  ${GREEN}✔${RESET} %s\n" "$pkg"
    else
        printf "  ${RED}✖${RESET} %s\n" "$pkg"
        FAILED+=("$pkg")
    fi
done

if [[ ${#FAILED[@]} -gt 0 ]]; then
    error "Some AUR packages failed to install."
fi

success "AUR packages installed successfully."

exit 0