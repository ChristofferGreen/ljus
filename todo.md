# Todo

- [ ] **GPU Random-Walk Subsurface Scattering (SSS) & Bounded Heterogeneous Volumes (`src/render/*`)**
  - Implement unbiased random-walk volumetric SSS (`subsurfaceWeight`, `subsurfaceColor`, `subsurfaceRadiusScale`) and bounded 3D fBM heterogeneous delta-tracking volumes (`VolumeBox` with Henyey-Greenstein phase function) inside the Metal 3.0 `[compute]` wavefront (`cpu_fallbacks=0`), serialize `VolumeBox` in `.ljus`, add the `"jade-volumetric"` showcase preset, and cover with VM + Metal GPU unit tests.

- [ ] **Ljus GitHub Actions macOS CI Workflow & Documentation Refresh (`.github/workflows/ci.yml`, `README.md`)**
  - Add a macOS Apple Silicon CI workflow running VM unit tests and build checks, update `README.md`, run full `./tools/check.sh`, push `ljus` `master`, and install `-O2` `~/Applications/Ljus.app` + `~/.local/bin/ljus`.
