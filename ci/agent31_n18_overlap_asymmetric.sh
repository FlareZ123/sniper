#!/usr/bin/env bash
set -euo pipefail

ROOT="${GITHUB_WORKSPACE}/source"
SRC="${ROOT}/problems/metered-permutation-invariance/sims"
BIN="${RUNNER_TEMP}/overlap_block132"
OUT="${RUNNER_TEMP}/agent31-overlap-asymmetric"
mkdir -p "${OUT}"

echo "SOURCE_SHA=$(git -C "${ROOT}" rev-parse HEAD)"
g++ -std=c++20 -O3 -march=native -fopenmp "${SRC}/overlap_block132.cpp" -o "${BIN}"

"${BIN}" --oracle > "${OUT}/oracle.log"

export OMP_NUM_THREADS=4
export OMP_DYNAMIC=FALSE

# Lower bound: retain one extra near-left site and the next-oldest age.
"${BIN}" 18 10 8 3 2 2 1 1 160 32768 65536 10 10 4 > "${OUT}/lower.log"

# Upper bound: mirror the richer near-right/oldest-age projection.
"${BIN}" 18 11 9 2 1 3 2 -1 160 32768 65536 10 10 4 > "${OUT}/upper.log"

python3 "${SRC}/check_overlap_blocks132.py" "${OUT}/lower.log" "${OUT}/upper.log" | tee "${OUT}/comparison.log"
