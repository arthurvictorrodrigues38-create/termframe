# TermFrame shell integration

ff() {
    "$(dirname "$(dirname "$(command -v termframe)")")/.venv/bin/python" -m termframe "$@"
}
