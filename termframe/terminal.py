"""Terminal dimension utilities."""

import shutil


def get_terminal_size() -> tuple[int, int]:
    """Return terminal width and height."""
    size = shutil.get_terminal_size()
    return size.columns, size.lines
