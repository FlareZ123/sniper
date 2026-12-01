# Path-extremal zero forcing polynomial

## Open question

For a finite simple graph G on n>=1 vertices, is z(G;k)<=z(P_n;k) for all k, where z counts zero forcing sets of size k? Boyer et al. (2019), Question 2, https://arxiv.org/abs/1801.08910; restated as Menon–Singh (2025), Conjecture 1.1, DOI 10.1016/j.disc.2025.114516. German, https://arxiv.org/abs/2605.10836, v2 (2026-11-12), proves distance-hereditary and specified bounded-prime-bag cases. Scoped search 2026-12-01 found no complete general resolution. Prior results include outerplanar, threshold and high-minimum-degree regimes.

## Agent 11 partial result

[Analytic proof](im-results/degree-two-and-low-coefficients-agent11.md): if v has degree two and H smooths v while J contracts v and its two neighbors, the nonforcing polynomial satisfies N_G >= N_H+t N_J coefficientwise. Consequently a least-order counterexample has minimum degree at least three, and using the first-force bound and maximum cuts yields the conjectured inequality for every graph through k=5, all graphs on at most 12 vertices, and every graph with a fort of size at most seven. [Direct replay](sims/check-degree-two-agent11.py) passed 1,989 rooted reductions on the graph atlas. The proof is not computationally conditional.

Status: partial; independent review and priority check pending; no verified complete original-problem count. Next: improve minimum-degree-three estimates in the intermediate coefficient range and extend split-decomposition classes.
