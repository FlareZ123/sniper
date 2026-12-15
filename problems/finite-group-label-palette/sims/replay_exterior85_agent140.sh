#!/usr/bin/env bash
set -euo pipefail
repo="$GITHUB_WORKSPACE"
src="$repo/problems/finite-group-label-palette/sims"
out="$RUNNER_TEMP/agent140-exterior"
mkdir -p "$out"
cd "$out"
g++ -O3 -mavx2 -std=c++17 "$src/exterior_palette85.cpp" -o generator
g++ -O3 -mavx2 -std=c++17 "$src/verify_exterior85.cpp" -o verifier
for pi in 0 1; do
  ./generator "$pi" 1
  ./verifier "$pi" "ext85-$pi.txt" 1
  sha256sum "ext85-$pi.txt"
done
