#!/bin/sh

set -eu

PROJECT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
CYAN='\033[1;36m'
RESET='\033[0m'

printf "${CYAN}  TermFrame Installer\n${RESET}\n"

confirm() {
    printf "%s [y/N] " "$1"
    read -r answer || answer=""
    case "$answer" in
        y|Y|yes|YES|s|S|sim|SIM) return 0 ;;
        *) return 1 ;;
    esac
}

run_apt() {
    if [ "$(id -u)" -eq 0 ]; then
        apt-get "$@"
    elif command -v sudo >/dev/null 2>&1; then
        sudo apt-get "$@"
    else
        echo "APT requires root privileges or sudo."
        return 1
    fi
}

install_package() {
    package="$1"

    if command -v apk >/dev/null 2>&1; then
        apk add "$package"
    elif command -v apt-get >/dev/null 2>&1; then
        run_apt update
        run_apt install -y "$package"
    elif command -v pkg >/dev/null 2>&1; then
        pkg install "$package" -y
    else
        echo "Unsupported package manager."
        return 1
    fi
}

echo "Checking Python..."

if ! command -v python3 >/dev/null 2>&1; then
    if confirm "Install Python 3?"; then
        if command -v apk >/dev/null 2>&1; then
            apk add python3 py3-pip py3-virtualenv
        elif command -v apt-get >/dev/null 2>&1; then
            run_apt update
            run_apt install -y python3 python3-pip python3-venv
        elif command -v pkg >/dev/null 2>&1; then
            pkg install python -y
        fi
    else
        echo "Python 3 is required."
        exit 1
    fi
fi

if ! command -v python3 >/dev/null 2>&1; then
    echo "Python installation failed."
    exit 1
fi

echo "Checking Fastfetch..."

if ! command -v fastfetch >/dev/null 2>&1; then
    if confirm "Install Fastfetch?"; then
        install_package fastfetch
    else
        echo "Fastfetch is required."
        exit 1
    fi
fi

if ! command -v fastfetch >/dev/null 2>&1; then
    echo "Fastfetch installation failed."
    exit 1
fi

echo "Creating virtual environment..."

if [ ! -x "$PROJECT_DIR/.venv/bin/python" ]; then
    python3 -m venv "$PROJECT_DIR/.venv"
fi

echo "Installing TermFrame dependencies..."

"$PROJECT_DIR/.venv/bin/python" -m pip install -r "$PROJECT_DIR/requirements.txt"

echo "Detecting shell..."

PARENT_SHELL=$(cat "/proc/$PPID/comm" 2>/dev/null || true)
PARENT_SHELL=${PARENT_SHELL##*/}
PARENT_SHELL=${PARENT_SHELL#-}

case "$PARENT_SHELL" in
    zsh|bash|ash|fish)
        SHELL_NAME=$PARENT_SHELL
        ;;
    *)
        SHELL_NAME=${SHELL##*/}
        ;;
esac

case "$SHELL_NAME" in
    zsh)
        RC_FILE="$HOME/.zshrc"
        ;;
    bash)
        RC_FILE="$HOME/.bashrc"
        ;;
    fish)
        FISH_FUNCTION="$HOME/.config/fish/functions/ff.fish"
        ;;
    ash|sh)
        RC_FILE="$HOME/.profile"
        ;;
    *)
        echo "Unsupported shell: $SHELL_NAME"
        exit 1
        ;;
esac

if [ "$SHELL_NAME" = "zsh" ]; then
    if [ -d "$HOME/.oh-my-zsh" ]; then
        echo "Oh My Zsh detected."
    else
        echo "Oh My Zsh not detected. Using regular Zsh."
    fi
fi
if [ "$SHELL_NAME" = "fish" ]; then
    mkdir -p "$HOME/.config/fish/functions" "$HOME/.config/fish/conf.d"
    cp "$PROJECT_DIR/shell/fish/ff.fish" "$FISH_FUNCTION"
    printf "set -gx TERMFRAME_DIR \"%s\"\n" "$PROJECT_DIR" > "$HOME/.config/fish/conf.d/termframe.fish"
    echo "Fish integration installed."
else
    if [ ! -f "$RC_FILE" ]; then
        touch "$RC_FILE"
    fi

    if grep -Fq '# >>> TermFrame >>>' "$RC_FILE"; then
        echo "TermFrame shell integration already exists."
    else
        cp -p "$RC_FILE" "$RC_FILE.termframe.bak"
        {
            printf '\n# >>> TermFrame >>>\n'
            printf "export TERMFRAME_DIR='%s'\n" "$PROJECT_DIR"
            printf '. "$TERMFRAME_DIR/shell/termframe.sh"\n'
            printf '# <<< TermFrame <<<\n'
        } >> "$RC_FILE"
        echo "Shell integration installed in $RC_FILE."
    fi
fi

echo
echo "TermFrame installation completed!"
if [ "$SHELL_NAME" = "fish" ]; then
    echo "Restart Fish to use ff."
else
    echo "Restart your shell or run: . \"$RC_FILE\""
fi
