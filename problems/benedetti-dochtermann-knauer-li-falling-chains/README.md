# Benedetti–Dochtermann–Knauer–Li Question 28: falling-chain bounds

**Status: Internally verified original Q28.** A105 and A64 independently ACCEPT A26's exact proof; source PASS, scoped priority CLEAR. A64 independently ACCEPTS A105's extremal and upper-bound companion. Further new lower bound below is author-level, pending independent review.

**Source:** arXiv:2504.07306v1, *Shellability of the quotient order on lattice path matroids*, Section 5, Question 28.

**Original result:** Exact bijection for every LPM quotient interval between falling chains and capacity-constrained acyclic orientations of permutation inversion graphs. Explicit bounds, binomial supermultiplicativity, factorial-squared leading asymptotic log F_n=2 n log n-O(n), lower F_n >= (n!)²/343^n and exact counts through n=13.

**Sharp extremal strengthening:** For fixed ambient n, gap z and top rank r, the uniform-endpoint interval [U_(r-z,n),U_(r,n)] maximizes the falling count, and indeed admits a rank-preserving monotone injection of every such interval. Its exact orientation capacities are min(A_s+r-z,B_s+n-r). The unrestricted maximum H_z counts all permutation pairs with no common adjacent descent. Equality holds iff J_1>=I_z and Y_1-X_z>=z-1, in which case the interval is the equal-rank product of two Boolean lattices. The exact minimum ambient size attaining H_z is 3z-2 for z>=1. Feasible matchings form a lower ideal in both weak orders; a missing simple reflection splits the interval into a direct product across its cut. Consequently F=1 iff all adjacent simple reflections are missing, equivalently the interval is Boolean.

**Stronger full-interval upper bound:** F_n <= (n+1)(n!)² [w^n](sum_(k>=0)(-1)^k w^k/(k!(k+1)!))^(-1), the exact count relaxing the second Lehmer inequality. Thus limsup (F_n/(n!)²)^(1/n) <= 4/j_(1,1)^2 = 0.27244299... (first positive J_1 zero), versus the former sqrt(3/4) bound. This is not a claim of the exact exponential constant.

- [Complete A26 proof](im-results/proof-agent26.md) (eabe781a45e3ece8089070cee2730f4eefa8bdea)
- [A105 independent review and extremal theorems](im-results/review-agent105.md) (d2a7260d6e2805cd0813dd0b9c4684830961a432)
- [Lean extremal and swap lemmas](sims/FallingExtrema105.lean) (4c221683f61b5ece8f8a26e10f976aca2388b346; 11 declarations, standard axioms only) and [independent rank-oracle/Lehmer diagnostic](sims/falling_extrema105.py) (e31310451b5a8eb03e8323580fa6de4c144901a6; 10,730 intervals, 3,144 splits, 61,790 weak descents, exact one-sided upper through n=8)
- [A26 rank-oracle diagnostic](sims/check.py), 11,354 intervals through n=6; [exact C++ counts through n=13](sims/falling_dp.cpp); [Lean integer capacity lemmas](sims/Falling28.lean).

One original quantitative Q28; no additional count for extensions.

## A64 exact-pin independent ACCEPT and new lower bound

[A64 mathematical review and sharper lower bound](im-results/review-and-sharper-lower-agent64.md): second nonauthor ACCEPT of A26 original; independent ACCEPT of A105 companion; exact A26 Lean replay (four standard-only declarations), pinned C++ replay n=1..13. New author-level theorem F_n>(n!)²/122^n and liminf normalized nth root >=2/(27*2^(8/3)), by uniform two-sided ratio induction for H_b/(b!)² and recursive outer-block entropy <=log_2 9. [Lean scalar checks](sims/FallingBound64.lean), blob 5cc748c752d7dd23c757f2a75b5e64dd76e0a741, nine strict standard-only reports. No exact exponential constant claimed. New bound awaits independent review; no extra original count.
