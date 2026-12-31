#!/bin/sh
# Builds Ljus headless UI & Metal CLI, writes showcase SVG+PNG UI snapshots and GPU renders to out/renders.
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd)
. "$ROOT/tools/primestruct_env.sh"
cd "$ROOT"

if ! command -v rsvg-convert >/dev/null 2>&1; then
  echo "error: rsvg-convert not found on PATH. Install it with: brew install librsvg" >&2
  exit 1
fi

"$PRIMEC" build . --option backend=headless
OS_POSIX_CPP="${PRIMESTRUCT_STDLIB:-$PS_DIR/stdlib}/std/os/os_posix.cpp"
mkdir -p out/cli
"$PRIMEC" --emit=optexe -O2 src/cli_main.prime -o out/cli/ljus --link-arg "$OS_POSIX_CPP"

rm -rf out/renders out/render-data
mkdir -p out/renders out/render-data out/renders/gpu

# Headless Studio UI snapshots (action codes from src/app/studio_state.prime):
#   10 = modeShaded, 11 = modeRaytraced, 12 = toggleRegion, 16 = stepRender,
#   21 = presetNewtonPrism, 22 = presetBokehHdri
SCRIPT="command:10;snap:01-studio-atelier-shaded"
SCRIPT="$SCRIPT;command:11;command:16;command:16;command:16;command:16;snap:02-studio-atelier-raytraced"
SCRIPT="$SCRIPT;command:21;command:16;command:16;command:16;command:16;snap:03-studio-newton-prism"
SCRIPT="$SCRIPT;command:22;command:10;command:12;command:16;command:16;snap:04-studio-bokeh-region"
SCRIPT="$SCRIPT;quit"

PS_UI_DATA_DIR="$ROOT/out/render-data" PS_UI_CANVAS_SNAPSHOTS="$ROOT/out/renders" \
  PS_UI_CANVAS_SCRIPT="$SCRIPT" ./out/headless/ljus

for svg in out/renders/*.svg; do
  [ -f "$svg" ] || continue
  rsvg-convert --zoom 2 -o "${svg%.svg}.png" "$svg"
done

# Metal GPU CLI showcase renders
./out/cli/ljus --preset atelier --width 480 --height 300 --spp 24 --beam-photons 350000 --area-photons 120000 \
  --out out/renders/gpu/01-atelier.png
./out/cli/ljus --preset newton-prism --width 480 --height 300 --spp 24 --beam-photons 350000 --area-photons 120000 \
  --out out/renders/gpu/02-newton-prism.png
./out/cli/ljus --preset bokeh-hdri --width 480 --height 300 --spp 24 --area-photons 120000 \
  --out out/renders/gpu/03-bokeh-hdri.png

ls -la out/renders out/renders/gpu
