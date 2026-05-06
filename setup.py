#!/usr/bin/env python3
"""Setup script for pdf2md package."""

from setuptools import setup, find_packages
from pathlib import Path

# Read README safely
here = Path(__file__).parent.resolve()
readme_file = here / "README.md"
long_description = ""

if readme_file.exists():
    try:
        long_description = readme_file.read_text(encoding="utf-8")
    except Exception:
        long_description = "PDF to Markdown Converter"
else:
    long_description = "PDF to Markdown Converter"

setup(
    name="pdf2md",
    version="0.1.0",
    author="Aaron",
    description="Convert PDF documents to Markdown",
    long_description=long_description,
    long_description_content_type="text/markdown",
    url="https://github.com/yourusername/pdf2md",
    packages=find_packages(),
    classifiers=[
        "Programming Language :: Python :: 3",
        "Programming Language :: Python :: 3.7",
        "Programming Language :: Python :: 3.8",
        "Programming Language :: Python :: 3.9",
        "Programming Language :: Python :: 3.10",
        "Programming Language :: Python :: 3.11",
        "License :: OSI Approved :: MIT License",
        "Operating System :: OS Independent",
        "Development Status :: 3 - Alpha",
        "Intended Audience :: Developers",
        "Topic :: Text Processing",
    ],
    python_requires=">=3.7",
    install_requires=[
        "click>=8.0.0",
        "PyPDF2>=3.0.0",
        "pymupdf>=1.20.0",
        "Pillow>=9.0.0",
    ],
    extras_require={
        "dev": [
            "pytest>=7.0",
            "pytest-cov>=3.0",
            "black>=22.0",
            "flake8>=4.0",
            "mypy>=0.950",
        ],
    },
    entry_points={
        "console_scripts": [
            "pdf2md=pdf2md.cli:main",
        ],
    },
)
