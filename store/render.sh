#!/bin/sh
# store/render.sh: exports store/icon.png and store/cover.png from their SVG
# sources with rsvg-convert. The cover's title uses rayui's Space Grotesk:
# set RAYUI_FONTS to rayui's fonts/ folder, or let cargo fetch rayui first.
set -eu
cd "$(dirname "$0")"

fonts=${RAYUI_FONTS:-$(find "${CARGO_HOME:-$HOME/.cargo}/git/checkouts" -path '*/rayui-*/fonts' -type d 2>/dev/null | head -n 1)}
[ -f "$fonts/SpaceGrotesk-Bold.ttf" ] || { echo "set RAYUI_FONTS to rayui's fonts/ folder" >&2; exit 1; }

conf=$(mktemp -d)
trap 'rm -r "$conf"' EXIT
cat > "$conf/fonts.conf" <<EOF
<?xml version="1.0"?>
<fontconfig><dir>$fonts</dir><cachedir>$conf/cache</cachedir></fontconfig>
EOF
export FONTCONFIG_FILE="$conf/fonts.conf"
# Pango uses Core Text on macOS unless told to use fontconfig.
export PANGOCAIRO_BACKEND=fc

rsvg-convert -w 512 -h 512 icon.svg -o icon.png
rsvg-convert -w 1920 -h 1080 cover.svg -o cover.png
