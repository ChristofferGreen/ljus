#!/bin/sh
# Builds Ljus.app (AppKit + Metal) and the standalone ljus CLI, bundles Ljus.app,
# installs Ljus.app into ~/Applications (or $1), and symlinks/copies ljus CLI to ~/.local/bin/ljus.
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd)
. "$ROOT/tools/primestruct_env.sh"
DEST=${1:-$HOME/Applications}
cd "$ROOT"

ensure_primestruct_built

if [ "${RELEASE:-0}" = "1" ]; then
  "$PRIMEC" build . --release --option backend=appkit
elif [ -n "$OPT" ]; then
  "$PRIMEC" build . --option backend=appkit --option opt="$OPT"
else
  "$PRIMEC" build . --option backend=appkit
fi

OS_POSIX_CPP="${PRIMESTRUCT_STDLIB:-$PS_DIR/stdlib}/std/os/os_posix.cpp"
mkdir -p "$ROOT/out/cli"
"$PRIMEC" --emit=optexe -O2 src/cli_main.prime -o out/cli/ljus --link-arg "$OS_POSIX_CPP"

tools/bundle.sh > /dev/null

mkdir -p "$DEST"
rm -rf "$DEST/.Ljus.app.new"
ditto "$ROOT/out/Ljus.app" "$DEST/.Ljus.app.new"
rm -rf "$DEST/Ljus.app"
mv "$DEST/.Ljus.app.new" "$DEST/Ljus.app"
touch "$DEST/Ljus.app"
REGISTER=/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister
[ -x "$REGISTER" ] && "$REGISTER" -f "$DEST/Ljus.app" 2>/dev/null || true
echo "installed $DEST/Ljus.app"

BIN_DIR="$HOME/.local/bin"
if mkdir -p "$BIN_DIR" 2>/dev/null && [ -w "$BIN_DIR" ]; then
  cp "$ROOT/out/cli/ljus" "$BIN_DIR/ljus"
  chmod +x "$BIN_DIR/ljus"
  echo "installed $BIN_DIR/ljus"
fi
