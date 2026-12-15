#!/usr/bin/env bash
set -euo pipefail
problem="problems/chu-two-progressions-mstd"
tmp="${RUNNER_TEMP:-/tmp}"
version="$(lean --version)"
printf '%s\n' "$version"
[[ "$version" == *"4.36.0-rc2"* ]]
binary="$(mktemp "$tmp/chu-two-ap131.XXXXXX")"
trap 'rm -f "$binary"' EXIT
g++ -O3 -std=c++17 "$problem/sims/replay_agent131.cpp" -o "$binary"
"$binary" 12 18
lean "$problem/sims/ChuTwoAP131.lean"
lean "$problem/sims/ChuTwoAPAgent38.lean"
