# Todo

- **Milestone 1 — Sparse 3D Volume Brick Engine, VDB/Volume Loader & Similarity-Theory Unbiased MC Transport (Ground-Truth `wdas_cloud` Benchmark):**
  - Implement 2-level Sparse `8³` Volume Brick Grid (`src/render/sparse_volume.prime`) with coarse macro brick-index grid, packed `8×8×8` `f32` density bricks, exact per-brick `[min, max]` majorants, and pure-PrimeStruct sparse volume binary/OpenVDB loader.
  - Implement pure-scalar Metal `[compute]` 3D Amanatides–Woo DDA + tight per-brick local majorant Woodcock delta-tracking + ratio-tracking Sun NEE + unclamped bounce-0 Jendersie & d'Eon (2023) Mie MIS + Similarity-Theory multi-scattering ($\sigma_t^*$ on bounces `k >= 2`, up to 128 bounces, $\omega_0 = 0.999$) (`src/render/gpu_sparse_vol.prime`).
  - Benchmark isolated full-frame front-lit & backlit cloud portraits of Disney's open-source `wdas_cloud` directly against Kallweit et al. (2017) Fig. 1.

- **Milestone 2 — GPU Compute Buoyant-Parcel + Multi-Step Curl-Advected + 5-Octave 3D Worley Cloud Baker:**
  - Implement Metal `[compute]` 3D Cloud Volume Baker (`src/render/gpu_cloud_baker.prime`) generating high-res (`256×160×256` sparse `8³` brick) clouds via buoyant thermal parcel clustering above flat LCL, multi-step divergence-free 3D curl advection (rolled Kelvin-Helmholtz overhangs & wind shear), and 5-octave true 3D Worley cauliflower sculpting.
  - Iterate isolated full-frame hero cloud portraits side-by-side against `wdas_cloud` and Kallweit Fig. 1 until genuinely photographic.

- **Milestone 3 — BVH-Instanced Multi-Cloud Skyscape, Coupled Kulla–Fajardo Crepuscular God-Rays & Node UI Integration:**
  - Instance 4–6 distinct baked/VDB sparse-brick cloud volumes across a `60 km` curved-Earth sky dome with varied transforms/scales + sub-voxel micro-wisp detail.
  - Implement coupled Kulla–Fajardo (2012) stratified/equi-angular Mie + Rayleigh + Ozone crepuscular god-ray integration through broken cloud-deck apertures.
  - Wire `VdbCloudAsset` / `CloudSimVolume` nodes cleanly into `Ljus.app`, `.ljus` v1 serialization, and `Heuristics`.
