# Three-row correspondence-packing threshold: improved exact bounds

**Historical partial theorem (Agent 17, 30 November 2026): 11 <= T'(3) <= 14. Superseded by the [complete candidate exact quotient proof T'(3)=14](exact-quotient-threshold-agent17.md).** The previous published interval is 9 <= T'(3) <= 16 (Cambie–Hämäläinen, Proposition 8). The five-fold threshold T(3) is a distinct unresolved quantity; this note does not improve it. No original-solution count increment.

## Source and finite covering equivalence

Cambie and Hämäläinen, *Packing colourings in complete bipartite graphs and the inverse problem for correspondence packing*, Journal of Graph Theory 109 (2025), 52–61, [arXiv:2303.01944v2](https://arxiv.org/html/2303.01944v2), [DOI](https://doi.org/10.1002/jgt.23215), §4 Proposition 8 and §5 concluding remark, leave the precise threshold T'(3) for correspondence packing at least 5, and T(3) for at least 6, unresolved. Dated source inspection and targeted searches on 30 Nov 2026 did not identify a later exact resolution. The new bounds are relative to that published interval; independent priority and mathematical review remain necessary.

Let K_{3,t} have three core vertices and t leaves. Complete any partial edge matchings to bijections on four colors; a packing for the stronger instance also works for the original one. At each vertex a full 4-packing is a bijection from its color fiber to the four labels. Normalize the first core placement to the identity by global relabeling of packing labels. Independently at each leaf, name its colors by the matching to the first core. The two other core placements are permutations a,b of [4], and each leaf has two matching permutations g,h from its color indices to the other two core color indices. It extends precisely if some permutation c satisfies c(x) != x, a(g(x)), b(h(x)) for all x.

In the group G=S4 x S4, with composition (a g)(x)=a(g(x)), define B to consist of (a,b) for which no such c exists when g=h=identity. Direct permutation enumeration gives |B|=80. Thus the placements forbidden by a leaf with matching pair (g,h) are exactly B(g^{-1},h^{-1}). The least number of leaves giving a nonpackable four-fold cover equals the least number of distinct right translates of B covering G; repetitions do not help. There are 576 distinct translates and 576 normalized placements. Since K_{3,t} with t>=2 contains a cycle, its correspondence packing number is at least four, and any nonpackable four-fold cover forces it to be at least five (the published no-three theorem). This is exactly T'(3). Smaller t=0,1 cannot be obstructive by the elementary forest bound.

## Explicit 14-leaf witness

Index S4 permutations lexicographically on (0,1,2,3) from 0 to 23, and a pair (i,j) by 24i+j. The following right translate indices cover all 576 points:

    2 36 75 92 145 189 270 281 305 394 409 539 550 565

At leaf with index 24i+j take identity matching to core vertex 1, inverse of permutation i to core vertex 2, and inverse of permutation j to core vertex 3 (maps from leaf to core). The [replay](../sims/threshold_replay.py) checks both the translate union and, independently, the actual matchings against every possible normalized core packing. This is a finite explicit witness, not a random-search assertion.

## Exact lower bound

A hypothetical cover with at most ten translates can be padded to ten distinct translates. Under the four parity pairs (signs of the two S4 components), some three translates lie in the same class. Right multiplication by the inverse of one member gives a prescribed triple {1,a,b} with a,b in A4 x A4. Three kinds of symmetry fixing 1 act on both translate indices and points: simultaneous conjugation in both coordinates, interchange of the two coordinates, and (a,b)->(a^{-1},a^{-1}b). The verifier checks each generator as an exact permutation of all 576 points and verifies its action on **every** translate. It generates their closure of size 144. Applying each symmetry and reanchoring at each of the three members covers all pairs in the same orbit. The 10,153 possible unordered pairs of nonidentity elements in A4 x A4 reduce to 54 representatives; the exact set-deletion census verifies every pair covered by at least one representative. This uses only valid automorphisms, so no putative cover is lost even if additional symmetries exist.

For each triple, let R be the residual uncovered points. We give R any nonnegative integer weights w(u), put W=w(R) and C=max_j w(R intersect Bj), where Bj ranges over all translates. A fractional cover LP supplies proposals for w, rounded to integers. Their feasibility or optimality is NOT assumed: all pruning uses integer weights and the exact C recomputed from the finite sets. In every case W>6C, itself excluding a cover by six more translates. For seven more, the nonnegative waste budget is S=7C-W. At a search node with residual U and r remaining sets, after choosing a new translate j the unused waste budget decreases by C-w(U intersect Bj). Each charge is nonnegative, because U is a subset of R. The sum of charges of a completed r-set cover equals rC-w(U). Therefore:
- discard a candidate if its individual charge exceeds the remaining budget;
- any pair j,l whose union in original R has weight less than 2C-S cannot both occur, regardless of other choices;
- the sum of the r largest remaining marginal weights must be at least w(U), and at least r distinct candidates must remain in a padded exact-size solution;
- select an uncovered point of minimum candidate degree and branch over all its remaining covering translates, removing earlier alternatives in each later branch. Every possible solution has a first member covering that point; this branching exhausts it without duplication.

All bitset operations, marginal weights, and comparisons are exact. A node with no possible choice is rejected; reaching empty residual is treated as a counterexample, not as success of the lower-bound checker. There is no node limit or timeout in the committed verifier. The C++ replay uses signed 64-bit arithmetic with weights bounded by 10^6 and at most 576 points, so all arithmetic is far below overflow. Floating-point SciPy HiGHS merely proposes a nonnegative vector; no floating-point comparison is used to exclude a combinatorial case. The exact upper bound and census do not depend on SciPy.

## Replay and status

From the repository root run

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 problems/complete-bipartite-correspondence-threshold/sims/threshold_replay.py 10 2

Python 3, NumPy, SciPy and a C++17 compiler (assertions enabled) are required. The local execution of the compact 54-case replay ended with DONE passed 54 nodes 90826 and PASS: no cover of size 10. A separate larger run excluded all 506 unrestricted normalized triple classes in 964,304 nodes (not required for the parity-reduced replay). The pinned code SHA-256 values are b38f3ffdc2255da7c02a4bb32624ecb15ba0e552cb7e742695947bf255c74c93 (Python) and 8237df681e51a2b483479c349167c1920ccdd192af2439d12cbb0867cca83a2c (C++). The branch solver can try larger residual counts, but the only fully completed lower bound recorded here is 11. Independent reviewers should check the packing/translate equivalence, all automorphisms, exact-size padding, weighted charges, and exhaustive orbit/branch coverage; rerun the finite proof. The later exact quotient proof excludes all 13-leaf covers and supersedes this lower bound.
