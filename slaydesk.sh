#!/bin/bash
set -e

SCRIPT_PATH="$(realpath "$0" 2>/dev/null || readlink -f "$0" 2>/dev/null || echo "$0")"
SCRIPT_DIR="$(cd "$(dirname "$SCRIPT_PATH")" && pwd)"
cd "$SCRIPT_DIR" || exit 1

for cmd in cargo swiftc; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "Error: '$cmd' is not installed."
    exit 1
  fi
done

APP_DIR="$SCRIPT_DIR/slaydesk.app"
mkdir -p "$APP_DIR/Contents/MacOS"

echo "Building Rust core..."
cargo build --release
cp target/release/slaydesk "$APP_DIR/Contents/MacOS/slaydesk-core"

echo "Building Swift app..."
swiftc src/App.swift -o "$APP_DIR/Contents/MacOS/slaydesk"

echo "Done! Launch with: open slaydesk.app"
