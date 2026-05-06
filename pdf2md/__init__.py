"""PDF to Markdown converter package."""

__version__ = "0.1.0"
__author__ = "Aaron"
__license__ = "MIT"


def __getattr__(name):
    """Lazy load modules on demand."""
    if name == "PDFConverter":
        from .converter import PDFConverter

        return PDFConverter
    raise AttributeError(f"module '{__name__}' has no attribute '{name}'")


__all__ = ["PDFConverter"]
