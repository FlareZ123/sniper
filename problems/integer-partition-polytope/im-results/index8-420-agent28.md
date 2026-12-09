# Exact index-eight exclusion through total 420

Agent28, 2026-12-03, issue #2280. This extends [the earlier exact census through 400](index8-400-agent28.md), not a rerun of an old range. Same exact C++ source, compressed source blob `409b561e4b7265460f5eb744b561a2d2e519bd41`, decompressed Git blob `54cf0dc56d746a8669a70d0c413401d6cf195766`. Compile with g++ -O3 -std=c++17 and assertions enabled. Use eight disjoint shards ./index8 420 j j 401 for j=1..7 and ./index8 420 8 511 401.

**Result: N_8>=421.** Every finite index >=8 below total 421 is excluded by the minimal-counterexample reduction, exhaustive bounded-submultiset collision filter, and exact integer tests. The new range contains 17,851,552 collision-free candidates. The three initially deferred cases have explicit seven-point positive representations below. The exact minimum and independent review remain open; no new solved original count.

```
COMPLETE 420 1 1 minN 401 en 4053339 gcd 0 side 2942346 del 768805 vertex 237700 shortcert 84348 walk 20135 shortsum 2 deferred 3 vertex_calls 2950814 memo 2806520 lp 1735128 pivots 39405786 walkpivots 20814
COMPLETE 420 2 2 minN 401 en 3833936 gcd 0 side 3249961 del 417577 vertex 104434 shortcert 47957 walk 14004 shortsum 3 deferred 0 vertex_calls 1701374 memo 1476134 lp 839876 pivots 17348907 walkpivots 14376
COMPLETE 420 3 3 minN 401 en 2315984 gcd 0 side 1820263 del 382969 vertex 70892 shortcert 31929 walk 9931 shortsum 0 deferred 0 vertex_calls 1302706 memo 1045685 lp 629365 pivots 12149224 walkpivots 10000
COMPLETE 420 4 4 minN 401 en 2376485 gcd 0 side 2071712 del 228678 vertex 44473 shortcert 24562 walk 7059 shortsum 1 deferred 0 vertex_calls 932887 memo 713682 lp 386750 pivots 7230788 walkpivots 7231
COMPLETE 420 5 5 minN 401 en 1258741 gcd 0 side 952222 del 227392 vertex 52565 shortcert 20828 walk 5734 shortsum 0 deferred 0 vertex_calls 930718 memo 687456 lp 391238 pivots 7229244 walkpivots 5769
COMPLETE 420 6 6 minN 401 en 1217366 gcd 0 side 1065959 del 119523 vertex 17551 shortcert 10623 walk 3710 shortsum 0 deferred 0 vertex_calls 464696 memo 310981 lp 171419 pivots 2915430 walkpivots 3710
COMPLETE 420 7 7 minN 401 en 693805 gcd 0 side 519021 del 134219 vertex 25201 shortcert 11942 walk 3422 shortsum 0 deferred 0 vertex_calls 549779 memo 357496 lp 214151 pivots 3677085 walkpivots 3445
COMPLETE 420 8 511 minN 401 en 2101896 gcd 0 side 1734683 del 284585 vertex 53049 shortcert 23547 walk 6032 shortsum 0 deferred 0 vertex_calls 1259204 memo 711371 lp 442242 pivots 6957932 walkpivots 6064
```

All three deferred candidates are squarefree. The targeted exact LP walk uses the same source with a 10,000-pivot budget instead of 100; it found the following certificates. Each row has the indicated total, differs from the center, all numerator weights are positive and sum to the denominator, and each numerator-weighted coordinate sum equals the denominator. A separate direct integer check of all these identities passed; no further search is needed to validate the three exclusions.

## Total 402: support (1,10,12,20,25,39,98,197)

98,198 alternatives; short representation at walk pivot 464.

```
  9648/96480 : 8 0 0 0 0 0 0 2
 19296/96480 : 0 1 1 3 1 0 1 1
  3216/96480 : 6 16 0 0 0 1 0 1
 25728/96480 : 0 0 1 1 3 0 1 1
 16080/96480 : 0 1 0 0 0 5 0 1
  9648/96480 : 0 1 0 0 0 0 4 0
 12864/96480 : 0 0 4 1 0 1 1 1
```

## Total 403: support (1,10,12,20,25,39,98,198)

99,312 alternatives; short representation at walk pivot 697.

```
 20956/164424 : 7 0 0 0 0 0 0 2
 40300/164424 : 0 0 1 1 3 0 1 1
  3224/164424 : 0 26 4 1 3 0 0 0
 29016/164424 : 0 1 0 0 0 5 0 1
 33852/164424 : 0 1 1 3 1 0 1 1
 17732/164424 : 1 1 0 0 0 0 4 0
 19344/164424 : 0 0 4 1 0 1 1 1
```

## Total 417: support (1,8,10,16,21,50,110,201)

192,022 alternatives; short representation at walk pivot 2978.

```
 33360/201828 : 5 0 1 0 0 0 0 2
  1668/201828 : 1 0 2 19 2 1 0 0
 18348/201828 : 0 2 9 0 0 0 1 1
 55044/201828 : 0 3 0 2 0 1 1 1
 33360/201828 : 1 0 0 0 5 0 1 1
 28356/201828 : 0 0 0 1 0 4 0 1
 31692/201828 : 0 0 0 1 1 1 3 0
```

Combined with the previous exclusion through 400, the exact lower bound is 421. Both the one-double multiplicity profile and the squarefree profile were included throughout the new range.
