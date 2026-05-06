#!/usr/bin/env bash
# Install pdf2md as a Copilot AI skill
# This script registers the pdf2md converter as a globally available skill
# for GitHub Copilot and Claude, regardless of which repository is being used.

set -e

SKILL_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/copilot/skills"
SKILL_NAME="pdf2md"

# Create skills directory if it doesn't exist
mkdir -p "$SKILL_DIR"

# Get the absolute path to the pdf2md package
PDF2MD_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Copy skill definition
echo "Installing $SKILL_NAME skill..."
cp "$PDF2MD_PATH/skill.yml" "$SKILL_DIR/$SKILL_NAME.yml"

# Create symbolic link to skill directory (optional, for future extensibility)
SKILL_PACKAGE_DIR="$SKILL_DIR/$SKILL_NAME"
if [ ! -d "$SKILL_PACKAGE_DIR" ]; then
    mkdir -p "$SKILL_PACKAGE_DIR"
fi

# Copy the CLI script
if command -v pdf2md &> /dev/null; then
    SKILL_CLI_PATH=$(command -v pdf2md)
    ln -sf "$SKILL_CLI_PATH" "$SKILL_PACKAGE_DIR/cli" 2>/dev/null || true
fi

# Register with Claude (if using Claude CLI)
if command -v claude &> /dev/null; then
    echo "Registering with Claude CLI..."
    claude config --skill "$SKILL_NAME" --enable 2>/dev/null || true
fi

# Create a manifest file for Copilot discovery
cat > "$SKILL_PACKAGE_DIR/manifest.json" << 'EOF'
{
  "name": "pdf2md",
  "displayName": "PDF to Markdown Converter",
  "version": "0.1.0",
  "description": "Convert PDF documents to Markdown format with structure and hierarchy preservation",
  "command": "pdf2md",
  "capabilities": [
    "pdf-conversion",
    "document-processing",
    "markdown-generation"
  ],
  "supportedFormats": ["pdf"],
  "outputFormat": "markdown",
  "globallyAvailable": true,
  "scopes": ["*"]
}
EOF

echo "✓ $SKILL_NAME skill installed to $SKILL_DIR"
echo "✓ Skill is now available globally in all repositories"
echo ""
echo "Usage in Copilot:"
echo "  /pdf2md document.pdf -o output.md"
echo ""
echo "To verify installation:"
echo "  ls -la $SKILL_DIR"
