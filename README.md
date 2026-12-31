# Ljus

Pure-PrimeStruct spectral path tracer, physical optics renderer, standalone `ljus` Metal GPU CLI, and `Ljus.app` macOS studio application.

## Gallery

| The Spectral Atelier | Newton SF11 Prism |
| :---: | :---: |
| ![The Spectral Atelier — diamond, gold & titanium tori, SF11 prism and collimated beam](docs/gallery/spectral_atelier.png) | ![Newton SF11 Prism — Sellmeier dispersion with collimated xenon slit beam](docs/gallery/newton_prism.png) |
| **Jade Volumetric (Random-Walk SSS)** | **GPU Spectral Caustics** |
| ![Jade Volumetric — random-walk subsurface scattering and heterogeneous volume](docs/gallery/jade_volumetric.png) | ![Caustic Glass — GPU spectral forward caustic projection](docs/gallery/caustic_glass.png) |
| **Golden Hour (Nishita Physical Sky)** | **AgX + Bloom Atelier** |
| ![Golden Hour — analytical Nishita sun and atmospheric sky](docs/gallery/golden_hour.png) | ![AgX + Bloom Atelier — filmic tone mapping and optical glare](docs/gallery/agx_bloom_atelier.png) |
| **Golden Clouds (Volumetric Clouds)** | **Crepuscular God Rays** |
| ![Golden Clouds — multi-layered volumetric cumulus & cirrus clouds](docs/gallery/golden_clouds.png) | ![God Rays — crepuscular light shafts piercing broken clouds](docs/gallery/god_rays_clouds.png) |
| **Hexagonal Bokeh + Studio HDRI** | **Ljus.app Studio UI** |
| ![Bokeh + Studio HDRI — 6-blade hexagonal thin-lens depth of field](docs/gallery/bokeh_hdri.png) | ![Ljus.app — interactive macOS Studio with progressive GPU raytraced viewport](docs/gallery/ljus_studio_ui.png) |

## Highlights

- **100% Pure PrimeStruct** — zero app-owned C++ or Objective-C++ code. Every shader, compute kernel, BVH builder, denoiser, tonemapper, file encoder, and AppKit/Metal studio widget is written in PrimeStruct.
- **Hero-Wavelength Spectral Transport** — 4-lane spectral path tracing (`src/render/spectrum.prime`, `integrator_wavefront.prime`) with Jakob–Hanika RGB-to-spectrum upsampling, Sellmeier dispersion (`BK7`, `SF11`, `Fused Silica`, `Diamond`, `Water`, `Crown`, `Flint`), CIE D65 illuminant, and linear ACEScg accumulation.
- **Metal 3.0 Wavefront + M3 Hardware-RT Pipeline** — flattened SOA `GpuScene` packing 8-wide CWBVH TLAS/BLAS, OpenPBR layered materials, `AreaLight` quads, and HDRI equirectangular probes (`gpu_scene.prime`, `gpu_wavefront.prime`, `gpu_hwrt.prime`, `gpu_hwrt_megakernel.prime`).
- **GPU Spectral Caustics & Volumetric Beams** — bidirectional Sellmeier collimated-beam and glass-targeted `AreaLight` caustic photon tracing (`gpu_caustics.prime`, `prism_caustics.prime`) with surface-aware B3-spline / À-Trous smoothing.
- **Nishita Physical Sun & Sky + `.exr` HDRI** — analytical Rayleigh/Mie/Chappuis-ozone atmospheric model (`nishita_sky.prime`) with physically-sized solar disc and equirectangular `.exr` HDRI importance sampling (`gpu_env_dof.prime`).
- **Random-Walk SSS & Heterogeneous Volumes** — dipole/random-walk subsurface scattering and spatially varying volume rendering for translucent jade, wax, and participating media (`jade-volumetric`).
- **Post-FX: AgX / ACES 2.0 / PBR Neutral + Glare/Bloom** — live re-resolve post-processing stack (`postfx.prime`, `gpu_tonemap.prime`) with adaptive G-MoN + variance-gated À-Trous denoising (`gpu_denoiser.prime`), white balance, exposure EV, and bloom/glare without resetting SPP accumulation.
- **Interactive Look-Dev Studio (`Ljus.app`)** — progressive GPU spectral viewport, 12 built-in presets (including `Golden Clouds` and `God Rays`), interactive `Env Nodes (3)` volumetric environment node graph drawer, live Nishita Sky & Sun controls, click-to-pick OpenPBR material inspector, AOV channel switcher, live `.ljus` file-watch sync, and XSI-style Render Region.
- **Multi-Layered Volumetric Clouds & Crepuscular God-Rays** — pure-PrimeStruct SSA volumetric environment engine (`volumetric_clouds.prime`, `gpu_vol_env.prime`) with Jendersie & d'Eon (2023) HG+Draine Mie phase, Beer-Powder relief, wind-sheared cirrus wisps, and crepuscular shafts, authorable live via `Env Nodes (3)` (`studio_env_graph.prime`, `studio_env_ui.prime`).
- **Physical Camera & Studio Optics** — polygonal iris bokeh (`Circle`, `6-Hex`, `8-Oct`), `2x` anamorphic oval bokeh, thin-lens depth of field, and `.exr` HDRI probes (`gpu_env_dof.prime`).
- **Open Formats** — lossless `.ljus` v1 JSON scene format (`src/io/ljus_scene.prime`), Wavefront `.obj` loader (`src/io/obj_tri.prime`), OpenEXR read/write (`src/io/exr.prime`), and pure-PrimeStruct 24-bit RGB PNG encoder (`src/io/png_encode.prime`).

## Built-in Showcases

| Preset | Description |
| :--- | :--- |
| `atelier` | **The Spectral Atelier** — diamond, gold & titanium tori, SF11 flint-glass prism + collimated beam |
| `newton-prism` | **Newton SF11 Prism** — classic dispersive prism with xenon slit beam |
| `bokeh-hdri` | **Bokeh + Studio HDRI** — 6-blade hexagonal thin-lens DoF with studio probe |
| `glass-sphere` | **Glass Sphere** — dispersive sphere on checkerboard ground |
| `cornell-box` | **Spectral Cornell Box** — classic GI reference scene |
| `iridescent-silk` | **Iridescent Silk** — thin-film spectral interference shell |
| `anamorphic-studio` | **Anamorphic Studio** — `2x` oval bokeh neon studio |
| `jade-volumetric` | **Jade Volumetric** — random-walk subsurface scattering & heterogeneous volume |
| `caustic-glass` | **Caustic Glass** — GPU spectral caustics through dispersive glass |
| `golden-hour` | **Golden Hour Sky** — analytical Nishita physical sun & atmospheric sky |
| `golden-clouds` | **Golden Clouds** — multi-layered volumetric cumulus & cirrus clouds over Nishita sky |
| `god-rays-clouds` | **God Rays** — dramatic broken cloud deck with crepuscular light shafts |

## Quick Start

### Clone

```sh
git clone --recurse-submodules https://github.com/ChristofferGreen/ljus.git
cd ljus
```

### Verify Everything (4 Stages)

```sh
./tools/check.sh
```

Stages:
1. Pure VM unit tests (`primec --test -O0 tests/unit`)
2. Standalone CLI & Metal GPU integration tests (`PRIMESTRUCT_GPU_STATS=1`, asserting `cpu_fallbacks=0`, PNG/EXR signatures, `.ljus` round-trip, `.obj` render)
3. Headless UI scenario & SVG snapshot suite (`tests/headless/run_scenarios.py`)
4. macOS AppKit + Metal & CLI build gate

### Build & Install `Ljus.app` + `ljus` CLI

```sh
RELEASE=1 ./tools/install.sh
```

Installs:
- `~/Applications/Ljus.app` (with `.ljus` and `.obj` document type associations)
- `~/.local/bin/ljus` (standalone Metal GPU CLI renderer)

### Render Headless UI & GPU Showcase Snapshots

```sh
./tools/render.sh
```

Outputs SVG + PNG studio snapshots to `out/renders/` and GPU showcase renders to `out/renders/gpu/`.

## `ljus` CLI Usage

```sh
# List built-in showcase presets
ljus --list-presets

# Render a showcase on Metal GPU to AgX PNG
ljus --preset newton-prism --width 640 --height 400 --spp 32 --out newton.png

# Export a preset to .ljus v1 JSON and render to linear multi-AOV OpenEXR
ljus --preset atelier --export-scene atelier.ljus --width 640 --height 400 --spp 16 --out atelier.exr

# Render an external Wavefront .obj mesh with studio HDRI and 2x anamorphic bokeh
ljus --scene model.obj --hdri studio --aperture 0.14 --blades 6 --anamorphic 2.0 --out model.png
```

Flags: `--help`, `--list-presets`, `--preset <name>`, `--scene <path.ljus|path.obj>`, `--hdri <studio|path.exr>`, `--export-scene <out.ljus>`, `--out <out.png|out.exr>`, `--width <W>`, `--height <H>`, `--spp <N>`, `--max-bounces <B>`, `--beam-photons <N>`, `--area-photons <N>`, `--exposure <EV>`, `--aperture <R>`, `--focus <D>`, `--blades <N>`, `--anamorphic <ratio>`, `--no-denoise`, `--no-caustics`.

## `Ljus.app` Studio Controls

- **Mouse Navigation:** `Drag` orbits, `Shift+Drag` pans, `Scroll` zooms
- **Hotkeys:**
  - `1` — Shaded 3D preview (`4x MSAA`)
  - `2` — Live progressive GPU spectral raytraced viewport
  - `3` — Toggle interactive Volumetric Environment Node Graph drawer (`Env Nodes (3)`)
  - `B` — Bypass selected node in `Env Nodes (3)` drawer
  - `Q` — Toggle Softimage XSI-style interactive Render Region (drag corners to resize)
  - `F` — Frame camera to scene bounds
  - `I` — Toggle right-hand Studio Inspector sidebar
  - `Cmd+O` — Open `.ljus` or `.obj`
  - `Cmd+S` — Save `.ljus`
  - `Cmd+Shift+R` — Render HQ image to `.png` or `.exr`
- **Launch with a scene:** `open -a ~/Applications/Ljus.app scene.ljus` (or `.obj`)

## Embedding as a Library

Pure domain modules under `src/math/`, `src/io/`, and `src/render/` have zero `/std/ui/*` or FFI dependencies and can be imported directly into other PrimeStruct applications (e.g., via `external/ljus`).

## License

See [LICENSE](LICENSE).
