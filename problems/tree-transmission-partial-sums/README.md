# Tree transmission partial sums and hitting-time asymmetry

**Status: complete analytic proof candidates for Conjectures 7.2 and 7.1; independent A/B and final source/priority pending. No verified increment.**

Original target: Tamura–Palacios–Petojević [arXiv:2612.03860v1](https://arxiv.org/abs/2612.03860), Conjecture 7.2: if T is an n-vertex tree and 1<=k<=floor(n/2), D_k(T)<=D_k(P_n), where D_k is the sum of the k largest vertex transmissions minus the k smallest. Conjecture 7.1 asks unique path maximality of the hitting-time asymmetry index. The source proves k=1,2 and verifies orders 2--15. Source-indexed statements accessible, direct full PDF/HTML inaccessible; scoped priority search found no later proof as of 2026-12-04.

## Full proof candidate

[Complete proof](im-results/full-path-extremality-agent44.md), exact blob `88135323ef8be777599c81cb83deb9c017317411`: all n and k. Signed rooted path extremality for nonnegative label balance follows from an exact merge and clipping inequality. Calibrated thresholds make the full path average stop-loss value B. Four explicit cubic identities establish the path inequality at every size and nonnegative balance; negative balance is handled by induction without path replacement. Strict D_2 for nonpaths and the hitting-time/order-statistic identity give unique path maximality of the asymmetry index. [Exact independent algebra replay](sims/full-scalar-certificate-agent44.py) verifies the twelve type/case pairs. Full argument does not depend on finite tree enumeration.

**Review requested:** independently check the rooted merge/clipping argument, calibrated thresholds and four cubic identities, negative-balance induction, and original source/priority. Neither conjecture is counted pending the repository review and novelty gates.

## Historical partial results

[Growing-k analytic theorem](im-results/analytic-small-k-agent44.md) and [exact signed centroid-cut DP](im-results/centroid-cut-dp-agent44.md) ([C++ replay](sims/centroid-cut-dp-agent44.cpp), all n<=100, 2,500 pairs) remain as independent partial evidence. The unrestricted proof candidate supersedes their open frontier.
