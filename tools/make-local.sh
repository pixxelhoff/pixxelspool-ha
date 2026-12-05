#!/bin/sh
# Build a local test copy of the app for Home Assistant's local apps folder. Home Assistant builds the image itself
# (Settings › Apps › App store › Local apps), so nothing has to be published.
#
#   tools/make-local.sh [PixxelSpool checkout] [git ref]       defaults: ../PixxelSpool, HEAD
#
# Result: build/pixxelspool/ – copy that folder into the local apps folder on Home Assistant: /local_apps in the
# Terminal & SSH app, share local_apps in Samba (older versions of both: addons).
set -eu
HERE=$(cd "$(dirname "$0")/.." && pwd)
CORE=${1:-$HERE/../PixxelSpool}
REF=${2:-HEAD}
OUT=$HERE/build/pixxelspool

# only committed files are packed: stop if the core has changes that would be missing
if [ -n "$(git -C "$CORE" status --porcelain -- Dockerfile requirements.txt run.py docker filament_tool)" ]; then
  echo "PixxelSpool has uncommitted changes; they would be missing from the build. Commit them first." >&2
  exit 1
fi
rm -rf "$OUT"
mkdir -p "$OUT"
# the core at that ref: everything the Dockerfile copies
git -C "$CORE" archive "$REF" Dockerfile requirements.txt run.py VERSION LICENSE NOTICE CHANGELOG.md CHANGELOG.de.md \
  docker/entrypoint.sh filament_tool | tar -x -C "$OUT"
# the app's own files; CHANGELOG.md stays the core's (the image shows it under "What's new")
for f in config.yaml DOCS.md README.md icon.png logo.png translations; do
  cp -R "$HERE/pixxelspool/$f" "$OUT/"
done
# local build: no image (Home Assistant builds the Dockerfile), a version of its own for every commit
ver="$(git -C "$CORE" show "$REF:VERSION" | tr -d '[:space:]')-local.$(git -C "$CORE" rev-list --count "$REF")"
sed -e '/^image:/d' -e "s/^version:.*/version: \"$ver\"/" -e 's/^name: PixxelSpool$/name: PixxelSpool (local test)/' \
  "$HERE/pixxelspool/config.yaml" > "$OUT/config.yaml"
echo "$OUT (version $ver, $(git -C "$CORE" rev-parse --short "$REF"))"
