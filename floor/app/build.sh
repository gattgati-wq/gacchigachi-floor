#!/bin/sh
# 各Macでビルドする（Command Line Tools の swiftc を使う）
set -eu
cd "$(dirname "$0")"
APP=build/Floor.app
mkdir -p "$APP/Contents/MacOS"
swiftc -O -target arm64-apple-macos13 main.swift -o "$APP/Contents/MacOS/Floor"
cat > "$APP/Contents/Info.plist" <<'P'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleExecutable</key><string>Floor</string>
<key>CFBundleIdentifier</key><string>com.gacchigachi.floor-app</string>
<key>CFBundleName</key><string>フロア</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.1</string>
<key>LSMinimumSystemVersion</key><string>15.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
P
codesign --force -s - "$APP"
echo "OK: $PWD/$APP"
