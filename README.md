# rayui gallery

A Gizlet app that shows every component and design token of [rayui](https://github.com/gizlet/rayui), the Rust and raylib UI library behind Gizlet's look. It is also a small, complete example of a third-party app built with rayui: one `src/main.rs`, a `gizlet.toml` and a packaging script.

Install it from the [Gizlet Store](https://gizlet.io/github.com/gizlet/rayui-gallery), or try it in a browser on [rayui's page](https://gizlet.github.io/rayui/).

| Tab | Shows |
| --- | --- |
| Components | Buttons in every style, a switch, a slider, a spinner, progress, the on-screen keyboard, a dialog and toasts |
| Lists | Settings rows with switches, sliders, choices, checks, values and a busy row |
| Tiles | A grid of tiles: A opens one on a page of its own, X stars it |
| Tokens | Color roles, the type scale, shapes and elevation, density, motion and icons |
| Settings | Dark or light theme, touch density, brand color and interface sounds, all applied at once |

L and R switch tabs, the D-pad moves, A selects and B goes back (and quits from the first page). On a computer: arrows, Enter, Escape, and Q and E for tabs; the mouse and a gamepad work too.

## Running and building

```sh
cargo run
```

`RAYUI_WINDOW=640x480 cargo run` shows it at the handheld's size. To package it for Gizlet OS, with zig, the Rust target `aarch64-unknown-linux-gnu` and Gizlet runtime 1's `libraylib.so` (built in [gizlet/os](https://github.com/gizlet/os) with `bazel build --config=r36s //runtime:raylib`):

```sh
GIZLET_RAYLIB_LIB=/path/to/runtime ./scripts/package.sh
```

This writes `dist/io.gizlet.rayui-gallery-<version>-aarch64-unknown-linux-gnu-lite.gzl`.

| File | Holds |
| --- | --- |
| `src/main.rs` | The whole app: state, `view` and `update` |
| `gizlet.toml` | The Store listing and package ([format](https://github.com/gizlet/gizlet/blob/main/docs/gizlet-toml.md)) |
| `scripts/package.sh`, `scripts/pack.py`, `scripts/zig-cc` | Cross-building for the handheld and packing the `.gzl` |
| `store/` | The icon and 640×480 screenshots |
| `.github/workflows/ci.yml` | Builds and packages on every change; a new `version` in `gizlet.toml` on `main` publishes a release to the Gizlet Store |

## Releasing

Raise `version` in `gizlet.toml` (and `Cargo.toml`) and merge to `main`. CI tags `v<version>`, attaches the `.gzl` to the GitHub release and publishes it to the Gizlet Store.

## License

MIT. The app ships rayui's fonts: Inter and Space Grotesk (SIL Open Font License) and Droid Sans Fallback (Apache 2.0), with their licenses in `licenses/`.
