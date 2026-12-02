#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
g++ -O3 -march=native -fopenmp -std=c++17 sweep.cpp -o sweep
export OMP_NUM_THREADS="${OMP_NUM_THREADS:-4}"
N=1000000000
FILE="${1:-/tmp/totient1e9.bin}"
./sweep init "$N" "$FILE"
for j in $(seq 0 49); do
  ./sweep sweep "$N" "$FILE" "$((j*20000000+1))" "$(((j+1)*20000000-1))"
done
./sweep summary "$N" "$FILE"
sha256sum "$FILE"
python3 inverse.py
