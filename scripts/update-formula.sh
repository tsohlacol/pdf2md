#!/usr/bin/env bash
# Point Formula/pdf2md.rb at the GitHub tag tarball for the current version
# and fill in its sha256. Requires the tag (vX.Y.Z) to be pushed already.
set -euo pipefail
cd "$(dirname "$0")/.."
version=$(sed -n 's/^__version__ = "\(.*\)"/\1/p' pdf2md/__init__.py)
url="https://github.com/tsohlacol/pdf2md/archive/refs/tags/v${version}.tar.gz"
sha=$(curl -fsSL "$url" | shasum -a 256 | cut -d' ' -f1)
sed -i.bak -E \
  -e "s|^  url \".*\"|  url \"${url}\"|" \
  -e "s|^  sha256 \"[^\"]*\".*|  sha256 \"${sha}\"|" Formula/pdf2md.rb
rm -f Formula/pdf2md.rb.bak
echo "Formula updated: v${version} sha256 ${sha}"
