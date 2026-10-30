# PDF to Markdown Converter

A command-line tool to convert PDF documents to Markdown format, preserving structure, formatting, and text hierarchy.

## Features

- Converts PDF documents to clean Markdown
- Preserves text structure and hierarchy
- Extracts tables and images
- Handles multi-column layouts
- Command-line interface

## Install with Homebrew (macOS)

```bash
brew tap tsohlacol/pdf2md https://github.com/tsohlacol/pdf2md
brew install pdf2md          # latest tagged release
brew install --HEAD pdf2md   # or build from main
pdf2md --version
```

Maintainer release flow: bump `__version__`, tag and push `vX.Y.Z`, run `make brew-formula` on a Mac, commit the updated `Formula/pdf2md.rb`, then `brew install --build-from-source ./Formula/pdf2md.rb && brew test pdf2md`.

## Installation

### Via pip

```bash
pip install pdf2md
```

### From source

```bash
git clone <repository>
cd pdf2md
make install
```

### As Global AI Skill (Copilot & Claude)

Install as a globally available skill for GitHub Copilot and Claude:

```bash
make install-skill
```

This registers pdf2md to be available in any repository, regardless of context.

## Usage

### Command Line

```bash
pdf2md input.pdf -o output.md
pdf2md input.pdf --output output.md --verbose
```

### In Copilot/Claude

Once installed as a skill:

```
/pdf2md document.pdf -o output.md
```

## Development

```bash
make install-dev    # Install with development dependencies
make test          # Run tests
make lint          # Run linter
make build         # Build distribution packages
make clean         # Clean build artifacts
make install-skill # Install as global AI skill
```

## Requirements

- Python 3.7+
- pypdf2
- pymupdf
- pillow (for image handling)
- click (for CLI)

## License

MIT
