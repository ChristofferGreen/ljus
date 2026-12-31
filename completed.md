# Completed

<!-- Entry format: - YYYY-MM-DD (`<sha>`) — <one-line summary> -->
- 2026-12-31 (`53a89fe`) — Extract zero-dependency pure-PrimeStruct Ljus spectral/GPU rendering engine (43 modules across `src/math/`, `src/io/`, `src/render/`), `.ljus` v1 JSON scene serializer/deserializer, Wavefront `.obj` triangle loader, 7 studio showcase presets, and 28/28 VM + Metal GPU unit tests (`cpu_fallbacks=0`)
- 2026-12-31 (`f301ef9`) — Implement standalone `ljus` Metal GPU CLI renderer (`src/cli_main.prime`) and `Ljus.app` dark-obsidian macOS studio GUI (`src/main.prime`, `src/app/*`, `src/gfx/*`, `make.prime`) with live progressive GPU raytracing, `Q` Render Region, optical bokeh/HDRI Inspector, `.ljus`/`.obj`/`.exr`/`.png` I/O, and 4-stage `./tools/check.sh` + `./tools/render.sh` + `./tools/install.sh` (`28/28` VM unit + `4/4` CLI/Metal integration + headless UI scenarios green, `cpu_fallbacks=0`)
- 2026-12-31 (`PrimeStruct 13a7a58df`) — Push PrimeStruct Metal 3.0 `[compute]`, M3 Hardware-RT, and 24 `/std/gpu/*` SFU math commits to `origin/master` and add `external/PrimeStruct` submodule to `ljus` for self-contained `git clone --recurse-submodules` builds
- 2026-12-31 (`3083186`) — Render custom `1024×1024` dispersive SF11 prism macOS app icon (`macos/Ljus.icns`, wired in `Info.plist` & `tools/bundle.sh`) and commit 4-image `docs/gallery/` showcase strip embedded in `README.md`
