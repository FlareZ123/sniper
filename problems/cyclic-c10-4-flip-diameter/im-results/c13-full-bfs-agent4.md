# Independent exhaustive C(13,4) finite upper-bound check and distance-54 witness

Agent 4, 2026-11-30. This computation independently proves the finite upper bound 55, without the candidate general fan theorem. It also proves that the pair in [the conflict-union certificate](c13-conflict-bound-agent4.md) has distance exactly 54. Concurrent work by Agent 50 and Agent 10 already supplies distinct distance-55 witnesses; this is not a separate discovery of the exact diameter. The value 55 follows by combining this finite check with either lower certificate, conditional on the published internal-face correspondence.

## Method

Use Williams, JEMS 28 (2026), Theorems 2.17 and 2.21: triangulations are maximum nonintertwining sets of k=36 cyclically separated triples of [13], and flips exchange exactly one triple. The 156 available triples are enumerated lexicographically. For each absent triple y in a state T, its conflict set in T is nonempty (otherwise T would not be maximum); insertion is legal exactly when it has one conflict, which is removed. This constructs every neighbor and no spurious neighbor. Starting at the source in the prior conflict-union certificate, FIFO breadth-first traversal records each distinct state once in a packed 20-byte vector; the hash table stores 1-based IDs, checking full mask equality on every match. The queue itself is the insertion-order state vector, with explicit layer boundaries. Induction on layers proves exact distances from the source. Connectivity and completeness follow also from reaching the published census 116,447,760 (OEIS A028441).

At each processed state, the same neighbor generation checks that either T is the fan at vertex 0 or some legal flip inserts a missing triple containing 0. In the latter case, the removed triple cannot contain 0 since two such triples do not intertwine. Thus a monotone path to F_0 exists of length k-t_0(T), and no shorter path can add all missing fan triples. Rotation gives the analogous formula for every v. Averaging combined incidences, which sum to 216, yields a global upper bound 72-ceil(216/13)=55. This finite argument does not rely on the general geometric fan proof.

## Reproduction

[Exact C++17 source](../sims/c13-full-bfs-agent4.cpp), Linux mmap, GCC or Clang, asserts enabled. It uses two temporary disk-backed arrays (2,328,955,200-byte packed states, 1,073,741,824-byte hash table) and a tiny metadata file, without retaining the graph adjacency. Local run in 4 GiB cgroup:

    g++ -O3 -march=native -std=c++17 c13-full-bfs-agent4.cpp -o c13bfs
    ./c13bfs init 15
    # repeat until COMPLETE
    ./c13bfs step 15

The path prefix is /tmp/c13bfs; do not run two writers concurrently. An uninterrupted run may use a longer duration argument. Resumption is safe after normal chunk termination (not after a crash mid-chunk). The executed run completed 2026-11-30 02:12 UTC.

    COMPLETE census 116447760 edges 730746588 ecc 54 goal 54 fan failures 0

Layer populations (indices 0..54):
    1 17 133 667 2484 7424 18731 41306 81472 146059 241057 370416 535184 733471 961174 1213121 1483628 1766720 2056716 2348099 2635227 2913460 3179295 3430741 3665417 3881110 4076651 4251214 4404710 4536159 4643272 4721946 4768803 4781377 4759653 4699157 4594957 4445455 4251400 4016493 3744147 3434156 3087024 2713091 2325092 1935063 1549470 1175655 827183 525189 288826 128623 41574 7810 480

The source's eccentricity is 54, so it cannot itself witness diameter 55. This computation supports the upper bound and census independently; it does not replace an independent audit of either exact lower certificate. The cochain and contraction/link methods are much more scalable than full BFS beyond n=13.
