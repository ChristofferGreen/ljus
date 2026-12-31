# Todo

- **GPU Spectral Caustics Pass:** Add a Metal `[compute]` light-tracing / caustic photon-splatting pass (with MIS weighting) so focused refractive rainbow caustics from lenses, glass, and prisms converge cleanly on diffuse receivers.
- **Physical Nishita Sky + `.exr` HDRI Environment Maps:** Add an analytical Nishita physical sun-and-sky generator (sun elevation, azimuth, turbidity, ozone) and wire real `.exr` HDRI loading with importance sampling in `Ljus`, `.ljus` v1, and `Ljus.app`.
- **Post-FX & Tone-Mapping Stack (`Ljus.app` + CLI):** Add AgX / ACES / Khronos PBR Neutral tone mapping, exposure EV & white balance, physical glare/bloom on bright caustics & highlights, and tunable denoiser strength on top of the HDR accumulation buffer.
- **Interactive Look-Dev Studio in `Ljus.app`:** Add mouse-drag orbit / pan / dolly on the render viewport and live sliders in the click-to-pick Material Inspector (base color, roughness, metallic, IOR, Abbe dispersion, SSS weight/radius, emission) with instant progressive re-accumulation and Save `.ljus`.
