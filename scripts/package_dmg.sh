#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
APP_VERSION="${APP_VERSION:-1.1.0}"
APP="$ROOT_DIR/dist/AutoClicker.app"
DMG="$ROOT_DIR/dist/AutoClicker-$APP_VERSION.dmg"
STAGING="$ROOT_DIR/dist/dmg-staging"
VOLUME_NAME="AutoClicker $APP_VERSION"

"$ROOT_DIR/scripts/build_app.sh"

rm -rf "$STAGING" "$DMG"
mkdir -p "$STAGING"
cp -R "$APP" "$STAGING/AutoClicker.app"
ln -s /Applications "$STAGING/Applications"

hdiutil create \
  -volname "$VOLUME_NAME" \
  -srcfolder "$STAGING" \
  -ov \
  -format UDZO \
  "$DMG"

rm -rf "$STAGING"
echo "$DMG"
