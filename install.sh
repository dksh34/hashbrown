#!/usr/bin/env bash
set -e

INSTALL_DIR="$HOME/.local/bin"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE}")" && pwd)"

mkdir -p "$INSTALL_DIR"
chmod +x "$REPO_DIR/hashbrown"
ln -sf "$REPO_DIR/hashbrown" "$INSTALL_DIR/hashbrown"

echo "🥔 Hashbrown installed to $INSTALL_DIR/hashbrown!"
echo "You can now run 'hashbrown' from anywhere in your terminal."
