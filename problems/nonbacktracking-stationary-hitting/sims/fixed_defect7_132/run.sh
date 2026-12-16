#!/bin/bash
# Usage: bash run.sh [output-directory]. Python needs numpy, scipy, sympy.
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
out=${1:-$(mktemp -d)}
mkdir -p "$out"
out=$(cd "$out" && pwd)
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
cd "$out"
c++ -std=c++17 -O3 "$src/affine_spans.cpp" -o affine_spans
c++ -std=c++17 -O3 "$src/affine_masks.cpp" -o affine_masks
./affine_spans 7 >spans7.txt
python "$src/affine_enclose.py" 7 spans7.txt boxes7.jsonl
python "$src/grid_boxes.py" boxes7.jsonl grid7.txt gridmap7.json
./affine_masks 7 <grid7.txt >maskpass7.txt
python "$src/residual7.py" boxes7.jsonl gridmap7.json maskpass7.txt resid7.jsonl
python "$src/spectral7.py" resid7.jsonl spectral_resid7.json
python "$src/finish7.py" spectral_resid7.json pair_resid7.json tangent_resid7.json
