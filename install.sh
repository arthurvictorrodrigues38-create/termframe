#!/bin/sh

set -eu

PROJECT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

cyan='\033[1;36m'
reset='\033[0m'

printf "${cyan}  TermFrame Installer\n${reset}\n"

confirm() {
      printf "%s [y/N] " "$1"
          read answer
              case "$answer" in
                        y|Y|yes|YES|s|S|sim|SIM) return 0 ;;
                                *) return 1 ;;
                                    esac
                                  }

                                install_packages() {
                                      if command -v apk >/dev/null 2>&1; then
                                                if confirm "Install Python and pip using apk?"; then
                                                              apk add python3 py3-pip py3-virtualenv
                                                                      fi
                                                                          elif command -v pkg >/dev/null 2>&1; then
                                                                                    if confirm "Install Python using pkg?"; then
                                                                                                  pkg install python -y
                                                                                                          fi
                                                                                                              else
                                                                                                                        echo "Unsupported package manager."
                                                                                                                                exit 1
                                                                                                                                    fi
                                                                                                                                  }

                                                                                                                                echo "Checking Python..."

                                                                                                                                if ! command -v python3 >/dev/null 2>&1; then
                                                                                                                                      install_packages
                                                                                                                                fi

                                                                                                                                if ! command -v python3 >/dev/null 2>&1; then
                                                                                                                                      echo "Python 3 is still missing."
                                                                                                                                          exit 1
                                                                                                                                fi

                                                                                                                                echo "Checking pip..."

                                                                                                                                if ! python3 -m pip --version >/dev/null 2>&1; then
                                                                                                                                      install_packages
                                                                                                                                fi

                                                                                                                                if ! python3 -m pip --version >/dev/null 2>&1; then
                                                                                                                                      echo "pip is still missing."
                                                                                                                                          exit 1
                                                                                                                                fi

                                                                                                                                echo "Creating virtual environment..."

                                                                                                                                python3 -m venv "$PROJECT_DIR/.venv"

                                                                                                                                echo "Installing TermFrame dependencies..."

                                                                                                                                "$PROJECT_DIR/.venv/bin/python" -m pip install -r "$PROJECT_DIR/requirements.txt"

                                                                                                                                echo
                                                                                                                                echo "TermFrame installation completed!"

