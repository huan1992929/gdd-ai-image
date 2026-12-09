#!/usr/bin/env bash
# Stage the 安道影像 Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
mkdir "$stage/bin/.photocraft-nightly"
mv "$stage/bin/antao-image" "$stage/bin/.photocraft-nightly/photocraft"
cp "$here/nightly-arch-launch.sh" "$stage/bin/antao-image"
chmod 755 "$stage/bin/antao-image"
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
