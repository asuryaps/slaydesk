#!/bin/bash
set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
chmod +x "$REPO_DIR/slaydesk.sh"

if [ -d "/opt/homebrew/bin" ] && [ -w "/opt/homebrew/bin" ]; then
  BIN_DIR="/opt/homebrew/bin"
else
  BIN_DIR="/usr/local/bin"
fi

ln -sf "$REPO_DIR/slaydesk.sh" "$BIN_DIR/slaydesk"
echo "Installed! Ab kahin se bhi terminal mein 'slaydesk' run kar sakte ho."
