# Todo

- **Production-Class Unbiased Monte Carlo Volumetric Cloud Path Tracer (Kallweit et al. 2017 / Fong et al. 2017 / Jendersie & d'Eon 2023):**
  1. Rip out all real-time game-engine cloud shading hacks (Wrenninge approximation, Beer-Powder, fake `ambBot`/`ambTop`/`ambAO` tints, 6-tap shadow march, blurry `64³` voxel-grid extrusion).
  2. Implement true analytical 3D sculptural cumulus plumes & multi-octave 3D billow/curl FBM density (`src/render/gpu_cloud_density.prime`) with exact empty-space SDF skipping and infinite world-space resolution down to 5–10 m detail.
  3. Implement unbiased Woodcock delta-tracking + ratio-tracking Sun NEE + Kallweit (2017) Fig. 3(e) phase switching (exact Jendersie & d'Eon 2023 HG+Draine Mie phase on bounce 0, low-variance chopped HG phase on bounces 1..63) + true physical Rayleigh/Mie/Ozone sky & ground exit radiance (`src/render/gpu_vol_env.prime`).
  4. Physical volumetric crepuscular god-rays via Mie/Rayleigh atmosphere integration with unbiased ratio-tracked 3D cloud transmittance.
  5. Loop visual verification against Kallweit et al. (2017) Fig. 1 and Hillaire (2016) Fig. 49 until both hero sunlit cumulus and backlit silver-lining + god-ray renders are genuinely photorealistic.
