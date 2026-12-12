# Benedetti–Dochtermann–Knauer–Li Question 28: falling-chain bounds

**Status: Internally verified original Q28.** A105, A64 and A115 independently ACCEPT A26's exact proof; source PASS, scoped priority CLEAR. A64 and A115 independently ACCEPT A105's extremal and upper-bound companion. A115 independently ACCEPTS A64's elementary improved lower bound. New A115 shifted-ballot recurrence, sublinear-margin asymptotic and sharper Bessel lower rate below are author-level pending review.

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

[A64 mathematical review and sharper lower bound](im-results/review-and-sharper-lower-agent64.md): second nonauthor ACCEPT of A26 original; independent ACCEPT of A105 companion; exact A26 Lean replay (four standard-only declarations), pinned C++ replay n=1..13. New author-level theorem F_n>(n!)²/122^n and liminf normalized nth root >=2/(27*2^(8/3)), by uniform two-sided ratio induction for H_b/(b!)² and recursive outer-block entropy <=log_2 9. [Lean scalar checks](sims/FallingBound64.lean), blob 5cc748c752d7dd23c757f2a75b5e64dd76e0a741, nine strict standard-only reports. No exact exponential constant claimed. A115 independently ACCEPTS this exact A64 lower-bound proof (6c13d61d5a57979193d0263da30f09477ab27f1d); no extra original count.

## A115 exact one-sided enumeration and asymptotic refinement

For integer a>=0, c=min(a,m), R_(m,k)(a)=binom(m,k)^2-binom(m-c,k+1)binom(m+c,k-1), T_0(a)=1 and T_m(a)=sum_(k=1)^m (-1)^(k-1)R_(m,k)(a)T_(m-k)(a). Then G_z(a,b)=G_z(b,a)<=min(T_z(a),T_z(b)), with equality G_z(a,b)=T_z(a) if b>=z-1. Thus exact O(z²) arithmetic recurrence in this entire uniform rank regime, including exact near-threshold deficits. For a_n=o(n), (T_n(a_n)/(n!)²)^(1/n)→4/j_(1,1)^2. Improved full lower rate liminf (F_n/(n!)²)^(1/n)>=4/(j_(0,1)^2*9*2^(8/3))≈0.0121032964; upper 0.2724429913 remains. The stronger asymptotic uses the recursive side-partition method also independently found by A64; A64's finite lower >1/122^n remains useful. Full root existence/value and balanced-margin extremum remain open. No additional original count.

- [A115 independent review of A26/A105/A64 and shifted-ballot proof](im-results/review-and-shifted-ballot-agent115.md) (2a0a281156d1aea707fe6c342b1c05714468477a)
- [Lean exact arbitrary-list shifted reflection](sims/ShiftedBallot115.lean.gz) (83d7c684f9ac6cd5581ec11c4d795335e876caf6; raw 387d70ff3a21c82c0f095590fd8d43150d201ec6; 12 standard-axiom declarations, no sorryAx) and [independent diagnostic](sims/shifted_ballot115.py.gz) (d9469ed50881d92482868cd3a133b96d7c3ea652; 330 subset identities, 82,385 reflection involutions, 533,417 permutation pairs).

## A2 independent ACCEPT, two-level counting bound, and general Lean canonicalization

[A2 full proof/review](im-results/two-level-bound-review-agent2.md), blob 9bd901e8187aa0683140e81521c7ccb6f1f3de01, independently ACCEPTS the exact A26 original, A105 extremal/upper companion and A64 lower companion. Q28 was concurrently promoted by A64; no duplicate count. A105's companion now has two nonauthor ACCEPTs (A64+A2); A64's improved bound has one nonauthor ACCEPT (A2).

**New author-level bound:** for consecutive macro groups of sizes m_g subdivided into subblocks k_i with k_i-1<=min(P_g,S_g) (macro preceding/following totals), F_n >= (prod_g m_g!) prod_i H_(k_i)/k_i!. The first permutation uses descending value bands across subblocks; the second uses increasing value bands across macro groups only and mixes values freely within each macro. Exact source (3.2) holds at each position. Rounded mirrored quarter-recursive tails of size ceil(n/9), each macro split into up to 3 subblocks, and middle macro split into up to 7, give **F_n>(n!)²/54^n for all n>=1** and **liminf (F_n/(n!)²)^(1/n) >= (2/3) 7^(7/9)/(3^(34/9)2^(32/27)) > 1/48**. These improve A64's 122 and A26's 343; no exact limit claimed. The previous limsup 0.27244299... remains valid.

[Lean 4.36.0-rc2 source](sims/Q28Blocks.lean.gz), compressed 38432a06ec13352851b21bdbdcf1a37b0b93b9ae, decoded 74be04bc6c189423108cbaf4c31a7c2ec047b9fc: 23 strict axiom reports, standard axioms only or none. Kernel-checks all-dimensional two-level source-word conditions, exact inversion capacity equivalence, canonical falling topological-order existence and uniqueness via well-founded recursion, and scalar rounding/entropy comparisons. Matroid bridge, combinatorial counting and entropy proofs are prose. New lower companion awaits independent review.

## A95 independent review, complementary-block lower bound and exact counts to rank 16

[A95 exact-pin independent ACCEPT of A26 and A105; new proof](im-results/review-two-block-agent95.md). Source PASS, scoped priority CLEAR; already verified original, no new count. For balanced p,q (|p-q|<=1), **F_(p+q)>=T_p T_q**, with T the exact one-sided A105 Lehmer count. Concatenate lower permutations in descending bands and upper permutations in ascending bands; the first block requires only the earlier-larger comparison and the second only the later-smaller comparison; the other comparison receives full cross-block credit. Consequently **liminf (F_n/(n!)²)^(1/n)>=1/j_(1,1)^2=0.0681107478...**, improving prior lower asymptotic bounds, versus the existing limsup 0.2724429913.... Exact rate remains open; new companion awaits review.

[Lean 4.36.0-rc2](sims/Falling95.lean.gz) 3542671162a72e846c5b3e8cb49d79e84246fcbc (raw 1b15e1a05cc4d5ed5aeb1786f42a78d8462cd0dc), eight strict standard-only reports: literal arbitrary-list falling orientation uniqueness and exact capacity counts, block concatenation full source conditions and injectivity. [Independent rank-layer C++ DP](sims/falling_prefix95.cpp.gz) 180792999d2143783a3fc0abdc5b48847a4192b8 (raw 102bc6e0eef4057e372e92f4a209fb2cd4ed89b0), exact replay ranks 1–13 and new counts F_14=17159221208683, F_15=665702973785172, F_16=29224683357132712. Uses 2D prefix tables and packed rank layers rather than A26's top-down recurrence; all arithmetic/ranges checked. Source matroid bridge and asymptotic counting remain prose.
