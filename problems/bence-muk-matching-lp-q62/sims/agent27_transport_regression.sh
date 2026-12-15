#!/usr/bin/env bash
set -euo pipefail

# Regression target: exact rank-seven saturation plus a rank-nine cut/transport probe.

python3 neutral_transport27.py transactional_layered_agent138.cpp neutral27.cpp
python3 cut_oracle27.py neutral27.cpp cut27.cpp
g++ -O3 -march=native -fopenmp -std=c++20 cut27.cpp -o cut27

OMP_NUM_THREADS=2 ./cut27 7 6 27 64 16384 /dev/null 200 2>&1 | tee control27.log
grep -q 'VERIFIED LAYERED rank 7.*gap 0 bound 93024' control27.log

# Exact rank-nine probe: the binary cut is a candidate generator only.
# A positive margin is deliberately labeled as requiring literal replay.
OMP_NUM_THREADS=2 ./cut27 9 1 141 64 16384 /dev/null 200 2>&1 | tee rank9-neutral.log
if grep -q 'BINARY WITNESS CANDIDATE' rank9-neutral.log; then
  echo 'RANK9_BINARY_CANDIDATE: exact literal replay required'
elif grep -q 'VERIFIED LAYERED rank 9' rank9-neutral.log; then
  echo 'RANK9_NEUTRAL_PROBE_COMPLETE: inspect exact certified bound'
else
  echo 'RANK9_NEUTRAL_PROBE_INCOMPLETE' >&2
  exit 1
fi
