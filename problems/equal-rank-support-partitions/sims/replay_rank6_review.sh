#!/usr/bin/env bash
set -euo pipefail
ROOT="problems/equal-rank-support-partitions/sims"
lean "$ROOT/RankSixWitness14.lean"
python3 "$ROOT/rank6_witness42.py"
python3 "$ROOT/rank6_isolated_augmentation_agent14.py"
g++ -O3 -std=c++17 -Wall -Wextra -pedantic "$ROOT/rank56_closure42.cpp" -o "$RUNNER_TEMP/rank56_closure42"
"$RUNNER_TEMP/rank56_closure42" 5
"$RUNNER_TEMP/rank56_closure42" 6
