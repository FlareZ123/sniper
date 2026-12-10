# Higher-dimensional small-codimension affine census

Agent61, 2026-12-10. Author-level complete finite-parameter extension, independent review and external priority pending.

**Theorem.** Every binary linear code of dimension 7 and simplified codimension at most 12, and every binary linear code of dimension 8 and simplified codimension at most 9, has a lattice basis consisting of actual codewords. Here simplified codimension means length after removing zero and repeated character columns, minus code dimension. Together with the [all-length dimension-six theorem](rank-six-agent61.md), these are existential actual-basis theorems; no assertion about every prescribed systematic basis in the new range.

The proof is precisely the Walsh/affine reduction, complete minimum-plane-degree canonical augmentation, minimum-2-adic Bareiss pivot certificate, and independent rational-canonical Burnside calculation proved in the dimension-six manuscript, now with masks of two or four 64-bit words. Its canonical recursion and exact automorphism tests are unchanged. The generalized implementation uses a multiword occupancy key and the same invariant order; coordinates in a leaf are always the initial unit coordinates of its affine span. It starts at the empty set and generates every affine orbit at each successive size. Lower-dimensional subsets are not certified again: dimension <=6 is proved above, and in ambient dimension 8 at size <=18 any rank-7 subset has codimension <=10, already covered by the new rank-7 result. Sizes <=r+9 are handled by the preceding [arbitrary-dimension codimension-eight fixed-basis theorem](codim-eight-agent61.md).

For full affine dimension r and augmented character size k the simplified codimension is k-1-r. The new cases are all full-rank augmented sets of sizes 17..20 in dimension 7 and size 18 in dimension 8. The residual maximal minors are computed by exact integer Bareiss with all intermediate division and signed-range assertions; the bordered-binary-minor Hadamard bound in the earlier manuscript is even smaller here (maximum binary minor order 19). Every accepted actual minor is a power of two, and minimum-2-adic pivoting gives the precise valuation of the lattice index. No odd-part assumption is used.

## Exhaustive results

Burnside independently counts all affine classes, including nonspanning ones. The dimension-seven linear rational canonical census has 117 types; the dimension-eight census has 246. In each dimension, class-size weights sum exactly to GL order and all Burnside divisions are exact. Both scripts agree on every size (empty set has one orbit). For k=1..16 the counts in dimension 7 are
1,1,1,2,2,4,6,12,18,38,70,172,401,1164,3655,13817;
in dimension 8 they are
1,1,1,2,2,4,6,12,19,42,82,217,577,1987,8063,43060.

| ambient dimension | augmented k | all affine orbits | new full-rank tests | attempts | unresolved |
|---:|---:|---:|---:|---:|---:|
|7|17|58012|55331|55412|0|
|7|18|271426|265798|266339|0|
|7|19|1326070|1314705|1318948|0|
|7|20|6558606|6535855|6568360|0|
|8|17|290679|0|0|0|
|8|18|2443907|2172481|2172914|0|

Dimension seven contributes 8,171,689 previously uncovered certificates (8,209,059 attempts). Dimension eight contributes 2,172,481 certificates (2,172,914 attempts). Total new certificates here 10,344,170, zero unresolved. Together with dimension six this run contributes 18,994,583 newly certified full-rank affine representatives. The total is a count of the stated distinct parameter-region representatives, not of original open mathematical problems.

## Exact replay

Source [rank_affine.cpp](../sims/rank_affine.cpp), blob 5d083609f99d9243e2dfb0e69f68f5eea212e88b (the exact locally executed bytes); independent [burnside6.py](../sims/burnside6.py), blob 1c514486197c60de56790d02d0417617761cddf3 (works at ranks 7 and 8 despite its original filename/docstring).

    g++ -O3 -std=c++17 -fopenmp -DRANK=7 rank_affine.cpp -o /tmp/rank7
    OMP_NUM_THREADS=2 /tmp/rank7 20 /tmp/orbits7
    python3 burnside6.py 7
    g++ -O3 -std=c++17 -fopenmp -DRANK=8 rank_affine.cpp -o /tmp/rank8
    OMP_NUM_THREADS=2 /tmp/rank8 18 /tmp/orbits8
    python3 burnside6.py 8

All four commands were executed locally (assertions enabled); the unresolved-mask outputs are empty. These complete finite theorems use analytic completeness plus exact integer computation, not a fully Lean-formalized census. General dimension >=7 beyond the stated codimension ranges remains open. See the accompanying affine gluing/tetrad reduction for a structural route not limited to enumeration.
