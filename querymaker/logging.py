from rich.console import Console
from rich.panel import Panel
from rich.style import Style

blue_border_style = Style(color="blue")
green_border_style = Style(color="green")

console = Console()

def log(content: str,):
    console.log(content)

def log_panel(title:str,content:str,style:Style=blue_border_style,):
    console.log(Panel(content, title=title, border_style=style))