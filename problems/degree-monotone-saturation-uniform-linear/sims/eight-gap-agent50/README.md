# Exact replay: A50 eight-path gap and small-order census

Python 3 + NetworkX 3.6.1; g++ C++20; Lean 4.36.0-rc2. All five source blobs are identical to the locally tested files.

    python cubic8_50.py 8 cubic8.json
    python quartic8_50.py
    python eight_seed50.py
    lean CLZEight50.lean
    g++ -O3 -std=c++20 small_census50.cpp -o /tmp/clz-small50
    /tmp/clz-small50 9 55
    /tmp/clz-small50 11 17

Cubic graph counts 1,1,2,6,10,29,64,53,43,47,42,43,36,35,26,22,13,10,5,3,1,1; 27 surviving stub assignments, 22 rows. Quartic graph counts 1,1,2,6,21,78,353,324,403,496,650,846; 222560 open profiles, 12741 survivors, exactly two singleton cap overflows by one unit; all 10 closed HH survivors within 13E. All 3507 seed and pair-union nonedge tests PASS. All nine printed Lean declarations use only propext and Quot.sound; no sorry or native_decide.

Small-order census independent of the graph atlas: generate all one-vertex extensions of canonical representatives with edge cap, retaining exact canonical masks obtained by invariant neighbor-color refinement and all permutations within refined cells. Invariance makes every isomorphism class have one canonical mask; equal masks give actual isomorphism. Prune partial mask only if >= known minimum (future bits nonnegative). Edge cap hereditary by vertex deletion. Thus exhaustive up to cap. DFS visits every simple path in the directed weakly increasing adjacency, recalculating all degrees for every insertion. 64-bit masks fit for n<=11; each 4-bit neighbor-color count <=10. The full n<=9 class counts are 1,2,4,11,34,156,1044,12346,274668. At n=10 with cap 17, 906265 classes; n=11 cap 17, 4146028 classes. Minima:
| n | h(n,6) | h(n,7) | h(n,8) | h(n,9) | h(n,10) | h(n,11) |
|---|---:|---:|---:|---:|---:|---:|
|6|14||||||
|7|13|12|||||
|8|12|15|19||||
|9|12|15|19|27|||
|10|15|17|16|>17|>17||
|11|16|>17|>17|>17|>17|>17|

Witness masks (same bit convention as Python): h(7,7)=12 mask1927971, h(8,7)=15 mask261768377, h(9,7)=15 mask52505876114, h(10,7)=17 mask31392054540803, h(10,8)=16 mask31115059402324. These finite reversals do NOT refute eventual Problem 4. The proof of the next eventual strict comparison is in the companion manuscript. This C++ enumeration is exact but not a kernel certificate; separate checked isomorphism-table Lean work handles order six and aims for seven.

SHA256 of source files:
40377a49882c269007bc6d385d39dfe40032341f424f14608da0ef61aa7b4c8f CLZEight50.lean
a8db8c4a0c97bf31f7b4a20261c81f55a97496214feb3ba6c258ea34d96d5a8d cubic8_50.py
3a5e552db97fe27cab735df155fbead0ccb5cbbe6b93480725be8d387ffc5455 quartic8_50.py
3439dd23f3abcc8e9513ff5033428812287220a491498bf17afcec7f1365e467 eight_seed50.py
527fbea4484d4557a0111c42e43c660a41d51b322d0b1610f7d1728f4b03e2f8 small_census50.cpp
