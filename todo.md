# Todo

- [ ] **Pin `external/PrimeStruct` Submodule in `ljus` after Pushing `PrimeStruct` `master`**
  - Push `/Users/chrgre01/src/PrimeStruct` `master` (`13a7a58df`) to `origin/master` and add `external/PrimeStruct` submodule to `ljus` so fresh `git clone --recurse-submodules` works out of the box.

- [ ] **Custom Ljus-Rendered `Ljus.icns` App Icon & GitHub Visual Showcase Gallery**
  - Render a `1024×1024` dispersive prism & spectral rainbow icon using `ljus` itself, package `macos/Ljus.icns` via `iconutil`, and wire `CFBundleIconFile` in `macos/Info.plist` + `tools/bundle.sh`.
  - Generate compact showcase images under `docs/gallery/` (`spectral_atelier.png`, `newton_prism.png`, `bokeh_hdri.png`, `ljus_studio_ui.png`) and embed them in `README.md`.

- [ ] **Live File-Watch Sync, AOV Channel Switcher & Click-to-Edit Material Inspector in `Ljus.app`**
  - Add `/std/ui/native` folder-watch live reload for the opened `.ljus` scene file (preserving studio camera/DoF/quality overrides when Heuristics re-exports via `Cmd+Alt+R`).
  - Add an AOV viewport selector (`Beauty`, `Caustics`, `Albedo`, `Normal`, `Depth`, `Variance`) in `Ljus.app`.
  - Add viewport click-picking (`cwbvh_tlas_intersect`) and a live **Selected Material** Inspector card (`baseColor` swatches, `metalness`, `roughness`, `glassPreset`, `thinFilmWeight`/`thinFilmThicknessNm`, `emission`) with headless + VM tests.

- [ ] **GPU 2D UV Texture Atlas (Albedo, Roughness & Normal Maps) + Heuristics Bridge**
  - Add `Texture2D` storage to `RenderScene`, pack into flat GPU `texF32` + `texMetaI32` atlas buffers in `GpuScene`, and sample bilinearly wrapped UV albedo, roughness, and tangent-space normal maps inside Metal `[compute]` kernels (`cpu_fallbacks=0`) with `.ljus` v1 JSON serialization and VM + Metal GPU unit tests.
