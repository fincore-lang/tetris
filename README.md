# FinCore Vulkan Tetris

A GPU-accelerated **Vulkan 1.3** Tetris written in **100% FinCore** — both CPU logic and GPU vertex/fragment shaders (zero GC, zero C wrapper code, zero `glslc`, zero external assets).

- **Linux:** SDL3 + Vulkan 1.3 (native static/dynamic ELF64)
- **Windows:** Native Win32 (`user32.dll`) + Vulkan 1.3 (`vulkan-1.dll`) PE32+ executable — **zero `SDL3.dll`**, cross-compiled directly from Linux with zero MinGW/MSVC.

External Vulkan and SDL3 bindings are fetched directly from GitHub via `finc get` (with transitive `link vulkan` / `link SDL3` inherited from each dependency's `finc.mod`):
- [`github.com/rosenk/finc-vulkan`](https://github.com/rosenk/finc-vulkan) (`v0.1.0`)
- [`github.com/rosenk/finc-sdl3`](https://github.com/rosenk/finc-sdl3) (`v0.1.0`)

## Features
- **Pure Layer-2 Total Game Engine (`game/`):** 10x20 SRS Tetris with wall kicks, 7-Bag randomizer (`std/rand`), Next-3 queue, Hold piece, Ghost piece, Back-to-Back Tetris bonus, Combo counter, and Level 1–15 progression.
- **Native FinCore SPIR-V 1.3 Shaders (`shaders.fc`):** `shader(vertex) func QuadVert` and `shader(fragment) func QuadFrag` written in pure total FinCore (`!Div`, shared `std/gpu` vector types) and compiled directly to SPIR-V 1.3 bytecode into `.rodata` via `spirvBytes(...)` — **zero `glslc`, zero `.spv` files**.
- **Direct Vulkan Quad Renderer (`vk/`):** vertex-buffer-less GPU quad rendering using 32-byte push constants, 3D bevelled glossy tiles, glowing ghost outline, and a 5x7 GPU bitmap HUD font — with automatic LIFO `Drop()` resource cleanup.
- **High-Score Persistence:** saved automatically via `std/json` + `FS`.

## Controls
- `←` / `→` or `A` / `D` — Move left / right
- `↑` / `W` / `X` — Rotate clockwise (SRS wall kicks)
- `Z` — Rotate counter-clockwise
- `↓` / `S` — Soft drop
- `Space` — Hard drop
- `C` — Hold piece
- `P` — Pause / Resume
- `R` — Restart
- `Esc` / `Q` — Quit

## Build & Run
```sh
make test      # Linux: finc get + finc build (native SPIR-V + ELF64) + self-test
make run       # Linux: launch the Vulkan + SDL3 Tetris window
make build-win # Windows: zero-toolchain native PE32+ finc-tetris.exe (user32.dll + vulkan-1.dll, zero SDL3.dll)
```
