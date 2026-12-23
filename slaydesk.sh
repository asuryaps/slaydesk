#!/bin/bash
set -e

APP_DIR="slaydesk.app"
mkdir -p "$APP_DIR/Contents/MacOS"

cargo build --release
cp target/release/slaydesk "$APP_DIR/Contents/MacOS/slaydesk-core"

swiftc src/App.swift -o "$APP_DIR/Contents/MacOS/slaydesk"

cat <<EOF > "$APP_DIR/Contents/Info.plist"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>slaydesk</string>
    <key>CFBundleIdentifier</key>
    <string>com.slaydesk.app</string>
    <key>CFBundleName</key>
    <string>slaydesk</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>LSUIElement</key>
    <true/>
</dict>
</plist>
EOF

echo "Done! Launch with: open slaydesk.app"
