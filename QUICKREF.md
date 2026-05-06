# Quick Reference: pdf2md

## Installation Options

### 1. User Installation (with pip)
```bash
pip install .
```

### 2. Development Installation (with Make)
```bash
cd pdf2md
make install-dev
```

### 3. As Global AI Skill (Copilot & Claude)
```bash
make install-skill
```
Registers pdf2md globally in all repositories for use with GitHub Copilot and Claude.

### 4. Editable Installation (for development)
```bash
pip install -e .
```

## Makefile Targets

| Target | Purpose |
|--------|---------|
| `make help` | Show available targets |
| `make install` | Install package (production) |
| `make install-dev` | Install with development tools |
| `make install-skill` | Install as global AI skill |
| `make test` | Run test suite |
| `make lint` | Check code quality |
| `make format` | Auto-format code |
| `make build` | Build wheel and sdist |
| `make dist` | Build and list distributions |
| `make clean` | Remove build artifacts |

## Command-Line Usage

### Basic conversion
```bash
pdf2md document.pdf
# Creates: document.md
```

### With custom output
```bash
pdf2md document.pdf -o output.md
pdf2md document.pdf --output output.md
```

### Verbose mode
```bash
pdf2md document.pdf --verbose
pdf2md document.pdf -v
```

### Show version
```bash
pdf2md --version
```

## AI Skill Usage (Copilot & Claude)

After installing with `make install-skill`:

### In GitHub Copilot
```
/pdf2md document.pdf -o output.md
/pdf2md report.pdf --verbose
```

### In Claude CLI
```
/pdf2md document.pdf
```

**Note:** Skills are globally available and work in any repository context.

## Installation for OS Package Managers

### Ubuntu/Debian
```bash
python3 setup.py bdist_deb
sudo dpkg -i dist/pdf2md_0.1.0-1_all.deb
```

### Red Hat/Fedora
```bash
python3 setup.py bdist_rpm
sudo rpm -i dist/pdf2md-0.1.0-1.noarch.rpm
```

### Arch Linux (Using pip)
```bash
pip install .
# Or create PKGBUILD manually for AUR
```

## Project Files Explained

- **setup.py** - Package metadata and installation (compatible with older Python versions)
- **pyproject.toml** - Modern Python project configuration
- **Makefile** - Build automation targets
- **pdf2md/cli.py** - Command-line interface (Click framework)
- **pdf2md/converter.py** - Core PDF to Markdown conversion logic
- **tests/** - Unit tests using pytest

## Key Libraries Used

- **Click** - CLI framework
- **PyMuPDF (fitz)** - PDF parsing and extraction
- **PyPDF2** - Alternative PDF library
- **Pillow** - Image handling
- **pytest** - Testing framework

## Python Version Support

Tested with Python 3.7 through 3.11

## Getting Help

- `pdf2md --help` - Show command help
- `make help` - Show Makefile targets
- See CONTRIBUTING.md for development guide
- See README.md for full documentation
