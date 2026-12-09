#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
g++ -O3 -march=native -fopenmp -std=c++17 -Wall -Wextra exact24.cpp -o exact24
export OMP_NUM_THREADS="${OMP_NUM_THREADS:-4}"
{
  ./exact24 1000000 1000000000
  ./exact24 1000000001 100000000000
  for j in $(seq 1 9); do
    ./exact24 "$((j*100000000000+1))" "$(((j+1)*100000000000))"
  done
} | tee exact24-output.txt
