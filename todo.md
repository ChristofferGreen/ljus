# Todo

- [ ] **Unified GPU Texture Atlas & Pure-PrimeStruct PNG Disk Decoder (`src/io/png_decode.prime`, `src/render/gpu_*`)**
  - Implement a pure-PrimeStruct PNG decoder (`src/io/png_decode.prime` supporting 8-bit RGB/RGBA/Grayscale PNGs with stored and fixed/dynamic Huffman DEFLATE blocks + all 5 PNG scanline filters: None, Sub, Up, Average, Paeth) and wire `texture2d_from_png_bytes` / `texture2d_from_file` in `src/render/gpu_textures.prime`.
  - Unify `gpu_shader_eval.prime` (`SHADER_OP_IMAGE_TEX`) and `gpu_textures.prime` onto the single canonical `RenderScene.textures` -> `GpuScene.texF32`/`texMetaI32` atlas (eliminating duplicate texture packing) with VM + Metal GPU unit tests (`cpu_fallbacks=0`).

- [ ] **`.ljus` v1 Shader Graph Serialization & Heuristics Dockable Shader Editor Live Sync**
  - Serialize and deserialize `RenderScene.shaderPrograms` (SSA ops, consts, per-material shader bindings) in `src/io/ljus_scene.prime` so procedural shader graphs authored in Heuristics' Shader Editor round-trip cleanly through `.ljus` and render live on the Metal GPU in `Ljus.app` and `ljus` CLI.

- [ ] **GPU Random-Walk Subsurface Scattering (SSS) & Bounded Heterogeneous Volumes (`src/render/*`)**
  - Implement unbiased random-walk volumetric SSS (`subsurfaceWeight`, `subsurfaceColor`, `subsurfaceRadiusScale`) and bounded 3D fBM heterogeneous delta-tracking volumes (`VolumeBox` with Henyey-Greenstein phase function) inside the Metal 3.0 `[compute]` wavefront (`cpu_fallbacks=0`), serialize `VolumeBox` in `.ljus`, add the `"jade-volumetric"` showcase preset, and cover with VM + Metal GPU unit tests.

- [ ] **Ljus GitHub Actions macOS CI Workflow & Documentation Refresh (`.github/workflows/ci.yml`, `README.md`)**
  - Add a macOS Apple Silicon CI workflow running VM unit tests and build checks, update `README.md`, run full `./tools/check.sh`, push `ljus` `master`, and install `-O2` `~/Applications/Ljus.app` + `~/.local/bin/ljus`.
