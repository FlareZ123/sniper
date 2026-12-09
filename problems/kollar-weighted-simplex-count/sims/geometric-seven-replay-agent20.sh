#!/bin/bash
set -eu
cd "$(dirname "$0")"
g++ -O3 -std=c++17 -DGEO_BITS=40 geometric-ratio-tree-agent20.cpp -o geo40
g++ -O3 -std=c++17 geometric-ratio-tree-agent20.cpp -o geo56
g++ -O3 -std=c++17 -DGEO_BITS=40 geometric-gap-band-agent20.cpp -o band40
./geo56 7 0 1 5 5 200000
./geo56 7 1 2 5 15 100000
for m in 2 4; do for s in '0 1' '1 0'; do ./geo56 7 $m $((m+1)) 5 10 80000 $s; done; done
./geo56 7 3 4 5 12 300000
for m in 5 6 9 10 11 12 13 14; do ./geo40 7 $m $((m+1)) 5 12 400000; done
./geo40 7 8 9 7 12 400000 0 1
./geo56 7 8 9 5 10 80000 1 0
for m in 18 19 20 21 22 23 25 26 27 28 29 30; do ./geo40 7 $m $((m+1)) 5 10 400000; done
for m in 36 37 39 50 51 63; do ./geo40 7 $m $((m+1)) 5 10 250000; done
for m in 38 40 41 42 43 44 45 46 47 52 53 54 55 56 57 58 59 60 61 62; do ./geo56 7 $m $((m+1)) 5 8 60000; done
for m in 7 15 17 24 31 33 34 35 48 49; do ./geo40 7 $m $((m+1)) 5 10 200000 1 0; done
for m in 24 34 35 49; do ./geo40 7 $m $((m+1)) 6 11 300000 0 1; done
for m in 7 15 17 31 33 48; do ./geo40 7 $m $((m+1)) 6 11 300000 0 1 2 0; done
for m in 33 48; do ./geo40 7 $m $((m+1)) 6 11 300000 0 1 0 2; done
for m in 7 15 17 31; do ./geo40 7 $m $((m+1)) 8 13 600000 0 1 0 2; done
for s in '1 2' '2 1'; do ./geo40 7 16 17 6 11 300000 $s; done
GAP_BAND=0 ./band40 7 32 33 6 11 300000
GAP_BAND=1 ./band40 7 32 33 6 11 300000
GAP_BAND=2 GAP_DOMINANT=1 ./band40 7 32 33 6 11 300000
./geo40 7 64 128 4 4 4000
./geo56 8 0 1 5 5 200000
