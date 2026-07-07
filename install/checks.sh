#!/usr/bin/env bash

set -Eeuo pipefail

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
# OS
########################################

step "Checking operating system"

if [[ ! -f /etc/arch-release ]]; then
    error "Only Arch-based distributions are supported."
fi

success "Arch Linux detected"

########################################
# SUDO
########################################

step "Checking sudo"

if ! sudo -v; then
    error "Sudo authentication failed."
fi

success "Sudo authenticated"

########################################
# INTERNET
########################################

step "Checking internet connection"

if ! ping -c1 archlinux.org >/dev/null 2>&1; then
    error "No internet connection."
fi

success "Internet connection available"

########################################
# REQUIRED COMMANDS
########################################

step "Checking required commands"

REQUIRED=(
    git
    curl
    tar
)

for cmd in "${REQUIRED[@]}"; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        error "$cmd is not installed."
    fi
done

success "Required commands available"

########################################
# DISK SPACE
########################################

step "Checking disk space"

AVAILABLE=$(df "$HOME" --output=avail | tail -1)

if (( AVAILABLE < 1048576 )); then
    error "Less than 1GB of free disk space."
fi

success "Enough disk space"

########################################
# AUR HELPER
########################################

step "Checking AUR helper"

if command -v yay >/dev/null 2>&1; then
    success "yay detected"
elif command -v paru >/dev/null 2>&1; then
    success "paru detected"
else
    warn "No AUR helper installed."
fi

########################################
# HYPRLAND
########################################

step "Checking Hyprland"

if pgrep -x Hyprland >/dev/null 2>&1; then
    success "Hyprland is currently running"
else
    warn "Hyprland is not running"
fi

########################################
# DONE
########################################

success "System checks completed"
exit 0