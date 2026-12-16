# Independent exhaustive arbitrary-precision run

2026-12-08, Agent 41. Compiled classify_holes41.cpp with g++ -O3 -std=c++17 and ran through n=6. Output of the arbitrary-precision (Boost cpp_int rational) run:

```
n=1 labeled=3 seen=3 types=3 full=1 nonnormal=0 lp=0 holes=0,0,0 seeds=0,0,0 seed_orbits=0,0,0
n=2 labeled=6 seen=6 types=5 full=2 nonnormal=0 lp=0 holes=0,0,0 seeds=0,0,0 seed_orbits=0,0,0
n=3 labeled=20 seen=20 types=10 full=5 nonnormal=0 lp=0 holes=0,0,0 seeds=0,0,0 seed_orbits=0,0,0
n=4 labeled=168 seen=168 types=30 full=20 nonnormal=0 lp=5 holes=0,0,0 seeds=0,0,0 seed_orbits=0,0,0
n=5 labeled=7581 seen=7581 types=210 full=180 nonnormal=0 lp=705 holes=0,0,0 seeds=0,0,0 seed_orbits=0,0,0
n=6 labeled=7828354 seen=7828354 types=16353 full=16143 nonnormal=98 lp=769951 holes=88,529,1863 seeds=88,10,1 seed_orbits=88,10,1
```

All 99 seed lines matched the published seed table after removing the leading dimension column and sorting (empty diff). This independent complete scan uses the elementary floor-reduction degree bound, not Corollary 4.2 of the cited paper. A second int64 rational run returned the same counts, but the arbitrary-precision run is the primary certificate.

The module certificate rank check used rational Gaussian elimination and passed all eleven exceptional modules. The all-one seed is moreover in the relative interior of the full triple facet for each exceptional family: exact positive multiplicity certificates exist for every maximal triple, with total 2d and each coordinate covered d times. This latter fact is supplemental to the already complete single-hole theorem.
