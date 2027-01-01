# Todo

- **Paper-Faithful Photorealistic Volumetric Clouds (Hillaire 2016 / Kallweit 2017 / Jendersie-d'Eon 2023 / Singh-Kumar 2025):**
  1. Fix Perlin-Worley dilation sign flip (`w - 1.0` instead of `1.0 - w`), upgrade 3D noise to `128³` RGBA shape + `64³` RGB detail (`gpu_cloud_noise.prime`), and enforce 100% trilinear filtering (zero nearest-neighbor voxel staircasing).
  2. Cohesive flat-based cumulus architecture with smooth `25–50 km` macro weather fronts, single coverage remap, and subtle (`0.18–0.25`) outer-skin Worley erosion without hard `[0, 1]` density clamping.
  3. True physical `km⁻¹` cumulus extinction (`45–90 km⁻¹`) with coarse empty-space skipping and distance-adaptive fine raymarch steps (`35–90 m`) inside active clouds.
  4. Remove the inverted Beer-Powder `tauSun == 0` darkening bug, start exponential sun-shadow taps at `20 m`, and upgrade to 8-octave high-albedo ($\omega_0 \approx 0.999$) multi-scattering over Jendersie & d'Eon (2023) HG+Draine phase.
  5. Extend cloud horizon march and Hillaire transmittance-weighted mean cloud depth aerial perspective out to `100 km` while preserving 100% physical Rayleigh + Mie + Ozone crepuscular god-rays.
