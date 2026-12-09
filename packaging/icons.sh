#!/usr/bin/env bash
# Regenerate the app icons from the Antao vector master.
#
# Needs: resvg (brew install resvg / cargo install resvg). On macOS, iconutil also writes the
# .icns. The outputs are committed, so packaging never needs these tools.
#
#   packaging/icons.sh
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIR="$ROOT/assets/app-icon"
SVG="$DIR/antao-image.svg"
NIGHTLY_SVG="$DIR/antao-image-nightly.svg"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

command -v resvg >/dev/null || { echo "error: resvg not found (brew install resvg)" >&2; exit 1; }

# The Antao vector master includes its own transparent margin.
MAC="$SVG"

render() { resvg -w "$2" -h "$2" "$1" "$3" </dev/null; }

render "$MAC" 1024 "$DIR/antao-image-1024.png"
render "$NIGHTLY_SVG" 1024 "$DIR/antao-image-nightly-1024.png"
render "$NIGHTLY_SVG" 256 "$DIR/antao-image-nightly.png"

# Linux hicolor theme.
for s in 16 24 32 48 64 128 256 512; do
  mkdir -p "$DIR/hicolor/${s}x${s}/apps"
  render "$SVG" "$s" "$DIR/hicolor/${s}x${s}/apps/com.antao.image.png"
done
mkdir -p "$DIR/hicolor/scalable/apps"
# The lighter trace (antao-image-small.svg) keeps the scalable theme icon cheap to render.
cp "$DIR/antao-image-small.svg" "$DIR/hicolor/scalable/apps/com.antao.image.svg"

# Windows .ico.
write_ico() {
  local svg="$1" name="$2"
  local -a pngs=()
  for s in 16 20 24 32 40 48 64 128 256; do
    render "$svg" "$s" "$TMP/$name-$s.png"
    pngs+=("$TMP/$name-$s.png")
  done
  (cd "$ROOT" && cargo run -q -p xtask -- ico "$DIR/$name.ico" "${pngs[@]}")
}
write_ico "$SVG" antao-image
write_ico "$NIGHTLY_SVG" antao-image-nightly

# macOS .icns.
write_icns() {
  local svg="$1" name="$2" set
  set="$TMP/$name.iconset"
  mkdir -p "$set"
  for s in 16 32 128 256 512; do
    render "$svg" "$s" "$set/icon_${s}x${s}.png"
    render "$svg" $((s * 2)) "$set/icon_${s}x${s}@2x.png"
  done
  iconutil -c icns -o "$DIR/$name.icns" "$set"
}
if command -v iconutil >/dev/null; then
  write_icns "$MAC" antao-image
  write_icns "$NIGHTLY_SVG" antao-image-nightly
else
  echo "warning: iconutil not found (macOS only); .icns files were not regenerated" >&2
fi
echo "icons written to $DIR"
