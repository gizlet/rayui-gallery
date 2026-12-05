# rayui gallery

A Gizlet app that shows every component and design token of [rayui](https://github.com/gizlet/rayui). Setup, controls, and key files are in [README.md](README.md).

## Commands

Run these from the repository root. `./scripts/dev.sh test` must pass before each commit. Also run `./scripts/dev.sh package` after changing the build, packaging, assets, or `gizlet.toml`.

| Command | Does |
| --- | --- |
| `./scripts/dev.sh run` | Runs the gallery in a desktop window, 1280×720 by default; `RAYUI_WINDOW=640x480` for the handheld's size |
| `./scripts/dev.sh build` | Builds the desktop executable |
| `./scripts/dev.sh test` | Runs `cargo test`; CI also runs `cargo fmt --check` and `cargo clippy --all-targets -- -D warnings` |
| `./scripts/dev.sh package` | Writes the Gizlet OS `.gzl` declared in `gizlet.toml` to `dist/`; needs `GIZLET_RAYLIB_LIB`, see the README |
| `./store/render.sh` | Exports `store/icon.png` and `store/cover.png` from their SVG sources |

## Gizlet rules

- `gizlet.toml` describes the app for the Store and devices, as the [format specification](https://github.com/gizlet/gizlet/blob/main/docs/gizlet-toml.md) defines. Keep `id` and the package targets compatible with released versions.
- Every push to `main` publishes `<version>-dev.<run number>` to the Store's dev channel. To publish a stable release, tag the commit on `main` with `v<version>`. After a stable release, raise the plain base version in `gizlet.toml` and `Cargo.toml` together and update `Cargo.lock`.
- Design for the R36S: a 640×480 screen, every screen usable with the D-pad, A, and B, and keyboard equivalents on desktop. rayui follows the Launcher's A/B setting in `GIZLET_SWAP_AB` and translates its own words from `GIZLET_LANG`.
- The gallery keeps no state. Any future saves go under `GIZLET_SAVE_DIR`.
- Keep the Store art full-bleed: the icon is an opaque square without its own rounded corners or padding. Edit the SVG sources in `store/` and re-export them with `./store/render.sh`. Retake screenshots from the running app at 640×480 when the UI changes.
- Ship only code and assets the project may redistribute, and keep the license notices in `licenses/`.
- Keep `README.md` and this file current when commands, controls, structure, or rules change.

Started with [gizlet/skill](https://github.com/gizlet/skill) at bde2005. Use its migration guide to adopt newer conventions.
