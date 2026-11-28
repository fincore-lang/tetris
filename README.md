# FinCore Vulkan Tetris

A GPU-accelerated **Vulkan 1.3 + SDL3** Tetris written in **100% FinCore** (zero GC, zero C wrapper code — direct System V AMD64 C FFI to `libvulkan.so` and `libSDL3.so`, with GLSL 450 SPIR-V shaders embedded directly in `.rodata` via `embedBytes`).

## Features
- **Pure Layer-2 Total Game Engine (`game/`):** 10x20 SRS Tetris with wall kicks, 7-Bag randomizer (`std/rand`), Next-3 queue, Hold piece, Ghost piece, Back-to-Back Tetris bonus, Combo counter, and Level 1–15 progression.
- **Direct Vulkan Renderer (`vk/`):** vertex-buffer-less GPU quad rendering using 32-byte push constants, 3D bevelled glossy tiles, glowing ghost outline, and a 5x7 GPU bitmap HUD font — running on Wayland/X11 via SDL3.
- **Zero External Assets:** compiled SPIR-V shaders are embedded into the binary via FinCore's `embedBytes("shaders/quad.vert.spv")`.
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
make test   # compile GLSL -> SPIR-V, build with finc, run headless self-test
make run    # launch the Vulkan Tetris window!
```
