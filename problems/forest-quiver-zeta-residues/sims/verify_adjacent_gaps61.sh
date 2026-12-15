#!/usr/bin/env bash
set -euo pipefail
ROOT="problems/forest-quiver-zeta-residues/sims"
test "$(git hash-object "$ROOT/forest_adjacent_short_lookup75.cpp.gz")" = 9a6e33ad160c5850feb4b665cc1894c0f76648fd
test "$(git hash-object "$ROOT/forest_adjacent_sparse_replay75.py.gz")" = 457f40b71020062e9d4d628f282de1464f223871
test "$(git hash-object "$ROOT/verify_adjacent_gaps79.sh")" = 36dfc5ba1cdfda9d9a82dd0fd84e87e434e7c6bf
bash "$ROOT/verify_adjacent_gaps79.sh"
