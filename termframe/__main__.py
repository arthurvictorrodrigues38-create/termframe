"""TermFrame command-line interface."""

import subprocess
from pathlib import Path
import sys

from rich.console import Console
from rich.panel import Panel
from rich.text import Text


def main():
    result = subprocess.run(
        [
            "fastfetch",
            "--pipe", "false", "--percent-type", "2",
            "--logo-type", "file", "--logo-padding-right", "1",
            "--logo", str(Path(__file__).resolve().parent.parent / "assets" / "termframe.txt"),
            "--logo-color-1", "95",
            "--logo-color-2", "35",
            "--logo-color-3", "94",
            "--logo-color-4", "96",
        ],
        capture_output=True,
        text=True,
    )

    if result.returncode != 0:
        print(result.stderr, file=sys.stderr)
        return result.returncode

    content = Text.from_ansi(result.stdout)
    content.no_wrap = True
    content.overflow = "ignore"

    Console().print(
        Panel(content, border_style="cyan", padding=(0, 1))
    )

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
