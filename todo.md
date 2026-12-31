# Todo

- [ ] **Live File-Watch Sync, AOV Channel Switcher & Click-to-Edit Material Inspector in `Ljus.app`**
  - Add `/std/ui/native` folder-watch live reload for the opened `.ljus` scene file (preserving studio camera/DoF/quality overrides when Heuristics re-exports via `Cmd+Alt+R`).
  - Add an AOV viewport selector (`Beauty`, `Caustics`, `Albedo`, `Normal`, `Depth`, `Variance`) in `Ljus.app`.
  - Add viewport click-picking (`cwbvh_tlas_intersect`) and a live **Selected Material** Inspector card (`baseColor` swatches, `metalness`, `roughness`, `glassPreset`, `thinFilmWeight`/`thinFilmThicknessNm`, `emission`) with headless + VM tests.

- [ ] **GPU 2D UV Texture Atlas (Albedo, Roughness & Normal Maps) + Heuristics Bridge**
  - Add `Texture2D` storage to `RenderScene`, pack into flat GPU `texF32` + `texMetaI32` atlas buffers in `GpuScene`, and sample bilinearly wrapped UV albedo, roughness, and tangent-space normal maps inside Metal `[compute]` kernels (`cpu_fallbacks=0`) with `.ljus` v1 JSON serialization and VM + Metal GPU unit tests.
