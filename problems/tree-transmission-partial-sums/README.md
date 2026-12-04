# Tree transmission partial sums and hitting-time asymmetry

**Status: active; new analytic growing-k range and exact all-tree finite verification through order 100, unrestricted conjectures open.**

Original target: Tamura–Palacios–Petojević [arXiv:2612.03860v1](https://arxiv.org/abs/2612.03860), Conjecture 7.2: if T is an n-vertex tree and 1<=k<=floor(n/2), D_k(T)<=D_k(P_n), where D_k is the sum of the k largest vertex transmissions minus the k smallest. Conjecture 7.1 on unique maximization of the hitting-time asymmetry index follows from 7.2 by their Theorem 6.2 and Lemma 7.1. The source proves k=1,2, verifies orders 2--15 and establishes additional partial cases. No prior full proof was found in the initial scoped literature search, as of 2026-12-04.

[New analytic theorem](im-results/analytic-small-k-agent44.md): odd n=2H+1, ceil(k/2)^2<=H+1; even n=2H+2, floor(k/2)(floor(k/2)+1)<=H+2. The proven range grows as sqrt(2n), and all fixed k are settled for sufficiently large n. Unconditional rooted upper-tail merging and a low-offset chain lemma reduce the theorem to a scalar loss inequality.

[Exact signed centroid-cut DP theorem](im-results/centroid-cut-dp-agent44.md) and [C++ replay](sims/centroid-cut-dp-agent44.cpp): optimize over all rooted components and sign counts without enumerating trees. This proves all admissible k for all 2<=n<=100; exact polynomial-time algorithm for each fixed n. A local stop-loss inequality in both parities is sufficient for the unrestricted claim and holds in tested orders. For larger k a compensation argument must replace the low-offset chain at the full lower threshold. Independent persistent review and final novelty pending. No complete original is claimed or counted.
