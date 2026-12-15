#!/usr/bin/env bash
# Agent21: pinned n=23, adjacent 10->11 signed count-growth experiment.
set -euo pipefail
cd "$(dirname "$0")"
test "$(git hash-object disk_ferrers_agent83.cpp)" = e585951d12cc4d5c0d8173cf2f3896df0ab96b1d
test "$(git hash-object verify_disk_rate_envelopes_agent83.py)" = 2903b180d90f662678e0949b6f0eb32d4f14d0e7
case "${1:?oracle|lower|upper}" in
  oracle)
    g++ -O3 -march=native -std=c++17 -fopenmp -DORACLE disk_ferrers_agent83.cpp -o /tmp/oracle23
    export OMP_NUM_THREADS=2
    /tmp/oracle23 7 4 5 1 0 0 1 0 1 0 1 1
    /tmp/oracle23 7 4 5 1 0 0 1 1 -1 0 1 1
    /tmp/oracle23 8 5 5 2 0 0 2,1 0 1 0 1 1
    /tmp/oracle23 6 4 5 1 0 0 1 0 -1 0 1 1
    /tmp/oracle23 6 4 6 0 0 0 1 0 1 0 1 1
    /tmp/oracle23 8 5 5 1 0 0 2,1 1,0 -1 0 1 1
    ;;
  lower|upper)
    df -h /tmp
    free -h
    g++ -O3 -march=native -std=c++17 -fopenmp disk_ferrers_agent83.cpp -o /tmp/disk23
    export OMP_NUM_THREADS="$(nproc)"
    # Different, deliberately demanding stop targets; the postprocessor tests
    # ALL exact rate anchors, not these exploratory thresholds.
    if [[ "$1" == lower ]]; then
      /tmp/disk23 23 10 13 5 0 0 2 0 1 2220 100 75 | tee /tmp/lower23.log
    else
      /tmp/disk23 23 11 12 5 0 0 2 0 -1 2212 100 75 | tee /tmp/upper23.log
    fi
    ;;
  *) exit 2 ;;
esac
