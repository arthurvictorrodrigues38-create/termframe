#!/bin/sh

set -eu

echo "TermFrame - Oh My Zsh Installer"

confirm() {
    printf "%s [y/N] " "$1"
    read answer
    case "$answer" in
        y|Y|yes|YES|s|S|sim|SIM) return 0 ;;
        *) return 1 ;;
    esac
}

if ! command -v zsh >/dev/null 2>&1; then
    echo "Zsh is not installed."
    exit 1
fi

if [ -d "$HOME/.oh-my-zsh" ]; then
    echo "Oh My Zsh is already installed."
    exit 0
fi

if ! confirm "Install Oh My Zsh?"; then
    echo "Installation cancelled."
    exit 0
fi

if ! command -v curl >/dev/null 2>&1; then
    echo "curl is required."
    exit 1
fi

if ! command -v git >/dev/null 2>&1; then
    echo "git is required."
    exit 1
fi

sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

echo "Oh My Zsh installation finished."
