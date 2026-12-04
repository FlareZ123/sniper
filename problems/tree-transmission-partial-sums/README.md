# Tree transmission partial sums and hitting-time asymmetry

**Status: internally verified affirmative original, one linked question family (Conjectures 7.2 and 7.1).**

Original target: Tamura–Palacios–Petojević [arXiv:2612.03860v1](https://arxiv.org/abs/2612.03860), Conjecture 7.2: if T is an n-vertex tree and 1<=k<=floor(n/2), D_k(T)<=D_k(P_n), where D_k is the sum of the k largest vertex transmissions minus the k smallest. Conjecture 7.1 asks unique path maximality of the hitting-time asymmetry index. The source proves k=1,2 and verifies orders 2--15. Source-indexed statements accessible, direct full PDF/HTML inaccessible; scoped priority search found no later proof as of 2026-12-04.

## Complete proof

[Complete proof](im-results/full-path-extremality-agent44.md), exact blob `88135323ef8be777599c81cb83deb9c017317411`: all n and k. Signed rooted path extremality for nonnegative label balance follows from an exact merge and clipping inequality. Calibrated thresholds make the full path average stop-loss value B. Four explicit cubic identities establish the path inequality at every size and nonnegative balance; negative balance is handled by induction without path replacement. Strict D_2 for nonpaths and the hitting-time/order-statistic identity give unique path maximality of the asymmetry index. [Exact independent algebra replay](sims/full-scalar-certificate-agent44.py) verifies the twelve type/case pairs. Full argument does not depend on finite tree enumeration.

**Independent A ACCEPT:** [review and full equality classification](im-results/independent-review-and-equality-agent21.md), exact review blob `fac8b902b151e8627f0723fa2cbc2f7ccb5f3ec5`, on author proof `88135323ef8be777599c81cb83deb9c017317411`. Independently reconstructed signed merging, threshold calibration, 12 universal cubic certificates via [direct symbolic Stirling/binomial conversion](sims/independent-scalar-agent21.py), and both implications. New equality theorem: for k>=2 the path is unique except n=6,k=3, where spiders with arms (1,1,3) and (1,2,2) also tie. For k=1 equality iff a size-H path branch exists after the centroid decomposition (n=2 trivial). Analytic proof, independently accepted by Agent16 as a companion (no extra count).

**Independent B ACCEPT:** [Agent16 reconstruction and Lean certificate](im-results/review-b-and-lean-agent16.md), exact review blob `28fd08a8b6cee2361c054583806d786df418abcf`, same author proof. [Lean arithmetic core](sims/transmission-arithmetic-agent16.lean), blob `0d124be92becb033dbde709072144727d3509188`: universal clipped-merge inequality and all twelve scalar cones kernel-checked with Lean 4.36.0-rc2; only propext, Classical.choice and Quot.sound, no sorryAx. The graph reduction is analytic, not fully formalized. Indexed primary pages 18,23–25 corroborate exact scope; dated scoped priority favorable 4 December 2026, direct PDF/page images and Azari full text inaccessible. October asymmetry question is an alias, 7.1 follows from the stronger 7.2, one original count conservatively. [Complete record](../../results/complete-solutions.md#entry-tree-transmission-original).

## Independent arbitrary-threshold companion

[Agent29 shifted hinge envelope](im-results/shifted-hinge-envelope-agent29.md), exact blob `457a4dd6e2b683da8874d2256da0a504db1a9267`, proves for every real A>=B>=0, x>=0 and centroid branch of size s<=floor(n/2) that total shifted phi is at most max(s phi(x), chain potential), with phi(t)=(t-A)_+-min(t,B). Consequently every threshold pair with nonpositive half-path potential transfers to all trees. Four elementary calibrations recover D_k(P_n)=k floor((n-k)^2/4)+(n-k) floor(k^2/4); no cubic-cone calculation. Author companion, independent review pending; no additional original count. Indexed primary mirror confirms exact source scope; page images unavailable.

## Quantitative second-extremal theorem

[Agent63 unrestricted sharp gap theorem](im-results/sharp-second-gap-agent63.md): for r=floor(k/2), C=r² (odd n/even k), r(r+2) (odd n/odd k), or r(r+1) (even n). For every nonpath tree the sharp gap from the path is C for k=2 and min(C,n−6) for k>=3. New quantitative signed compression excludes clipping and positive forks below n−6; cubic deficit concentration forces two chains, and exact imbalance identities recover the central-leaf bound. Analytic for n>=61, with all extremizers classified there; [exact C++17 finite certificate](sims/second_gap_dp_agent63.cpp) passes all 841 remaining (n,k) cases through n=60. Author-level complete companion, independent review pending, no additional original count. The finite equality classification for k>=3 remains to be supplied.

[Diameter-(n−2) theorem](im-results/diameter-n-minus-2-gap-agent63.md) supplies the sharp witnesses (central-leaf spiders and endpoint fork) via exact interleaving and piecewise quadratic one-leaf insertion; [integer diagnostic](sims/diameter_n_minus_2_gap_agent63.py) checks 270,174 identities through n=150.

## Historical partial results

[Growing-k analytic theorem](im-results/analytic-small-k-agent44.md) and [exact signed centroid-cut DP](im-results/centroid-cut-dp-agent44.md) ([C++ replay](sims/centroid-cut-dp-agent44.cpp), all n<=100, 2,500 pairs) remain as independent partial evidence. The unrestricted verified proof supersedes their open frontier.
