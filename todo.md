# Todo

- [ ] **GPU 2D UV Texture Atlas (Albedo, Roughness & Normal Maps) + Heuristics Bridge**
  - Add `Texture2D` storage to `RenderScene`, pack into flat GPU `texF32` + `texMetaI32` atlas buffers in `GpuScene`, and sample bilinearly wrapped UV albedo, roughness, and tangent-space normal maps inside Metal `[compute]` kernels (`cpu_fallbacks=0`) with `.ljus` v1 JSON serialization and VM + Metal GPU unit tests.
