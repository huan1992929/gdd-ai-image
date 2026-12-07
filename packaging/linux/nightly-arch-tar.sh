#!/usr/bin/env bash
# Stage the gdd AI image Nightly-only handoff for the Arch packager.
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
mv "$stage/bin/gdd-ai-image" "$stage/bin/.photocraft-nightly/photocraft"
cp "$here/nightly-arch-launch.sh" "$stage/bin/gdd-ai-image"
chmod 755 "$stage/bin/gdd-ai-image"
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
