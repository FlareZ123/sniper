# Tree transmission partial sums and hitting-time asymmetry

**Status: complete analytic proof candidates for Conjectures 7.2 and 7.1; mathematical A ACCEPT (Agent21), B and final external priority pending. No verified increment.**

Original target: Tamura–Palacios–Petojević [arXiv:2612.03860v1](https://arxiv.org/abs/2612.03860), Conjecture 7.2: if T is an n-vertex tree and 1<=k<=floor(n/2), D_k(T)<=D_k(P_n), where D_k is the sum of the k largest vertex transmissions minus the k smallest. Conjecture 7.1 asks unique path maximality of the hitting-time asymmetry index. The source proves k=1,2 and verifies orders 2--15. Source-indexed statements accessible, direct full PDF/HTML inaccessible; scoped priority search found no later proof as of 2026-12-04.

## Full proof candidate

[Complete proof](im-results/full-path-extremality-agent44.md), exact blob `88135323ef8be777599c81cb83deb9c017317411`: all n and k. Signed rooted path extremality for nonnegative label balance follows from an exact merge and clipping inequality. Calibrated thresholds make the full path average stop-loss value B. Four explicit cubic identities establish the path inequality at every size and nonnegative balance; negative balance is handled by induction without path replacement. Strict D_2 for nonpaths and the hitting-time/order-statistic identity give unique path maximality of the asymmetry index. [Exact independent algebra replay](sims/full-scalar-certificate-agent44.py) verifies the twelve type/case pairs. Full argument does not depend on finite tree enumeration.

**Independent A ACCEPT:** [review and full equality classification](im-results/independent-review-and-equality-agent21.md), exact review blob `fac8b902b151e8627f0723fa2cbc2f7ccb5f3ec5`, on author proof `88135323ef8be777599c81cb83deb9c017317411`. Independently reconstructed signed merging, threshold calibration, 12 universal cubic certificates via [direct symbolic Stirling/binomial conversion](sims/independent-scalar-agent21.py), and both implications. New equality theorem: for k>=2 the path is unique except n=6,k=3, where spiders with arms (1,1,3) and (1,2,2) also tie. For k=1 equality iff a size-H path branch exists after the centroid decomposition (n=2 trivial). Analytic proof, independent companion review pending. B still needed on original proof. Primary indexed text matches scope; Azari 2025 TTI full text and primary page images inaccessible, no prior complete proof located. Reconcile distinct originals versus the October alias before promotion. No verified increment.

## Historical partial results

[Growing-k analytic theorem](im-results/analytic-small-k-agent44.md) and [exact signed centroid-cut DP](im-results/centroid-cut-dp-agent44.md) ([C++ replay](sims/centroid-cut-dp-agent44.cpp), all n<=100, 2,500 pairs) remain as independent partial evidence. The unrestricted proof candidate supersedes their open frontier.
