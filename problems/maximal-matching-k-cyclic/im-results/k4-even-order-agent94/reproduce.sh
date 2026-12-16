#!/usr/bin/env bash
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

python3 -m pip install --quiet networkx
python3 "$HERE/generate_trees.py" "$WORK/trees10.txt"
g++ -O3 -std=c++17 "$HERE/tree_augment_enum.cpp" -o "$WORK/tree_augment_enum"
"$WORK/tree_augment_enum" "$WORK/trees10.txt" "$WORK/maxgraphs.txt"
python3 "$HERE/verify_unique.py" "$WORK/maxgraphs.txt"
