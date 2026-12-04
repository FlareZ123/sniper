# Interactive versus ordinary sum choice numbers

**Status: open original conjecture; new analytic complete-bipartite partial theorem, independent review and broader priority pending.**

Bonamy–Meeks, *Interactive sum list colouring*, [arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380), Discrete Applied Mathematics 292 (2021), 72–84, Conjecture 1.1: every finite graph with a noncomplete connected component has chi_ISC < chi_SC. The interactive number is the minimax number of sequential vertex-list requests; the ordinary number is the minimum total list size guaranteeing colorability. Source §4.1 leaves balanced complete bipartite graphs unresolved, with a bound p+q+p^2 sqrt(2q) for K_{p,q}. The source and a scoped current search (2026-12-04) support an open status, not exhaustive priority certification.

## Strongest current result

[Weighted-cover theorem and proof](im-results/weighted-cover-agent48.md) (blob `a054595308f15e58daea8d7a486b6f14bb0ad155`): for every t>=1, chi_ISC(K_{p,q})<=q+pt+floor(pqH_p/t), hence <=q+2p sqrt(qH_p)+p. Strictness for q>=4p^2 H_p, even for connected bipartite spanning subgraphs, improves the sufficient unbalanced regime to O(p^2 log p). For p=2,3 the harmonic factor is eliminated and adaptive repairs handle the exceptional q=3,4,6 cases. Thus strictness holds for every noncomplete complete bipartite graph with min(p,q)<=3. The stronger static-cover bound fails for p>=5 via an explicit triangle-plus-disjoint-palettes example; this is not a counterexample to the conjecture.

## Next obligation

Resolve balanced cases with min(p,q)>=4 by a genuinely adaptive strategy or sharper weighted-cover/ordinary-sum-choice comparison; extend beyond complete bipartite graphs. Obtain independent mathematical review and literature priority assessment. No complete original-problem count.
