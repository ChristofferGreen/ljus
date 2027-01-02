# Todo

- **Stage 4 — Unify into `gpu_wavefront.prime`, `Ljus.app` & `Heuristics`:**
  - Integrate the Sparse-Brick Cloud Instance BVH + Hillaire LUTs into Ljus's main GPU wavefront path tracer (`gpu_wavefront.prime`, `gpu_denoiser.prime`) so 3D terrain, ocean water, glass, and metals receive real dappled cloud shadows, accurate reflections, and sky+cloud GI.
  - Expose all 5 archetypes & `.nvdb` assets cleanly in `Ljus.app` and sync `Heuristics`.

- **Stage 5 — `1920×1080` Photographic Benchmark Suite & Final Install:**
  - Render and visually verify 4 canonical `1920×1080` photographic sky scenes (cumulus streets over landscape/water, broken stratocumulus crepuscular rays over water, golden-hour cumulonimbus anvil, hero close-up cumulus portrait), pass full `./tools/check.sh`, push, sync, and install.
