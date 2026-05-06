# Virtual Environment Setup Guide

## Quick Start

```bash
# Step 1: Create virtual environment
make venv

# Step 2: Activate it
source venv/bin/activate

# Step 3: Install dependencies
make install-dev

# Step 4: Run tests
make test

# Step 5: When done, deactivate
deactivate
```

## What is a Virtual Environment?

A virtual environment is an isolated Python installation that:
- Doesn't require `sudo` or system-wide installation
- Can have its own packages and versions
- Won't interfere with system Python
- Can be easily deleted and recreated

## Why Use It?

Modern Debian/Ubuntu systems protect system Python from being modified
(PEP 668 - "externally-managed-environment"). This prevents breaking system
tools. Virtual environments bypass this protection safely.

## Common Commands

### Create
```bash
make venv
```

### Activate
```bash
source venv/bin/activate
```

### Install dependencies
```bash
make install-dev    # Inside activated venv
```

### Run tests
```bash
make test           # Inside activated venv
```

### Deactivate
```bash
deactivate
```

### Delete virtual environment
```bash
rm -rf venv
```

## Makefile Targets with venv

All targets automatically work with venv:

- `make install` - Works with or without venv
- `make install-dev` - Works with or without venv
- `make test` - Works with or without venv
- `make lint` - Works with or without venv
- `make format` - Works with or without venv
- `make build` - Works with or without venv

If `./venv` exists, it's used automatically.

## Troubleshooting

### "ensurepip is not available"

On Debian/Ubuntu, install required packages:

```bash
sudo apt-get install python3-venv python3-full
```

Then try again:
```bash
make venv
```

### "Permission denied" errors

Make sure the venv is activated:

```bash
source venv/bin/activate
```

Your prompt should change to show `(venv)` at the beginning.

### Check if venv is active

Look for `(venv)` in your prompt:

```bash
# Not activated (no prefix):
aaron@machine:~/pdf2md$

# Activated (with prefix):
(venv) aaron@machine:~/pdf2md$
```

## Directory Structure

After `make venv`:

```
pdf2md/
├── venv/                    # Virtual environment
│   ├── bin/                # Python executables
│   ├── lib/                # Installed packages
│   ├── include/            # C headers
│   └── pyvenv.cfg          # Configuration
├── pdf2md/                 # Source code
├── tests/                  # Tests
└── Makefile                # Build automation
```

## Tips

1. **Always activate before running make targets:**
   ```bash
   source venv/bin/activate
   make install-dev
   ```

2. **Easy cleanup:**
   ```bash
   rm -rf venv
   make venv
   ```

3. **Use it for all development:**
   ```bash
   make venv
   source venv/bin/activate
   # Now all make targets work
   make install-dev
   make test
   make lint
   make format
   ```

4. **Share venv settings in .gitignore:**
   - `venv/` is already in `.gitignore`
   - Don't commit the venv directory

## More Information

- [Python venv documentation](https://docs.python.org/3/tutorial/venv.html)
- [PEP 668 - externally-managed-environment](https://peps.python.org/pep-0668/)
