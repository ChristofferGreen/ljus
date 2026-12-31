# Todo

- **Expose New Presets & Nishita Sky Inspector + Gallery & Submodule Pin (`Ljus`):** Add Jade Volumetric, Caustic Glass, and Golden Hour presets + live Nishita Sky & Sun controls (Elevation, Azimuth, Turbidity, Intensity) to `Ljus.app`, update `docs/gallery/` & `README.md`, and bump `external/PrimeStruct` to `e95ea3fba`.
- **GPU Specular Manifold Sampling (Zeltner et al. 2020) (`Ljus`):** Add a Metal `[compute]` Specular Manifold Sampling solver (`src/render/gpu_sms.prime`) for unbiased multi-bounce refractive/reflective glints and caustics without photon-splat blur.
- **Temporal Reprojection / SVGF Interactive Denoising (`Ljus.app`):** Add screen-space motion vectors, temporal history reprojection with neighborhood clamping, and variance-guided A-trous filtering for smooth 1–4 spp interactive camera orbit/pan/dolly.
- **Physical Motion Blur & Animated Sequence Bridge (`Ljus` + `Heuristics`):** Add shutter-interval camera/object motion blur (`shutterOpen`/`shutterClose`, interpolated camera/instance transforms) in Metal GPU raygen + `.ljus` v1 + `--turntable-frames` CLI mode, and wire Heuristics' `AnimStore` sequence export to emit motion-blurred frames.
