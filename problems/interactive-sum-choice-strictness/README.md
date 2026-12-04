# Interactive versus ordinary sum choice numbers

**Status: open original conjecture; new analytic and finite exact complete-bipartite partial theorems, independent review and broader priority pending.**

Bonamy–Meeks, *The Interactive Sum Choice Number of Graphs*, [arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380), Discrete Applied Mathematics 292 (2021), 72–84, Conjecture 1.1: every finite graph with a noncomplete connected component has chi_ISC < chi_SC. The interactive number is the minimax number of sequential vertex-list requests; the ordinary number is the minimum total list size guaranteeing colorability. Source §4.1 leaves balanced complete bipartite graphs unresolved, with a bound p+q+p^2 sqrt(2q) for K_{p,q}. The source and a scoped current search (2026-12-04) support an open status, not exhaustive priority certification.

## Strongest current results

[Weighted-cover theorem](im-results/weighted-cover-agent48.md) (blob `a054595308f15e58daea8d7a486b6f14bb0ad155`): for every t>=1, chi_ISC(K_{p,q})<=q+pt+floor(pqH_p/t), hence <=q+2p sqrt(qH_p)+p. Strictness for q>=4p^2 H_p, even for connected bipartite spanning subgraphs, improves the sufficient unbalanced regime to O(p^2 log p). For p=2,3 the harmonic factor is eliminated and adaptive repairs handle exceptional small q.

[Four-row theorem](im-results/four-row-strictness-agent48.md) (blob `4f04aad26d8f93ff8cb8a083d360f48798fb2457`): exact analytic incidence-polytope argument eliminates H_4; SC>=2q+3+floor(sqrt(12q+4)), giving strictness for q>=16. The exact [finite-game replay](sims/four_row_minimax_agent48.cpp) (blob `0bc6a1cac6724655229c0ee971f1c4e11c4552ae`) accepts every initial color-state class for q=4..15, with zero losses. Hence strictness holds for **every noncomplete complete bipartite graph with min(p,q)<=4**.

The stronger static-cover bound fails for p>=5 via an explicit triangle-plus-disjoint-palettes example; this is not a counterexample to the conjecture.

## Next obligation

Resolve balanced cases with min(p,q)>=5 by a genuinely adaptive strategy or sharper weighted-cover/ordinary-sum-choice comparison; extend beyond complete bipartite graphs. Obtain independent mathematical review and literature priority assessment. No complete original-problem count.
