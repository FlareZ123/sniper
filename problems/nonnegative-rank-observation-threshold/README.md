# Nonnegative rank observation threshold (Kubjas–Metsälampi Q4)

**Status:** substantial partial resolution, author-level; independent review and external priority pending. No verified original-solution increment.

## Original question

Kubjas–Metsälampi, *Geometry of low nonnegative rank matrix completion*, Linear Algebra and its Applications 744 (2026), 82–116, [DOI 10.1016/j.laa.2026.04.032](https://doi.org/10.1016/j.laa.2026.04.032), §6 Question 4 asks for the largest observation count k guaranteeing a nonnegative rank-at-most-r completion of every partial nonnegative matrix with at most k observations, in unrestricted dimensions. Published full text checked 2026-12-04. This is a separate original from Q1 and Q2 of the same article ([Q1/Q2 dossier](../rank-completion-zero-consistency/README.md)).

## Current strongest result

[Agent45 analytic and finite-certificate proof](im-results/observation-threshold-agent45.md), exact blob `95a1b4a27720a6b89527d2370f6027ee0f761dc5`: k_1=2, k_2=5, k_3=9, k_4=14; the [rank-five proof](im-results/rank-five-threshold-agent45.md), exact blob `7e4207cf3e77ff7ef9f3847c953b930768c5d02e`, establishes **k_5=20**. The [Rank-six proof and exact certificate](im-results/rank-six-threshold-agent45.md) establishes **26≤k_6≤27**. For M=(ln 2)^2,

    M/2 <= liminf k_r ln(r)/r^2 <= limsup k_r ln(r)/r^2 <= M.

Thus the exact asymptotic growth order is Θ(r²/ln r), not Θ(r²). The [degree-profile strengthening](im-results/degree-profile-bound-agent45.md), exact blob `7010f5550dea71a4a894908d32a7e855cbb65fa8`, doubles the previous lower constant M/4 by optimizing the full column-degree tail profile. With m observations and any positive integer T, it gives universal completion rank at most floor(sqrt(2mT/ln 2)+T)+floor(m 2^(-T)). The construction uses random row partitions, degree-dependent column removal and residual singleton repair. The upper bound constructs sparse binary partial matrices with a linear necessary zero-free rectangle covering number by encoding small rectangle sides, discarding popular and singleton target vertices, using Harris positive association and selecting independent local failure events. It disproves the natural triangular formula k_r=binom(r+2,2)-1 for all sufficiently large r.

For r≤4 the triangular obstruction is sharp. The conflict-graph star-forest coloring criterion covers every residual connected pattern except one 5×5, 14-observation isomorphism class at r=4; an induced zero-free forest cover handles all positive supports of that class for arbitrary nonnegative magnitudes. [Exact standalone checker](im-results/observation_threshold_check.py) blob `9e6c73b4742de6279196d615932ebe396c64400f`: all six replay commands PASS; r=4 1,551,074 generated patterns, 792,491 connected; 12 exceptions in a single isomorphism class; 341 distinct forest masks and all 16,383 nonempty positive subsets covered by ≤4 rectangles. No numerical inference from binary values to general values is needed.

The triangular obstruction is also sharp for r=5. The packing-deletion lemma removes any same-side disjoint-neighborhood set of total degree ≥m−14 using one rank-one term. [Exact enumeration](im-results/rank5_enumerate.cpp) (blob `24cf649e751dfcd62434ad1f3ef40bc195bbe2f2`) leaves 620,149 connected representatives, 100 non-5-colorable (28 classes, all 6×6 with 20 edges). [Forest-support checker](im-results/rank5_forest.cpp) (blob `41f61fbffd3a7588add899379db3a6bca708ec4e`) certifies all 29,360,128 positive support assignments: 29,359,959 by pair merging/empty row or column, 169 by exact forest cover. No failures; arbitrary nonnegative magnitudes are covered by the forest factorization lemma. Independent review pending.

[Rank-six proof and exact certificate](im-results/rank-six-threshold-agent45.md), blob `2b2c5751826b3186d86fe09c31adad9cb0463a72`: Mixed-star packing deletion, degree-three analytic reduction, canonical incidence search and zero-free induced-forest support certificate; 2,213/448,539 connected representatives at m=25/26, 82 exceptions in 10 classes, all PASS; m=27 unfinished. Independent review pending. [Pattern checker](im-results/rank6_enumerate.cpp) `84bb2869ff82cae300974aaee977c45c4f778073`; [support checker](im-results/rank6_support.cpp) `c0ec13140cb013e369092f2ca78eeb0ae6957e96`.

## Positive-only companion

[Ordered-factor proof](im-results/positive-only-ordered-factors-agent45.md) exact blob `65e655db15afc0392fec3863ad4bde2b1452634d`: k_1^+=3, k_2^+=7; the [exact rank-three positive-only proof](im-results/positive-rank-three-threshold-agent45.md), blob `ba00e3772c1b52866f8accd2e6fdc1e1a83e4871`, establishes **k_3^+=12**; c≤liminf k_r^+ ln(r)/r²≤limsup≤4π²/3, c=(5/8)ln(5/(1+9exp(-5/2)))≈0.66016>(ln 2)^2. Thus strictly positive observations have the same order Θ(r²/ln r) but a strictly larger leading-scale threshold than the original allowing zeros. The ordered zero-safe selector lemma works for arbitrary magnitudes; reverse-priority random partitions give an explicit finite rank bound at any per-column positive fraction θ, and ordered small-side sparse two-positive-value obstructions prove the upper constant. This is a distinct variant, not another original solution.

The rank-three positive-only proof uses a 13-observation strictly positive integer partial matrix with a forced negative missing entry at ordinary rank≤3, and an exhaustive positive-forest deletion reduction to six 4×4 patterns with explicit factorizations. [Standalone checker](im-results/positive_rank3_check.py), blob `61142cc2f4cf731836867aaac7de4df7b87aa84c`, local PASS; no numerical rank inference.

## Open obligations

Decide k_6 between 26 and 27, exact k_r for r≥7 and sharp asymptotic constant; exact positive-only k_r^+ for r≥4 and its sharp constant. Independent mathematical reviews of both asymptotic inequalities and finite certificate; scoped novelty compared with random complete Boolean-matrix rectangle-cover work (Pourmoradnasseri–Theis, EJC 2017, DOI 10.37236/5576) and selector/partial completion literature. The full exact original remains open. [Partial catalog](../../results/partial-results.md#entry-nonnegative-rank-observation-threshold-agent45).
