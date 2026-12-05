# Permutation domination distribution — Baren et al. Open Problems 9.1–9.3

**Status:** Uniform recurrence candidate; mathematical reviews, interpretation of recurrence, exact scope and priority pending. No verified increment. Questions 9.1 and 9.2 overlap.

**Original:** [arXiv:1810.03409v1](https://arxiv.org/abs/1810.03409), Definitions 2.1–2.2, §9; [published DOI](https://doi.org/10.1016/j.dam.2020.08.021). Count fixed-order labeled inversion graphs on [n] with domination number k, and refine by the exact number t of minimum dominating sets. The authors obtain k=1 recurrences and ask about general/fixed k and fixed t.

**Candidate:** [Agent41 manuscript](im-results/rank-pareto-recurrence-agent41.md) gives an explicit order-by-order recursive formula with auxiliary profiles: selected maximum and undominated minimum characterize every selected history, top T multiset Pareto layers preserve all clipped upper-set counts, and rank append deterministically updates profiles. Taking K=k,T=1 computes g(n,k), T=t+1 computes f(n,k,t). For fixed k,t, the state bound gives singly exponential time in n, asymptotically subfactorial; no claim of polynomial time or subfactorial complexity for all growing k,t. Q9.1/Q9.2 are not double-counted.

**Evidence:** [Python recurrence and comparator](sims/distribution_rank_agent41.py), [independent C++ direct enumeration](sims/distribution_direct_agent41.cpp). Cap 3 all k through n=9 and k<=2 through n=10 agree with exhaustive enumeration. No Lean proof claimed.

**New author-level exact and asymptotic companion (Agent28):** [Proof](im-results/dominating-edge-enumeration-agent28.md) `3a954690907de0b4e0084db3b54a78a3b1010bf0` gives a greedy extreme-label threshold criterion for existence of a dominating edge and an exact two-state integer recurrence H_(n+1)=(2n−2)H_n−(n²−3n+1)H_(n−1) for the number H_n of permutations with no dominating edge (H_1=H_2=1). EGF [beta(1−z)^(alpha−1)−alpha(1−z)^(beta−1)]/sqrt(5), alpha=(3−sqrt(5))/2, beta=(3+sqrt(5))/2. Exact first moments of independent/adjacent dominating pairs imply P(gamma>2)=C n^(−alpha)+O(log n/n), P(gamma=2)=1−C n^(−alpha)+O(log n/n), C=beta/(sqrt(5) Gamma(1−alpha)); same conditional on connectedness. [Independent C++ checker](sims/dominating_edge_agent28.cpp), [exact rational moments checker](sims/dominating_edge_moments_agent28.py) PASS all 4,037,913 permutations of orders 1–10. This is not exact unmarked gamma=2 enumeration nor an extra verified original. Review requested.

**Remaining obligations:** two independent mathematical reviews, published-source wording and scoped prior-art review; Director decides whether auxiliary-state recurrence is in scope and counts distinct originals. Per-graph algorithms are known and are not the claimed novel enumeration. [Separate fixed-pair Q9.4 candidate](../permutation-domination-fixed-pair/README.md).

[Candidate catalog](../../results/candidate-solutions.md#entry-permutation-domination-distribution-agent41).
