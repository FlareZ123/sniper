#!/usr/bin/env bash
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
SIMS="$ROOT/problems/forest-quiver-zeta-residues/sims"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# Kernel-check the existing scalar certificates used by the face, isolation,
# exterior-norm, tied-residue, adjacent-cut, and arbitrary-prefix arguments.
lean_sources=(
  ForestResonanceBase54.lean
  ForestLeafIsolation68.lean
  ForestExteriorGap68.lean
  ForestReverseNorm75.lean
  ForestReverseTie75.lean
  ForestReverseAdjacent75.lean
  ForestReverseGeneral79.lean
  ForestAgent9PrimitivePrime.lean
  ForestAgent9FiveSibling.lean
)
for source in "${lean_sources[@]}"; do
  log="$TMP/$source.log"
  echo "[Lean] $source"
  if ! lean "$SIMS/$source" >"$log" 2>&1; then
    cat "$log"
    exit 1
  fi
  if grep -q 'sorryAx' "$log"; then
    cat "$log"
    echo "Unexpected sorryAx in $source" >&2
    exit 1
  fi
done

python3 "$ROOT/tests/forest-quiver-agent9/check_primitive_modulus.py"

# Close the single missing all-subsets MITM slice in the unique/orbit branch.
gzip -dc "$SIMS/forest_reverse_subsets75.cpp.gz" >"$TMP/forest_reverse_subsets75.cpp"
gzip -dc "$SIMS/forest_reverse_subsets_replay75.py.gz" >"$TMP/replay_subsets.py"
g++ -O3 -std=c++17 -pthread "$TMP/forest_reverse_subsets75.cpp" -lgmpxx -lgmp -o "$TMP/forest_reverse_subsets75"
(
  cd "$TMP"
  ./forest_reverse_subsets75 41 | tee subsets.stdout
  if [[ ! -s forest_reverse_subsets75.out ]]; then
    cp subsets.stdout forest_reverse_subsets75.out
  fi
  test -s forest_reverse_subsets75.out
  python3 replay_subsets.py
  sha256sum forest_reverse_subsets75.out
)

# Independently replay the previously untested adjacent short-arm masses
# A=113 and A=116..121.
bash "$SIMS/verify_adjacent_gaps79.sh"
