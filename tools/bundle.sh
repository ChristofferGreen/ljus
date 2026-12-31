#!/bin/sh
# Wraps out/appkit/ljus (and optional out/cli/ljus) in out/Ljus.app with macos/Info.plist.
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd)
APP="$ROOT/out/Ljus.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$ROOT/out/appkit/ljus" "$APP/Contents/MacOS/ljus"
if [ -f "$ROOT/out/cli/ljus" ]; then
  cp "$ROOT/out/cli/ljus" "$APP/Contents/MacOS/ljus-cli"
  chmod +x "$APP/Contents/MacOS/ljus-cli"
fi
cp "$ROOT/macos/Info.plist" "$APP/Contents/Info.plist"
if [ -f "$ROOT/macos/Ljus.icns" ]; then
  cp "$ROOT/macos/Ljus.icns" "$APP/Contents/Resources/Ljus.icns"
fi
chmod +x "$APP/Contents/MacOS/ljus"
codesign --force --sign - "$APP" 2>/dev/null || true
echo "$APP"
