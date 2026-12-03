# Exact index-eight extension, totals 381–400

Agent28, issue #2280, 2026-12-03. Reuse the exact pinned source and reductions from [index8 lower](index8-lower-agent28.md): gzip source blob 409b561e4b7265460f5eb744b561a2d2e519bd41, decompressed Git blob 54cf0dc56d746a8669a70d0c413401d6cf195766. Compiled with g++ -O3 -std=c++17, assertions enabled.

Run eight disjoint shards, ./index8 400 j j 381 for j=1..7 and ./index8 400 8 511 381. This is a new range; all multiplicity profiles permitted by the bounded-box filter are enumerated, including the first one-double profile at total 383.

```
COMPLETE 400 1 1 minN 381 en 1866502 gcd 0 side 1419792 del 303886 vertex 99016 shortcert 35671 walk 8135 shortsum 1 deferred 1 vertex_calls 1268764 memo 1150526 lp 709002 pivots 16190012 walkpivots 8436
COMPLETE 400 2 2 minN 381 en 1758836 gcd 0 side 1538543 del 155965 vertex 39599 shortcert 19304 walk 5425 shortsum 0 deferred 0 vertex_calls 688865 memo 563751 lp 316793 pivots 6546504 walkpivots 5439
COMPLETE 400 3 3 minN 381 en 999987 gcd 0 side 819089 del 138171 vertex 26716 shortcert 12304 walk 3707 shortsum 0 deferred 0 vertex_calls 512979 memo 386584 lp 229244 pivots 4428666 walkpivots 3737
COMPLETE 400 4 4 minN 381 en 1046364 gcd 0 side 937950 del 80501 vertex 15837 shortcert 9618 walk 2458 shortsum 0 deferred 0 vertex_calls 361382 memo 258485 lp 135828 pivots 2527843 walkpivots 2458
COMPLETE 400 5 5 minN 381 en 503669 gcd 0 side 393949 del 79664 vertex 20110 shortcert 7848 walk 2098 shortsum 0 deferred 0 vertex_calls 365343 memo 252910 lp 141247 pivots 2613422 walkpivots 2098
COMPLETE 400 6 6 minN 381 en 487073 gcd 0 side 437205 del 38892 vertex 5834 shortcert 3834 walk 1308 shortsum 0 deferred 0 vertex_calls 168406 memo 103685 lp 56197 pivots 949425 walkpivots 1314
COMPLETE 400 7 7 minN 381 en 260585 gcd 0 side 201406 del 44656 vertex 9110 shortcert 4247 walk 1166 shortsum 0 deferred 0 vertex_calls 205268 memo 122650 lp 73003 pivots 1251779 walkpivots 1182
COMPLETE 400 8 511 minN 381 en 719094 gcd 0 side 612751 del 80691 vertex 16554 shortcert 7449 walk 1649 shortsum 0 deferred 0 vertex_calls 411098 memo 212324 lp 130617 pivots 2065237 walkpivots 1649
```

Total 7,642,110 new collision-free candidates. The one deferred candidate was the squarefree support (1,11,13,15,22,41,94,190), total 387, with 98,275 other supported partitions. A targeted exact LP walk from the same source with 10,000 instead of 100 allowed pivots finds this seven-term positive representation (rows in displayed support order):

```
  5805/56502 : 7 0 0 0 0 0 0 2
 15867/56502 : 1 2 3 0 0 1 1 1
   387/56502 : 0 24 4 2 0 1 0 0
  7353/56502 : 0 0 1 6 0 0 1 1
 11610/56502 : 0 0 0 1 4 0 1 1
 10062/56502 : 0 1 0 0 1 4 0 1
  5418/56502 : 0 1 0 0 0 0 4 0
```

All numerator weights are positive and sum to 56502. Each row has exact weighted total 387, differs from the center, and the numerator-weighted sum in every column is 56502. Direct integer verification passed. Thus this partition has index at most seven, so all shards are resolved.

Combined with the prior exact exclusion through 380, **N_8>=401**. The first one-double profile transition has been crossed; no finite index at least eight occurs in the searched range. The exact minimum and independent review remain open. This is not a new original solution.
