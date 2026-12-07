# Reproduction and author-run counts

Compile each C++ source with g++ -O3 -std=c++17. In the sims directory:

    for c in 3 5 7 11 13 17 19; do
      ./qr "$c" 1000000 > "qr$c-1e6.out"
      ./triples "$c" 3 1000000
    done
    python3 finish-small.py
    ./repeat 1000000 3 5 7 11 13 17 19 23 29 31 37 41 43 47 53 59 61 67 71 73 79 83 89 97 101

Author-run triple counts (c, inert-largest-primes, products, same-sign distinct semiprime cofactors, first remaining prime passes):
3 39278 1414828 11472 1
5 39286 247320 1521 0
7 39321 1107924 7751 1
11 39327 3313847 21984 1
13 39256 250976 1223 0
17 39340 1582849 8330 0
19 39307 2528008 14003 0
No final triple hit.

Allowed split-prime records (c: p, d, delta, residues):
3: none
5: 668741 334370 1 142971 191399
7: 247717 247716 1 9829 237887
11: 389 195 -1 79 116
13: 433 217 -1 92 125; 601 600 1 251 349; 182549 182548 1 85447 97101
17: none
19: 410629 205315 -1 59729 145586

Semiprime candidate counts by c: 0,0,0,812,928,0,2; all fail inert local test.
Two-split-prime triple candidates: only c=13 (8), all fail inert local test.
Repeat scan: 78496 prime-index evaluations per c, one hit c=83,p=23 (inert).
All counts are author-level, no independent certification.
