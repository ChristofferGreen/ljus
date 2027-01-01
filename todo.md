# Todo

- **Stage 1 — Cloud Anatomy, 5 Meteorological Archetypes & Sub-Voxel Micro-Detail:**
  - Upgrade `src/render/gpu_cloud_baker.prime` to a Kolmogorov $k^{-5/3}$ hierarchical Worley cauliflower cascade (eliminating sponge/foam pockmarks and backlit Swiss-cheese holes), flow-aligned curl advection, and detached *fractus* wisps/scud.
  - Implement 5 distinct cloud archetypes (`0=cumulus congestus`, `1=humilis/fractus`, `2=cumulonimbus anvil`, `3=stratocumulus deck/roll`, `4=fibrous cirrus`).
  - Add dual-scale `64³` tileable sub-voxel micro-skin detail (`0.01 < rho < 0.45`) in `gpu_sparse_vol.prime` / `gpu_cloud_skyscape.prime` for `1–3 m` close-range filament sharpness.
  - Verify hero front-lit & backlit portraits side-by-side against Disney `wdas_cloud` (zero sponge holes, crisp cauliflower hierarchy).

- **Stage 2 — GPU Cloud Instance BVH & `0.5–100 km` Curved-Earth Mesoscale Skyscape:**
  - Build a flat GPU Instance BVH (`src/render/cloud_bvh.prime`) over 150–300 instanced sparse-brick clouds (replacing the `O(N)` 16-instance loop).
  - Synthesize realistic curved-Earth (`R = 6360 km`) mesoscale convective cloud streets, frontal bands, overhead cropping clouds, receding `100 km` horizon decks, and high-altitude `10 km` cirrus streaks across all 5 archetypes.

- **Stage 3 — Exact Hillaire (2020) Spherical LUTs, Trilinear God-Rays & Feature-Guided Denoising:**
  - Implement precomputed Metal `[compute]` Hillaire (2020) Transmittance (`256×64`), Multi-Scattering (`32×32`), and Sky-View (`192×108`) LUTs (`src/render/gpu_hillaire_luts.prime`).
  - Upgrade Sun NEE & crepuscular god-ray shadow sampling to trilinear brick interpolation through realistic broken *stratocumulus* ceilings.
  - Upgrade denoising to split direct/multi-scatter feature-guided A-trous filtering using `(transmittance, meanCloudDepth)`.

- **Stage 4 — Unify into `gpu_wavefront.prime`, `Ljus.app` & `Heuristics`:**
  - Integrate the Sparse-Brick Cloud Instance BVH + Hillaire LUTs into Ljus's main GPU wavefront path tracer (`gpu_wavefront.prime`, `gpu_denoiser.prime`) so 3D terrain, ocean water, glass, and metals receive real dappled cloud shadows, accurate reflections, and sky+cloud GI.
  - Expose all 5 archetypes & `.nvdb` assets cleanly in `Ljus.app` and sync `Heuristics`.

- **Stage 5 — `1920×1080` Photographic Benchmark Suite & Final Install:**
  - Render and visually verify 4 canonical `1920×1080` photographic sky scenes (cumulus streets over landscape/water, broken stratocumulus crepuscular rays over water, golden-hour cumulonimbus anvil, hero close-up cumulus portrait), pass full `./tools/check.sh`, push, sync, and install.
