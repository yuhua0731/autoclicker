#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
APP_VERSION="${APP_VERSION:-1.1.0}"
BUILD_NUMBER="${BUILD_NUMBER:-1}"
APP="$ROOT_DIR/dist/AutoClicker.app"
CONTENTS="$APP/Contents"
MACOS="$CONTENTS/MacOS"
RESOURCES="$CONTENTS/Resources"
ICON_SOURCE="$ROOT_DIR/Resources/Generated/app-icon-clock-pointer-dimensional-final.png"
ICONSET="$ROOT_DIR/Resources/AppIcon.iconset"
swift build -c release --package-path "$ROOT_DIR"
BIN_DIR="$(swift build -c release --package-path "$ROOT_DIR" --show-bin-path)"

rm -rf "$APP"
rm -rf "$ICONSET"
mkdir -p "$ICONSET"
for size in 16 32 128 256 512; do
  sips -s format png -z "$size" "$size" "$ICON_SOURCE" --out "$ICONSET/icon_${size}x${size}.png" >/dev/null
  retina=$((size * 2))
  sips -s format png -z "$retina" "$retina" "$ICON_SOURCE" --out "$ICONSET/icon_${size}x${size}@2x.png" >/dev/null
done
python3 "$ROOT_DIR/scripts/make_icns.py" "$ICONSET" "$ROOT_DIR/Resources/AppIcon.icns"

mkdir -p "$MACOS" "$RESOURCES"
cp "$BIN_DIR/AutoClicker" "$MACOS/AutoClicker"
cp "$ROOT_DIR/Resources/AppIcon.icns" "$RESOURCES/AppIcon.icns"

cat > "$CONTENTS/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleExecutable</key>
  <string>AutoClicker</string>
  <key>CFBundleIdentifier</key>
  <string>com.local.autoclicker</string>
  <key>CFBundleName</key>
  <string>AutoClicker</string>
  <key>CFBundleDisplayName</key>
  <string>AutoClicker</string>
  <key>CFBundleIconFile</key>
  <string>AppIcon.icns</string>
  <key>CFBundleIconName</key>
  <string>AppIcon</string>
  <key>CFBundlePackageType</key>
  <string>APPL</string>
  <key>CFBundleShortVersionString</key>
  <string>$APP_VERSION</string>
  <key>CFBundleVersion</key>
  <string>$BUILD_NUMBER</string>
  <key>LSMinimumSystemVersion</key>
  <string>13.0</string>
  <key>NSHighResolutionCapable</key>
  <true/>
</dict>
</plist>
PLIST

printf 'APPL????' > "$CONTENTS/PkgInfo"

codesign --force --deep --sign - "$APP"
touch "$APP"
echo "$APP"
