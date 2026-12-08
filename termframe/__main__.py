"""TermFrame command-line interface."""

import subprocess
import sys

from rich.console import Console
from rich.panel import Panel
from rich.text import Text


def main():
    result = subprocess.run(
        ["fastfetch", "--logo-type", "small", "--logo", "alpine"],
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
