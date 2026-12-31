#!/bin/sh
# Shared PrimeStruct toolchain discovery and bootstrap helper for Ljus scripts.
# Source this file after setting ROOT (or it infers ROOT from its own directory).
#
# Exports:
#   PS_DIR   - path to PrimeStruct checkout
#   BUILD    - path to PrimeStruct CMake build directory
#   PRIMEC   - path to primec executable
#   PRIMESTRUCT_STDLIB - only exported when explicitly set or when $PRIMEC lacks a sibling stdlib

if [ -z "$ROOT" ]; then
  ROOT=$(cd "$(dirname "$0")/.." && pwd)
fi

_resolve_primestruct() {
  if [ -n "$PRIMESTRUCT" ]; then
    PS_DIR="$PRIMESTRUCT"
  elif [ -x "$ROOT/external/PrimeStruct/build-release/primec" ]; then
    PS_DIR="$ROOT/external/PrimeStruct"
  elif [ -x "$ROOT/../PrimeStruct/build-release/primec" ]; then
    PS_DIR=$(cd "$ROOT/../PrimeStruct" && pwd)
  elif [ -x "$ROOT/../../PrimeStruct/build-release/primec" ]; then
    PS_DIR=$(cd "$ROOT/../../PrimeStruct" && pwd)
  else
    _ps_on_path=$(command -v primec 2>/dev/null || true)
    if [ -n "$_ps_on_path" ]; then
      _ps_bin_dir=$(cd "$(dirname "$_ps_on_path")" && pwd)
      BUILD="${PRIMESTRUCT_BUILD:-$_ps_bin_dir}"
      PS_DIR=$(cd "$_ps_bin_dir/.." && pwd)
      PRIMEC="$_ps_on_path"
      return
    fi
    PS_DIR="$ROOT/external/PrimeStruct"
  fi
  BUILD="${PRIMESTRUCT_BUILD:-$PS_DIR/build-release}"
  PRIMEC="$BUILD/primec"
}

_check_primestruct_pin() {
  [ -d "$PS_DIR/.git" ] || [ -f "$PS_DIR/.git" ] || return 0
  command -v git >/dev/null 2>&1 || return 0
  _pinned=$(git -C "$ROOT" ls-tree HEAD external/PrimeStruct 2>/dev/null | awk '{print $3}')
  _actual=$(git -C "$PS_DIR" rev-parse HEAD 2>/dev/null || true)
  if [ -n "$_pinned" ] && [ -n "$_actual" ] && [ "$_pinned" != "$_actual" ]; then
    _pinned_short=$(printf '%.9s' "$_pinned")
    _actual_short=$(printf '%.9s' "$_actual")
    echo "warning: PrimeStruct at $PS_DIR ($_actual_short) differs from pinned external/PrimeStruct ($_pinned_short)" >&2
  fi
}

ensure_primestruct_built() {
  _missing=0
  [ -x "$PRIMEC" ] || _missing=1
  for _lib in \
    libprimec_gfx_metal_lib.a \
    libprimec_ui_appkit_lib.a \
    libprimec_gfx_headless_lib.a \
    libprimec_ui_headless_lib.a \
    libprimec_ui_highlight_lib.a
  do
    if [ ! -f "$BUILD/$_lib" ]; then
      _missing=1
      break
    fi
  done

  if [ "$_missing" -eq 1 ]; then
    echo "Building PrimeStruct targets in $BUILD ..."
    [ -f "$BUILD/build.ninja" ] || cmake -S "$PS_DIR" -B "$BUILD" -G Ninja -DCMAKE_BUILD_TYPE=Release
    cmake --build "$BUILD" --target \
      primec \
      primec_gfx_metal_lib \
      primec_ui_appkit_lib \
      primec_gfx_headless_lib \
      primec_ui_headless_lib \
      primec_ui_highlight_lib
  fi
}

_resolve_primestruct
_check_primestruct_pin

# primec self-locates stdlib next to the executable; only set PRIMESTRUCT_STDLIB as fallback.
if [ -z "$PRIMESTRUCT_STDLIB" ] && [ ! -d "$BUILD/../stdlib" ] && [ -d "$PS_DIR/stdlib" ]; then
  export PRIMESTRUCT_STDLIB="$PS_DIR/stdlib"
fi
