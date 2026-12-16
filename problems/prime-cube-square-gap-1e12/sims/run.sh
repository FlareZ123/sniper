#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
g++ -O3 -march=native -fopenmp -std=c++17 sweep.cpp -o sweep
export OMP_NUM_THREADS="${OMP_NUM_THREADS:-4}"
{
  ./sweep 1000000 1000000000
  ./sweep 1000000001 100000000000
  for j in $(seq 1 9); do
    ./sweep "$((j*100000000000+1))" "$(((j+1)*100000000000))"
  done
} | tee actual.txt
diff -u replay.txt actual.txt
python3 verify.py actual.txt
