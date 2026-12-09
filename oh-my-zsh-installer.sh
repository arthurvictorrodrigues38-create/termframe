#!/bin/sh

set -eu

echo "TermFrame - Oh My Zsh Installer"

confirm() {
    printf "%s [/N] " "$1"
    read -r answer || answer=""
    case "$answer" in
        y|Y|yes|YES|s|S|sim|SIM) return 0 ;;
        *) return 1 ;;
    esac
}

run_root() {
    if [ "$(id -u)" -eq 0 ]; then
        "$@"
    elif command -v sudo >/dev/null 2>&1; then
        sudo "$@"
    else
        echo "Root privileges or sudo are required."
        return 1
    fi
}

if [ -d "$HOME/.oh-my-zsh" ]; then
    echo "Oh My Zsh is already installed."
    exit 0
fi

set --

for package in zsh curl git; do
    if ! command -v "$package" >/dev/null 2>&1; then
        set -- "$@" "$package"
    fi
done

if [ "$#" -gt 0 ]; then
    echo "Missing dependencies: $*"

    if ! confirm "Install missing dependencies?"; then
        echo "Installation cancelled."
        exit 0
    fi

    if command -v apk >/dev/null 2>&1; then
        run_root apk add "$@"
    elif command -v apt-get >/dev/null 2>&1; then
        run_root apt-get update
        run_root apt-get install -y "$@"
    elif command -v pkg >/dev/null 2>&1; then
        pkg install -y "$@"
    else
        echo "Unsupported package manager."
        exit 1
    fi
fi

if ! confirm "Install Oh My Zsh?"; then
    echo "Installation cancelled."
    exit 0
fi

sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

echo "Oh My Zsh installation finished."
