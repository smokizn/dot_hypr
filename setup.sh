#!/usr/bin/env bash

set -Eeuo pipefail

########################################
# Paths
########################################

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

INSTALL_DIR="$ROOT_DIR/install"
LOG_DIR="$HOME/.cache/dotfile"
LOG_FILE="$LOG_DIR/install.log"

mkdir -p "$LOG_DIR"
touch "$LOG_FILE"

########################################
# Colors
########################################

RED="\033[1;31m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
BLUE="\033[1;34m"
CYAN="\033[1;36m"
RESET="\033[0m"

########################################
# Helpers
########################################

log() {
    echo "[$(date '+%H:%M:%S')] $*" >> "$LOG_FILE"
}

step() {
    printf "\n${BLUE}▶ %s${RESET}\n" "$1"
    log "$1"
}

success() {
    printf "${GREEN}✔ %s${RESET}\n" "$1"
    log "$1"
}

warn() {
    printf "${YELLOW}⚠ %s${RESET}\n" "$1"
    log "$1"
}

fail() {
    printf "${RED}✖ %s${RESET}\n" "$1"
    log "$1"
    exit 1
}

trap 'fail "Installation failed at line $LINENO"' ERR

########################################
# Banner
########################################

clear

printf "${CYAN}"

cat <<'EOF'

 ██████╗  ██████╗ ████████╗███████╗██╗██╗     ███████╗
 ██╔══██╗██╔═══██╗╚══██╔══╝██╔════╝██║██║     ██╔════╝
 ██║  ██║██║   ██║   ██║   █████╗  ██║██║     █████╗
 ██║  ██║██║   ██║   ██║   ██╔══╝  ██║██║     ██╔══╝
 ██████╔╝╚██████╔╝   ██║   ██║     ██║███████╗███████╗
 ╚═════╝  ╚═════╝    ╚═╝   ╚═╝     ╚═╝╚══════╝╚══════╝

EOF

printf "${RESET}"

echo
echo " Hyprland Dotfiles Installer"
echo

########################################
# Verify repo
########################################

[[ -d "$INSTALL_DIR" ]] || fail "install/ directory missing."

########################################
# Module runner
########################################

run() {

    local module="$1"

    [[ -f "$INSTALL_DIR/$module" ]] \
        || fail "$module not found."

    step "Running $module"

    bash "$INSTALL_DIR/$module"

    success "$module"

}

########################################
# Installation
########################################

echo "Repository : $ROOT_DIR"
echo "Log        : $LOG_FILE"

echo

run checks.sh

run arch.sh

run aur.sh

run backup.sh

run symlinks.sh

run wallpaper.sh

run permissions.sh

run services.sh

########################################
# Reload Hyprland
########################################

if pgrep -x Hyprland >/dev/null 2>&1; then

    step "Reloading Hyprland"

    hyprctl reload >/dev/null 2>&1 || true

    success "Hyprland reloaded"

else

    warn "Hyprland is not running."

fi

########################################
# Finished
########################################

echo
printf "${GREEN}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "        Installation Complete!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
printf "${RESET}"

echo
echo "Repository : $ROOT_DIR"
echo "Log File   : $LOG_FILE"
echo

echo "You may need to:"
echo
echo "  • Log out and log back in"
echo "  • Or reboot if this is a fresh install"
echo

success "Enjoy your rice 🍚"

exit 0