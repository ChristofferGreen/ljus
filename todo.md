# Todo

- **Milestone 2 — GPU Compute Buoyant-Parcel + Multi-Step Curl-Advected + 5-Octave 3D Worley Cloud Baker:**
  - Implement Metal `[compute]` 3D Cloud Volume Baker (`src/render/gpu_cloud_baker.prime`) generating high-res (`256×160×256` sparse `8³` brick) clouds via buoyant thermal parcel clustering above flat LCL, multi-step divergence-free 3D curl advection (rolled Kelvin-Helmholtz overhangs & wind shear), and 5-octave true 3D Worley cauliflower sculpting.
  - Iterate isolated full-frame hero cloud portraits side-by-side against `wdas_cloud` and Kallweit Fig. 1 until genuinely photographic.

- **Milestone 3 — BVH-Instanced Multi-Cloud Skyscape, Coupled Kulla–Fajardo Crepuscular God-Rays & Node UI Integration:**
  - Instance 4–6 distinct baked/VDB sparse-brick cloud volumes across a `60 km` curved-Earth sky dome with varied transforms/scales + sub-voxel micro-wisp detail.
  - Implement coupled Kulla–Fajardo (2012) stratified/equi-angular Mie + Rayleigh + Ozone crepuscular god-ray integration through broken cloud-deck apertures.
  - Wire `VdbCloudAsset` / `CloudSimVolume` nodes cleanly into `Ljus.app`, `.ljus` v1 serialization, and `Heuristics`.
