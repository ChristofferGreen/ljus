# Todo

- **Temporal Reprojection / SVGF Interactive Denoising (`Ljus.app`):** Add screen-space motion vectors, temporal history reprojection with neighborhood clamping, and variance-guided A-trous filtering for smooth 1–4 spp interactive camera orbit/pan/dolly.
- **Physical Motion Blur & Animated Sequence Bridge (`Ljus` + `Heuristics`):** Add shutter-interval camera/object motion blur (`shutterOpen`/`shutterClose`, interpolated camera/instance transforms) in Metal GPU raygen + `.ljus` v1 + `--turntable-frames` CLI mode, and wire Heuristics' `AnimStore` sequence export to emit motion-blurred frames.
