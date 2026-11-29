# FinCore Vulkan Tetris

A GPU-accelerated **Vulkan 1.3** Tetris written in **100% FinCore** — CPU logic, GPU vertex/fragment shaders, native windowing, and gamepad input (**zero SDL3**, zero GC, zero `glslc`, zero external assets).

- **Linux:** Native **Wayland** (`libwayland-client` + `xdg-shell`) with automatic **X11/XCB** (`libxcb`) fallback (`FINC_X11=1` to force X11) + Vulkan 1.3 + direct `/dev/input/js0` gamepad — **zero SDL3**.
- **Windows:** Native **Win32** (`user32.dll`) + **XInput** (`xinput1_4.dll`) gamepad + Vulkan 1.3 (`vulkan-1.dll`) PE32+ executable — **zero `SDL3.dll`**, cross-compiled directly from Linux with zero MinGW/MSVC.

External FinCore dependencies are fetched directly from GitHub via `finc get`:
- [`github.com/rosenk/finc-vulkan`](https://github.com/rosenk/finc-vulkan) (`v0.2.0`)
- [`github.com/rosenk/finc-window`](https://github.com/rosenk/finc-window) (`v0.1.1`)

## Features
- **Pure Layer-2 Total Game Engine (`game/`):** 10x20 SRS Tetris with wall kicks, 7-Bag randomizer (`std/rand`), Next-3 queue, Hold piece, Ghost piece, Back-to-Back Tetris bonus, Combo counter, DAS auto-repeat, and Level 1–15 progression.
- **Native FinCore SPIR-V 1.3 Shaders (`shaders.fc`):** `shader(vertex) func QuadVert` and `shader(fragment) func QuadFrag` written in pure total FinCore (`!Div`, shared `std/gpu` vector types) and compiled directly to SPIR-V 1.3 bytecode into `.rodata` via `spirvBytes(...)` — **zero `glslc`, zero `.spv` files**.
- **Direct Vulkan Quad Renderer (`vk/`):** vertex-buffer-less GPU quad rendering using 32-byte push constants, 3D bevelled glossy tiles, glowing ghost outline, and a 5x7 GPU bitmap HUD font — with automatic LIFO `Drop()` resource cleanup.
- **Native Keyboard & Gamepad Input:** hot-plug controller support on both Linux (`/dev/input/js0`) and Windows (XInput).
- **High-Score Persistence:** saved automatically via `std/json` + `FS`.

## Controls

| Action | Keyboard | Gamepad |
|--------|----------|---------|
| Move Left / Right | `←` / `→` or `A` / `D` | D-Pad / Left Stick Left / Right |
| Rotate Clockwise | `↑` / `W` / `X` | `A` (Cross) |
| Rotate Counter-Clockwise | `Z` | `B` (Circle) |
| Soft Drop | `↓` / `S` | D-Pad / Left Stick Down |
| Hard Drop | `Space` | D-Pad / Left Stick Up or `Y` (Triangle) |
| Hold Piece | `C` | `X` (Square) / `LB` / `RB` |
| Pause / Resume | `P` | `Start` |
| Restart | `R` (or `Enter` on Game Over) | `Back` (or `Start` on Game Over) |
| Quit | `Esc` / `Q` | Close window |

## Build & Run
```sh
make test      # Linux: finc get + finc build (native SPIR-V + ELF64) + self-test
make run       # Linux: launch native Wayland (or auto-fallback X11) Vulkan Tetris
FINC_X11=1 ./finc-tetris  # Linux: force native X11/XCB backend
make build-win # Windows: zero-toolchain native PE32+ finc-tetris.exe (zero SDL3.dll)
```
