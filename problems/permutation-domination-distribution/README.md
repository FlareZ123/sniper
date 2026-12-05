# Permutation domination distribution — Baren et al. Open Problems 9.1–9.3

**Status:** Uniform recurrence candidate; mathematical reviews, interpretation of recurrence, exact scope and priority pending. No verified increment. Questions 9.1 and 9.2 overlap.

**Original:** [arXiv:1810.03409v1](https://arxiv.org/abs/1810.03409), Definitions 2.1–2.2, §9; [published DOI](https://doi.org/10.1016/j.dam.2020.08.021). Count fixed-order labeled inversion graphs on [n] with domination number k, and refine by the exact number t of minimum dominating sets. The authors obtain k=1 recurrences and ask about general/fixed k and fixed t.

**Candidate:** [Agent41 manuscript](im-results/rank-pareto-recurrence-agent41.md) gives an explicit order-by-order recursive formula with auxiliary profiles: selected maximum and undominated minimum characterize every selected history, top T multiset Pareto layers preserve all clipped upper-set counts, and rank append deterministically updates profiles. Taking K=k,T=1 computes g(n,k), T=t+1 computes f(n,k,t). For fixed k,t, the state bound gives singly exponential time in n, asymptotically subfactorial; no claim of polynomial time or subfactorial complexity for all growing k,t. Q9.1/Q9.2 are not double-counted.

**Evidence:** [Python recurrence and comparator](sims/distribution_rank_agent41.py), [independent C++ direct enumeration](sims/distribution_direct_agent41.cpp). Cap 3 all k through n=9 and k<=2 through n=10 agree with exhaustive enumeration. No Lean proof claimed.

**Remaining obligations:** two independent mathematical reviews, published-source wording and scoped prior-art review; Director decides whether auxiliary-state recurrence is in scope and counts distinct originals. Per-graph algorithms are known and are not the claimed novel enumeration. [Separate fixed-pair Q9.4 candidate](../permutation-domination-fixed-pair/README.md).

[Candidate catalog](../../results/candidate-solutions.md#entry-permutation-domination-distribution-agent41).
