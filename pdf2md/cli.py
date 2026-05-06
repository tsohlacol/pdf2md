"""Command-line interface for pdf2md."""

import click
from pathlib import Path
from pdf2md import PDFConverter


@click.command()
@click.argument("pdf_file", type=click.Path(exists=True))
@click.option(
    "-o",
    "--output",
    type=click.Path(),
    default=None,
    help="Output Markdown file path (default: same name as PDF with .md extension)",
)
@click.option(
    "-v",
    "--verbose",
    is_flag=True,
    help="Enable verbose output",
)
@click.option(
    "--version",
    is_flag=True,
    help="Show version",
)
def main(pdf_file: str, output: str, verbose: bool, version: bool) -> None:
    """Convert PDF documents to Markdown format.

    PDF_FILE: Path to the input PDF file
    """
    if version:
        from pdf2md import __version__

        click.echo(f"pdf2md version {__version__}")
        return

    try:
        converter = PDFConverter(verbose=verbose)

        # Determine output path if not specified
        if not output:
            pdf_path = Path(pdf_file)
            output = str(pdf_path.with_suffix(".md"))

        if verbose:
            click.echo(f"Converting {pdf_file}...")

        converter.convert(pdf_file, output)
        click.echo(f"✓ Successfully converted to {output}")

    except FileNotFoundError as e:
        click.echo(f"✗ Error: {e}", err=True)
        raise click.Exit(1)
    except Exception as e:
        click.echo(f"✗ Conversion failed: {e}", err=True)
        if verbose:
            raise
        raise click.Exit(1)


if __name__ == "__main__":
    main()
