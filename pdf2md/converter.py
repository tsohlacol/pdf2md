"""Core PDF to Markdown conversion logic."""

import io
from pathlib import Path
from typing import Optional, List
import fitz  # PyMuPDF
from PIL import Image


class PDFConverter:
    """Convert PDF documents to Markdown format."""

    def __init__(self, verbose: bool = False):
        """Initialize the converter.

        Args:
            verbose: Enable verbose logging
        """
        self.verbose = verbose

    def convert(self, pdf_path: str, output_path: Optional[str] = None) -> str:
        """Convert a PDF to Markdown.

        Args:
            pdf_path: Path to the input PDF file
            output_path: Optional path to save the Markdown output

        Returns:
            Markdown string content

        Raises:
            FileNotFoundError: If PDF file doesn't exist
        """
        pdf_file = Path(pdf_path)
        if not pdf_file.exists():
            raise FileNotFoundError(f"PDF file not found: {pdf_path}")

        markdown = self._extract_markdown(pdf_file)

        if output_path:
            output_file = Path(output_path)
            output_file.parent.mkdir(parents=True, exist_ok=True)
            output_file.write_text(markdown, encoding="utf-8")
            if self.verbose:
                print(f"✓ Saved to {output_path}")

        return markdown

    def _extract_markdown(self, pdf_path: Path) -> str:
        """Extract text and structure from PDF and convert to Markdown.

        Args:
            pdf_path: Path to the PDF file

        Returns:
            Markdown formatted string
        """
        doc = fitz.open(pdf_path)
        markdown_parts = []

        if self.verbose:
            print(f"Processing {pdf_path.name} ({len(doc)} pages)...")

        for page_num, page in enumerate(doc, 1):
            if self.verbose:
                print(f"  Page {page_num}...")

            # Extract text with layout
            text = page.get_text("text")
            if text.strip():
                markdown_parts.append(text)

            # Add page break between pages (optional)
            if page_num < len(doc):
                markdown_parts.append("\n---\n")

        doc.close()
        return "\n".join(markdown_parts)

    def _extract_tables(self, page) -> List[str]:
        """Extract tables from a PDF page.

        Args:
            page: PyMuPDF page object

        Returns:
            List of Markdown formatted tables
        """
        tables = page.find_tables()
        markdown_tables = []

        for table in tables:
            md_table = self._table_to_markdown(table)
            markdown_tables.append(md_table)

        return markdown_tables

    def _table_to_markdown(self, table) -> str:
        """Convert a table to Markdown format.

        Args:
            table: PyMuPDF table object

        Returns:
            Markdown formatted table
        """
        rows = table.extract()
        if not rows:
            return ""

        lines = []
        for i, row in enumerate(rows):
            lines.append("| " + " | ".join(str(cell) for cell in row) + " |")
            if i == 0:
                lines.append("|" + "|".join(["---"] * len(row)) + "|")

        return "\n".join(lines)
