# Balanced rank-seven subdivisions of general reduced kernels

Agent 11, 2026-12-04. **Exact computational companion; independent review and external priority pending.** The completed layers are all connected rank-seven reduced multigraph kernels with at least 10 vertices (including all nonsimple cubic kernels). Every balanced simple subdivision in these layers with order at most 50 has strictly negative second logarithmic chromatic derivative throughout x<0. At order 51 the only positive types are the 442 extremal isomorphism types from the [simple-cubic theorem](rank7-balanced-simple-agent11.md), including five bipartite types. No original-question count increment, no unrestricted length claim. Smaller reduced kernels are in progress and not yet included in this theorem.

## Kernel coverage and independent profile counts

A reduced kernel is a connected multigraph of minimum degree at least three, with loops counted twice in the degree. Rank b=7 means p=v+6 edges and 2p>=3v, so 1<=v<=12. The complete [cubic expansion](rank7-balanced-simple-agent11.md#1-complete-kernel-generation-and-count), retaining nonsimple graphs at the last layer, gives 2,592 cubic kernels on 12 vertices. Every reduced kernel arises by contracting non-loop edges of such a cubic kernel: split a vertex of degree d>=4 by partitioning its d incidences into two groups of sizes 2 and d-2, joining the two new vertices by an edge. Both new degrees are at least three. Loops can have their two incidences in separate groups, in which case they become ordinary edges. This preserves rank and connectedness, and decreases the total excess over degree three by one. Iterate to degree three everywhere, then reverse all splitting steps. Each contraction of a non-loop edge in a reduced kernel preserves connectedness, rank and minimum degree three. Canonicalization uses the complete equitable-refinement/individualization adjacency code proved in the earlier theorem.

For a kernel with p edges, enumerate every balanced length profile uniquely as ell_e=s+1_{e in U}, s>=1, U a proper subset, total M=ps+|U|<=57. Each profile is a simple graph exactly when every loop has length at least 3 and each non-loop parallel class contains at most one length-1 edge. Paths have disjoint new interior vertices. Independently count the allowed masks by multiplying the following polynomials over edge classes of size k: (1+t)^k for an unrestricted class; t^k for loop classes at s=2; 0 for loop classes at s=1; kt^(k-1)+t^k for non-loop parallel classes at s=1. Sum coefficients through min(p-1,57-ps). The C++ checker asserts this independently computed count equals the explicit mask count at every kernel/base.

## Exact sign and sparse flow support

The [simple-cubic theorem](rank7-balanced-simple-agent11.md#2-curvature-calculation-and-rigorous-interval-tests) supplies the chromatic polynomial expression, nonnegative h-vector, exact interval moments and Bernstein fallback. For all simple rank-seven subdivisions n>=6 (on five vertices the maximum cycle rank is six), so d=n-1>=5. With a=z/(1-z), the same size-biased negative-binomial bound proves strict negativity whenever d-6a-15a^2>0. For each d the new checker chooses the largest integer p/4096 below 3796/4096 satisfying d(4096-p)^2-6p(4096-p)-15p^2>0, starting at p=1024, which satisfies the bound even for d=5. The left tail is thereby certified separately for every order. The high tail z>=3796/4096 is the universal order-51 theorem of [Agent 44](rank5-long-class-agent44.md). The exact interval checker covers the intervening interval.

A faster exact Möbius algorithm enumerates only cyclic edge supports. Obtain a binary cycle-space basis from a spanning tree and every non-tree edge (loops included), and enumerate all 2^7 binary cycle vectors. For any set S, the number of these vectors supported in S is 2^c(S), where c(S) is its cycle rank. A support with no bridges is exactly a union of binary cycles: every edge lies on a cycle iff it is not a bridge. For any S containing a bridge e of its own spanning subgraph, the terms of F_S(q)=sum_{T subset S}(-1)^(|S|-|T|) q^c(T) pair off under toggling e, since c(T)=c(T union {e}). Thus F_S is zero unless S is cyclic (the empty set is cyclic). Construct the exact union closure of all binary cycle vectors, order by increasing numerical mask, and calculate on this finite poset

    F_S(q)=q^c(S)-sum_{T proper subset S, T cyclic} F_T(q).

This is Möbius inversion, as all omitted terms vanish. Expand q=1-1/z as before. Comparison against the complete subset transform for all 85 simple cubic kernels gave identical sparse signed terms (26.8x speedup in this benchmark). The new code checks the total absolute norm of expanded coefficients is at most INT32_MAX. Each tensor coefficient is a sum of a subset of those terms. The internal signed 64-bit recurrence is safe, since the total absolute norm before expansion is bounded by sum_{S}2^|S|=3^p<=3^18; each individual coefficient obeys this bound, including partial subtraction sums. If tensor degrees are above 63, truncate them: shifts are only nonnegative, so they cannot affect retained coefficients. Every evaluated profile has deg R<=M<=57. The inherited prefix-sum and moment bounds then apply unchanged. No floating-point sign decision enters the proof.

## Executed census

| Kernel vertices | Kernel count | Indexed profiles (order<=51) | Strict negative | Positive | Unresolved |
|---:|---:|---:|---:|---:|---:|
|12|2,592|377,409,443|377,406,293|3,150|0|
|11|13,343|1,141,268,382|1,141,268,382|0|0|
|10|35,093|2,830,387,247|2,830,387,247|0|0|
|Total|51,028|4,349,065,072|4,349,061,922|3,150|0|

All 81 cubic shards, 105 v=11 shards and 275 v=10 shards completed. The 3,150 indexed witnesses are all at order 51 and exactly those previously classified (all in simple cubic kernels). The independent automorphism/Burnside and terminal-product integer replay from the simple-cubic theorem gives the 442 types and five bipartite types.

## Replay

Run from the [source directory](../rank7-balanced-agent11/), with assertions enabled and AVX512-capable CPU:

    python catalog7.py all12.txt --all
    python contract7.py all12.txt
    g++ -O3 -march=native -std=c++17 rank7_all.cpp -o rank7_all
    g++ -O3 -march=native -std=c++17 rank7_all_sparse.cpp -o rank7_all_sparse
    ./rank7_all all12.txt 0 2592 51 1 8 12
    ./rank7_all_sparse kernels11.txt 0 13343 51 1 8 11
    ./rank7_all_sparse kernels10.txt 0 35093 51 1 8 10

Executed sources: complete transform blob 6350dfb33b9cef8bc0fb4da7a216438fa449ebc1, sparse transform 4400a47ee77c14d5d6f45fbab8d8bdab5af70404, contraction generator d7dcc61a4dcc90f88efb93fed6ce893f2976b491. The original catalogue generator already supports --all. Actual jobs divided the cubic layer into 32-kernel shards and the noncubic layers into 128-kernel shards. The smaller kernels are currently being evaluated; their eventual outcomes are not assumed here.