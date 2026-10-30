VENV := venv
VENV_PYTHON := $(VENV)/bin/python3
VENV_PIP := $(VENV)/bin/pip

# Detect if we're using system pip or venv
_PYTHON := $(shell if [ -x "venv/bin/python3" ] && venv/bin/python3 -c "import pip" 2>/dev/null; then echo "venv/bin/python3"; else echo "python3"; fi)
_PIP := $(shell if [ -x "venv/bin/pip" ] && venv/bin/pip --version >/dev/null 2>&1; then echo "venv/bin/pip"; else echo "pip3"; fi)

.PHONY: brew-formula brew-local help _ensure_venv _ensure_dev_env install install-dev install-skill test lint format clean uninstall build dist clean-venv sast sast-setup sca sca-setup sca-report update

# Ensure virtual environment exists and is properly initialized
_ensure_venv:
	@if [ ! -f "$(VENV_PIP)" ]; then \
		echo "Setting up Python environment..."; \
		rm -rf $(VENV) 2>/dev/null || true; \
		if python3 -m venv $(VENV) --upgrade-deps 2>/dev/null; then \
			echo "✓ Virtual environment created"; \
		else \
			echo "⚠️  venv unavailable, using system Python"; \
			mkdir -p $(VENV)/bin; \
		fi; \
	fi

# Ensure development environment (install dev dependencies)
_ensure_dev_env: _ensure_venv
	@if ! $(_PYTHON) -c "import pytest" 2>/dev/null; then \
		echo "Installing development dependencies..."; \
		$(_PIP) install -q -e ".[dev]" || $(_PIP) install -q --break-system-packages -e ".[dev]"; \
		echo "✓ Development dependencies installed"; \
	fi

help:
	@echo "pdf2md - PDF to Markdown Converter"
	@echo ""
	@echo "Just type 'make <target>' - venv is automatic!"
	@echo ""
	@echo "Installation:"
	@echo "  make install       Install package in production mode"
	@echo "  make install-dev   Install package with development dependencies"
	@echo "  make install-skill Install as AI skill for Copilot & Claude (global)"
	@echo ""
	@echo "Development:"
	@echo "  make test          Run tests with pytest"
	@echo "  make lint          Run code quality checks (flake8, mypy)"
	@echo "  make format        Auto-format code with black"
	@echo ""
	@echo "Security Scanning:"
	@echo "  make sast-setup    Setup SAST scanning (Bandit)"
	@echo "  make sast          Execute SAST scan (output: bandit-report-<datetime>.txt)"
	@echo "  make sca-setup     Setup SCA scanning (pip-audit)"
	@echo "  make sca           Execute SCA scan (human-readable output)"
	@echo "  make sca-report    Execute SCA scan with JSON output"
	@echo ""
	@echo "Distribution:"
	@echo "  make build         Build distribution packages"
	@echo "  make dist          Create distribution (wheel and sdist)"
	@echo ""
	@echo "Cleanup:"
	@echo "  make clean         Remove build artifacts and cache files"
	@echo "  make uninstall     Uninstall package and remove all artifacts"
	@echo "  make clean-venv    Remove virtual environment"
	@echo ""
	@echo "Note: Virtual environment is automatic - just run 'make' commands!"

install: _ensure_venv
	$(_PIP) install -q . || $(_PIP) install -q --break-system-packages .
	@echo "✓ Installation complete"

install-dev: _ensure_venv
	$(_PIP) install -q -e ".[dev]" || $(_PIP) install -q --break-system-packages -e ".[dev]"
	@echo "✓ Development installation complete"


install-skill: _ensure_venv
	$(_PIP) install -q . || $(_PIP) install -q --break-system-packages .
	@echo "Installing pdf2md as a global AI skill..."
	@bash scripts/install-skill.sh
	@echo ""
	@echo "✓ Skill installation complete!"
	@echo ""
	@echo "The skill will be available in:"
	@echo "  • GitHub Copilot (any repository)"
	@echo "  • Claude CLI (if installed)"
	@echo ""
	@echo "Usage: /pdf2md <document.pdf> [options]"

test: _ensure_dev_env
	$(_PYTHON) -m pytest tests/ -v --cov=pdf2md

lint: _ensure_dev_env
	$(_PYTHON) -m flake8 pdf2md/ tests/
	$(_PYTHON) -m mypy pdf2md/

# https://bandit.readthedocs.io/en/latest/start.html
sast-setup:
	$(_PYTHON) -m venv bandit-env
	bandit-env/bin/pip3 install bandit[toml,sarif,baseline]


sast: sast-setup
	bandit-env/bin/bandit -f txt -o bandit-report-$(shell date +%Y-%m-%d--%H-%M-%S).txt -r pdf2md tests --exclude "bandit-env,venv,.venv,build,dist" -ll


# https://github.com/pypa/pip-audit
sca-setup:
	$(_PYTHON) -m venv sca-env
	sca-env/bin/pip install -q pip-audit
	sca-env/bin/pip install -q -e . --no-deps 2>/dev/null || true


sca: sca-setup
	@echo "Running SCA scan with pip-audit..."
	@sca-env/bin/pip-audit --skip-editable || true
	@echo ""
	@echo "For JSON report output, use: make sca-report"

sca-report: sca-setup
	sca-env/bin/pip-audit --skip-editable -f json -o sca-report-$(shell date +%Y-%m-%d--%H-%M-%S).json
	@echo "✓ JSON report saved: sca-report-*.json"


format: _ensure_dev_env
	$(_PYTHON) -m black pdf2md/ tests/
	@echo "✓ Code formatting complete"

clean:
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
	find . -type d -name "*.egg-info" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name ".pytest_cache" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name ".mypy_cache" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name "dist" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name "build" -exec rm -rf {} + 2>/dev/null || true
	@echo "✓ Cleanup complete"

uninstall: clean _ensure_venv
	$(_PIP) uninstall -y pdf2md 2>/dev/null || true
	@echo "✓ Uninstall complete"

build: clean _ensure_venv
	$(_PIP) install -q --upgrade build setuptools wheel || $(_PIP) install -q --break-system-packages --upgrade build setuptools wheel
	$(_PYTHON) -m build
	@echo "✓ Build complete"

dist: build
	@echo "Distribution built successfully in dist/"
	@ls -lh dist/

clean-venv:
	rm -rf $(VENV)
	@echo "✓ Virtual environment removed"


update:
	@test -d venv       && venv/bin/pip       install --upgrade pip  || true
	@test -d sca-env    && sca-env/bin/pip    install --upgrade pip  || true
	@test -d bandit-env && bandit-env/bin/pip install --upgrade pip  || true

# Homebrew (run on a Mac): fill in the formula url/sha256 after pushing tag vX.Y.Z
brew-formula:
	./scripts/update-formula.sh

# Install straight from the local formula, building from HEAD
brew-local:
	brew install --build-from-source --HEAD ./Formula/pdf2md.rb
