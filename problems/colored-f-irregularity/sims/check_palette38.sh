#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
files=(ColoredStarCounting Palette38 PaletteLiteralCounts38 PaletteGraphModel38 PaletteFinite38 PaletteObstructions38 PaletteDegreeCollision38 PaletteCut38 PalettePerm38 PaletteDecoration38 PaletteEdge38)
for f in "${files[@]}"; do cp "$here/$f.lean" "$tmp/"; done
cd "$tmp"
export LEAN_PATH="$tmp${LEAN_PATH:+:$LEAN_PATH}"
lean --version
for f in "${files[@]}"; do
  echo "Checking $f"
  lean -o "$f.olean" "$f.lean" | tee "$f.log"
  if grep -Eq "sorryAx|declaration uses 'sorry'" "$f.log"; then exit 1; fi
done
