# Todo

- **Best-in-Class Volumetric Clouds (Iterative Paper-Matched Quality Loop — Hillaire 2016 / Kallweit 2017 / Ford 2024 / Jendersie-d'Eon 2023):**
  1. True full-range `[0, 1]` alias-free 3D Perlin fBM + inverted Worley fBM noise (`freq = 2, 4, 8` on `64³`, zero Nyquist blur, zero double-dilation).
  2. Exact Schneider / Ford (2024, Eqs. 3.1–3.2) dimensional-profile sculpting `rho = max(0, N - (1 - d_p))` with 3 world-space fractal octaves (`1×`, `2.6×`, `6.5×`) blending wispy Perlin near the flat condensation base into billowy cauliflower Worley aloft, giving feathery translucent fringes + dense convective cores.
  3. Full multi-octave detail self-shadowing on the first 3–4 short-range sun-shadow taps (`15 m`, `45 m`, `120 m`, `300 m`) so every cauliflower puff casts crisp 3D shadows onto neighboring puffs.
  4. Crisp azure Rayleigh sky + high-contrast sunlit white crowns & cool atmospheric blue-grey undersides matching Hillaire (2016, Figs. 46 & 49) while preserving 100% physical Rayleigh+Mie crepuscular god-rays.
  5. Iterate code + Metal renders against paper reference figures until visual quality genuinely matches Hillaire Fig. 46/49 and Ford Fig. 5.6–5.12.
