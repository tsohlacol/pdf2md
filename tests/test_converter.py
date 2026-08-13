"""Tests for the PDF converter."""

import pytest
from pathlib import Path
from pdf2md import PDFConverter


class TestPDFConverter:
    """Test suite for PDFConverter."""

    def test_converter_init(self):
        """Test converter initialization."""
        converter = PDFConverter(verbose=False)
        assert converter.verbose is False

        converter_verbose = PDFConverter(verbose=True)
        assert converter_verbose.verbose is True

    def test_convert_nonexistent_file(self):
        """Test converting a non-existent file raises error."""
        converter = PDFConverter()
        with pytest.raises(FileNotFoundError):
            converter.convert("nonexistent.pdf")

    def test_convert_returns_string(self):
        """Test that convert method returns a string."""
        # This would require a test PDF file
        # For now, this is a placeholder
        pass
