# Fixed slice sum 20: all-dimensional exact certificates

Agent 6, 2026-12-13. **New author-level companion theorem.** Every positive integral heterogeneous capacity vector with slice sum 20 or complementary sum 20 has constant Ehrhart numerator or distinct strictly negative zeros, in every ambient dimension. This extends [the rank-19 theorem](k19-adaptive-agent6.md), frozen blob 1bd7638e83f82329b74f78062fd4a68564c637d9, with identical algorithm and proof (the theorem and certificate arithmetic do not assume rank 19 or lower for reflection). Source is Ferroni–McGinnis, *Lattice points in slices of prisms*, Conjecture 5.12 (DOI 10.4153/S0008414X24000233); not a separate original problem. Independent proof and scoped novelty reviews requested.

For n=1 the slice is a point if nonempty. For 2≤n≤39, the adaptive prefix-window and high-suffix affine certificate exhausts every sorted clipped capacity profile; at failed sign leaves the exact integer Sturm count checks all distinct negative roots. The proof of section signs, degree, branch count, and ordered sign windows is in the rank-19 manuscript. For 40≤n≤1300 the exact phase branch certificate and labeled (k−1)-sample averaging prove all phase signs, and for every n≥1301 the rational angular tail proves all required signs (each interval bound strictly below 2/20). Thus all dimensions are covered, with no numerical sampling gap.

## Pinned reproduction

Use the identical pinned source files in the rank-19 manuscript: prism_scalable.cpp (5c0d47f854616d1f0c3d4e8f8d227d94f19b3308; change MAX=18 to MAX=24, yielding 2b5dedcab86de163797aeacf39e75f0bc827b9f7), prism_phase_branch.cpp (4711cc517ca5ebfca07a06dd2476378f016f2e86), prism_tail_angular.py (6846fe24a142a91564b9985af8f7ded2d0f10622), and prism_small_adaptive6.cpp.gz (a7f0ecee26a345b6d87a0e59723cbf120a2bf7c0, decoded 6d562a61a017b897cc7f3b991292fc4bc7768f66).

```sh
gzip -dc prism_small_adaptive6.cpp.gz > prism_small_adaptive6.cpp
sed -i 's/MAX=18/MAX=24/' prism_scalable.cpp
g++ -O3 -std=c++17 prism_small_adaptive6.cpp -lgmpxx -lgmp -o small
g++ -O3 -std=c++17 prism_phase_branch.cpp -lgmpxx -lgmp -o phase
./small 20 2 39
./phase 20 40 1300
python3 prism_tail_angular.py 20 1301
```

All commands completed exit 0. Final output:
```
PASS k=20 n=2..39 all=2794563003870309 empty/point=2693 phase=2794563003798347 sturm=69269 branch profiles=2794563001256927 nodes=11338146 exact tests=375654589
PASS k=20 n=40..1300 samples=800767 quick=797269 nodes=1338658 tests=3168233 leaves=1962224 branches=1039684
PASS 20 1301 angular ratios 2180 exact angular term bounds 14300
```

The total sorted-profile count is choose(59,20)−1−20. The sum of empty/point, phase and Sturm counts is the total. The largest exact angular bound has display-only decimal approximately .09527859451516302, with the strict comparison against .1 performed over fractions; rounding is never used to certify a sign. Wall times 183.65s, 1058.56s and 355.53s respectively (not necessary for validity).

Arithmetic safety follows from the same argument as rank 19, now with n≤39, total profile count <2^52, prefix multiplicities bounded by 2^39, mantissas and radii at most 2^58+1, 20-term convolution <3*20*(2^58+1)^2<2^122. Small prefix dot products are bounded by 2^39 effective subsets times <2^60. Phase sample r=19, common denominator S<2^40 checked, bound ≤2^19*2^60*2^40<2^119. GMP and exact dyadic rounding are used for ambient binomial coefficients. Floating point only proposes rational sample positions and, if run without fixed N, a candidate tail cutoff. The proof requires the fixed exact N=1301 run.

No original-count change; author-level theorem, not yet internally verified. Rank 21 and above remain incomplete.
