# rayui gallery

A Gizlet app that shows every component and design token of [rayui](https://github.com/gizlet/rayui), the Rust and raylib UI library behind Gizlet's look. It is also a small, complete example of a third-party app built with rayui: one `src/main.rs`, a `gizlet.toml` and a packaging script.

Install it from the [Gizlet Store](https://gizlet.io/github.com/gizlet/rayui-gallery), or try it in a browser on [rayui's page](https://rayui.gizlet.io/).

| Tab | Shows |
| --- | --- |
| Components | Buttons in every style, icon buttons and badges, chips and segmented buttons, a switch, a slider, a spinner, progress, menus and pickers, images, the on-screen keyboard, a dialog and toasts |
| Lists | Settings rows with switches, sliders, radio choices, values and a busy row, and a language picker |
| Tiles | A grid of tiles with covers: A opens one on a page of its own, X opens its menu |
| Shelf | The same games on a 3D carousel: left and right turn it, A opens the front game, X its menu |
| Tokens | Bilingual typography and wrapping, color roles, the type scale, shapes and elevation, density, motion and icons |
| Settings | Dark or light theme, touch density, brand color and interface sounds, all applied at once |

L and R switch tabs, the D-pad moves, A selects, X opens a game's menu and B goes back (and quits from the first page). On a computer: arrows, Enter, Escape, Tab for X, and Q and E for tabs; the mouse and a gamepad work too.

## Running and building

```sh
./scripts/dev.sh run    # cargo run
./scripts/dev.sh test   # cargo test
```

`RAYUI_WINDOW=640x480 ./scripts/dev.sh run` shows it at the handheld's size. To package it for Gizlet OS, with Python 3.11 or newer (set `PYTHON` if `python3` is older, as on macOS), zig, the Rust target `aarch64-unknown-linux-gnu` and Gizlet runtime 1's `libraylib.so` (built in [gizlet/os](https://github.com/gizlet/os) with `bazel build --config=r36s //runtime:raylib`):

```sh
GIZLET_RAYLIB_LIB=/path/to/runtime ./scripts/dev.sh package
```

This writes `dist/io.gizlet.rayui-gallery-<version>-aarch64-unknown-linux-gnu-lite.gzl`.

The Store has the Gizlet OS package only for now. The gallery runs on Windows, macOS and Linux desktops with `./scripts/dev.sh run`, but Windows and macOS Store packages are not built yet.

The Tokens tab opens with regular and bold mixed Chinese and English text, a narrow wrapping sample, and a bilingual button. Gizlet OS supplies Gizlet Sans through `GIZLET_FONT_DIR`. Older Runtimes without the font pair use rayui's bundled fonts. On desktop, point `GIZLET_FONT_DIR` at a directory containing `GizletSans-Regular.ttf` and `GizletSans-Bold.ttf` to preview the Runtime faces, or run with the variable unset to preview the fallback.

| File | Holds |
| --- | --- |
| `src/main.rs` | The whole app: state, `view` and `update` |
| `src/art/` | The four games' covers, abstract pictures made for the gallery and built into the program |
| `gizlet.toml` | The Store listing and package ([format](https://github.com/gizlet/gizlet/blob/main/docs/gizlet-toml.md)) |
| `scripts/dev.sh` | The `run`, `build`, `test` and `package` entry point |
| `scripts/package.sh`, `scripts/pack.py`, `scripts/zig-cc` | Cross-building for the handheld and packing the `.gzl` |
| `store/` | The Store art and about pages: `icon.svg` and `cover.svg` with their PNG exports, 640×480 screenshots, and `about.*.md` |
| `.github/workflows/ci.yml` | Tests and packages PRs on `/ci`, publishes a development release on every push to `main`, and publishes stable releases from version tags |

## Store art

The icon is a full-bleed, opaque 512×512 square: the Store rounds its corners itself. Edit `store/icon.svg` or `store/cover.svg`, then export both with `./store/render.sh`, which needs `rsvg-convert` (librsvg) and rayui's fonts (found in cargo's git checkouts, or set `RAYUI_FONTS`).

## Releasing

Every push to `main` publishes a GitHub pre-release tagged `v<version>-dev.<run number>` and a matching `.gzl` on the Store's dev channel. Pull requests only test and package the app.

To publish a stable release, push the tag `v<version>` on a commit in `main` whose `gizlet.toml` declares that version. The default Store install uses the latest stable release. After tagging, raise the base version in `gizlet.toml` and `Cargo.toml` together and update `Cargo.lock`.

## License

MIT. The app ships rayui's fonts — Inter and Space Grotesk (SIL Open Font License) and Droid Sans Fallback (Apache 2.0) — and its offline IME dictionaries derived from Android PinyinIME (Apache 2.0) and Mozc (BSD-3-Clause, NAIST, ICOT), with their notices in `licenses/`.
