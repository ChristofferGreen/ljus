# Ljus — Agent Guide

**Ljus** (Swedish for *light*) is a 100% pure-**PrimeStruct** spectral & wave-optical photorealistic path tracer and studio renderer accelerated by Apple Silicon Metal 3.0 `[compute]` kernels, M3+ Hardware Ray Tracing (`MTLPrimitiveAccelerationStructure`), and 1-cycle Metal SFU math intrinsics.

Ljus ships as:
1. A standalone macOS Metal + AppKit studio application (`~/Applications/Ljus.app`),
2. A standalone Metal GPU command-line renderer (`out/cli/ljus`), and
3. A zero-dependency importable PrimeStruct rendering library (`src/math/*`, `src/io/*`, `src/render/*`) consumed by applications such as **Heuristics** (`external/ljus`).

## Todo Tracking

- Open items: [todo.md](todo.md)
- Landed items: [completed.md](completed.md)
- The coordinator owns `todo.md` and `completed.md` on `master`. **Do not edit these files from feature worktrees.**

## Worktree & Branch Conventions

- Worktree path: `../ljus-wt/<slug>`
- Branch name: `feat/<slug>` or `<slug>`
- Default branch: `master`
- **Prebuilt Toolchain Reuse:** `tools/primestruct_env.sh` and `tests/_primestruct.py` automatically resolve `$PRIMESTRUCT`, `external/PrimeStruct`, sibling `../PrimeStruct` / `../../PrimeStruct` (`/Users/chrgre01/src/PrimeStruct`), or `primec` on `PATH`. Do **not** run a fresh CMake build of PrimeStruct inside worktrees.

## Build, Test, Render & Install Commands

- **Full verification suite** (VM unit tests, integration/CLI tests, headless UI scenarios, AppKit + Metal + CLI builds):
  ```sh
  ./tools/check.sh
  ```
- **Run unit tests on the VM:**
  ```sh
  PRIMESTRUCT_STDLIB=/Users/chrgre01/src/PrimeStruct/stdlib /Users/chrgre01/src/PrimeStruct/build-release/primec --test -O0 tests/unit
  ```
- **Headless UI SVG + PNG snapshots & Metal GPU showcase gallery:**
  ```sh
  ./tools/render.sh
  ```
- **Bundle & install macOS app (`~/Applications/Ljus.app` + `ljus` CLI):**
  ```sh
  RELEASE=1 ./tools/install.sh
  ```

## Critical PrimeStruct Language Rules

1. **NO bitwise operators** (`&`, `|`, `^`, `<<`, `>>`, `~`) in PrimeStruct surface syntax. Use pure arithmetic helpers (`src/math/bits.prime`).
2. **Zero implicit numeric widening:** Always use explicit `convert<f32>(...)`, `convert<f64>(...)`, `convert<i32>(...)`, `convert<u64>(...)`.
3. **`Mat4{}` and `Quat{}` default to all-zero (NOT identity!).** Always use `mat4_identity()` and `quat_identity()`.
4. **File size & formatting:** Keep every `.prime` file `<= 1,000` lines. Never run `primec --format` (which rejects `//` comments).
5. **100% Pure PrimeStruct (zero app-owned C++/Obj-C++):** Pure domain modules (`src/math/*`, `src/io/*`, `src/render/*` except `gui_ljus.prime`) must remain free of `/std/ui/*` and FFI imports so `primec --test` runs them directly on the VM.
6. **Metal `[compute]` rules (`cpu_fallbacks=0`):**
   - Compile GPU binaries with `--emit=optexe -O2`.
   - Keep `Buffer<T>` handles as local variables inside host `effects(..., gpu_dispatch)` functions (never struct fields).
   - Inside `[compute]` kernels and `[effects(none)]` GPU helpers, avoid `struct`, `vector<T>`, or `array<T>` locals (`AddressOfLocal` forces CPU fallback), and use `/std/gpu/*` 1-cycle `f32` math intrinsics (`sqrt`, `sin`, `cos`, `atan2`, `acos`, `exp`, `log2`, `pow`, `floor`, `abs`, `min`, `max`, `clamp`, `fma`).
