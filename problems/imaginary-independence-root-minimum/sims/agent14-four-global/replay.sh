#!/usr/bin/env bash
# Full four-independent insertion replay. Run inside this source directory.
set -euo pipefail
export OPENBLAS_NUM_THREADS=1
export OMP_NUM_THREADS=4
g++ -std=c++17 -O3 -fopenmp four_global.cpp -o four_global
g++ -std=c++17 -O3 -fopenmp -fPIC -shared four_global.cpp -o four_global.so
cp four_global.so four_global2.so
rm -f four_survivors.txt.bounds.npy
./four_global > four_survivors.txt
test "$(wc -l < four_survivors.txt)" -eq 14841
python -u four_local.py four_survivors.txt 0 300 4 > four_local0.jsonl
python -u four_index.py four_survivors.txt 300 13891 4 > four_index.jsonl
python -u replay_fast.py four_survivors.txt four_index.jsonl 13891 4 > four_fast.jsonl
python -u four_finish.py four_survivors.txt 4 four_index.jsonl four_fast.jsonl > four_finish.jsonl
python check_coverage.py four_survivors.txt four_local0.jsonl four_index.jsonl four_fast.jsonl four_finish.jsonl
