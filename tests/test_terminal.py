from rich.console import Console
from rich.panel import Panel

console = Console()

console.print(
    Panel(
        "TermFrame 0.1.0\nTerminal interface test",
        border_style="cyan",
        padding=(1, 2),
    )
)
