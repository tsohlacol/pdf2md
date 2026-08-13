# CONTRIBUTING TO PDF2MD

## Setup Development Environment

1. Clone the repository:
```bash
git clone <repository-url>
cd pdf2md
```

2. Create a virtual environment:
```bash
python3 -m venv venv
source venv/bin/activate
```

3. Install in development mode:
```bash
make install-dev
```

## AI Skill Integration

To register pdf2md as a global skill for Copilot and Claude:

```bash
make install-skill
```

This:
- Installs the package as a command-line tool
- Registers the skill definition globally
- Makes it available in all repositories
- Works with GitHub Copilot and Claude CLI

The skill registration directory: `~/.config/copilot/skills/`

## Development Workflow

### Running Tests
```bash
make test           # Run all tests with coverage
pytest tests/       # Run specific tests
```

### Code Quality
```bash
make lint          # Check code quality
make format        # Auto-format code
```

### Building Distribution
```bash
make build         # Build wheel and sdist
make dist          # Show contents of dist/
```

## Project Structure

```
pdf2md/
├── Makefile              # Build automation
├── setup.py             # Package metadata and installation
├── pyproject.toml       # Modern Python project config
├── README.md            # User documentation
├── LICENSE              # MIT License
├── MANIFEST.in          # Distribution includes
├── .gitignore           # Git configuration
│
├── pdf2md/              # Main package
│   ├── __init__.py      # Package initialization
│   ├── cli.py           # Command-line interface
│   └── converter.py     # Core conversion logic
│
└── tests/               # Test suite
    ├── __init__.py
    └── test_converter.py
```

## Adding New Features

1. Create a new branch for your feature
2. Make code changes in `pdf2md/`
3. Write tests in `tests/`
4. Run `make lint` and `make format`
5. Run `make test` to verify
6. Commit with a descriptive message

## Distribution

The project supports multiple distribution formats:

### Wheel Distribution (Recommended)
```bash
make build
pip install dist/pdf2md-0.1.0-py3-none-any.whl
```

### System Packages

#### Debian/Ubuntu
```bash
python3 setup.py bdist_deb
sudo dpkg -i dist/pdf2md_0.1.0-1_all.deb
```

#### Red Hat/Fedora
```bash
python3 setup.py bdist_rpm
sudo rpm -i dist/pdf2md-0.1.0-1.noarch.rpm
```

#### Universal (using fpm)
```bash
pip install fpm
fpm -s python -t deb pdf2md
```
