#!/bin/sh
set -eu
# Run inside the directory containing the new .lean sources. The original gzip files are one level up.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for m in HubModules14 HubFamily14 CycleHub14; do gzip -dc "../$m.lean.gz" > "$work/$m.lean"; done
for m in HubModules8 HubFamily8 CycleHub8 HubModulesGeneral16 HubFamilyGeneral16 PairCycleGeneral16 SmallBodies16 BodyArithmetic16; do cp "$m.lean" "$work/"; done
cd "$work"
export LEAN_PATH=.
lean --version
for m in HubModules14 HubFamily14 CycleHub14 HubModules8 HubFamily8 CycleHub8 HubModulesGeneral16 HubFamilyGeneral16 PairCycleGeneral16 SmallBodies16 BodyArithmetic16; do
  echo "=== $m ==="
  lean --error=hasSorry -o "$m.olean" "$m.lean"
done
