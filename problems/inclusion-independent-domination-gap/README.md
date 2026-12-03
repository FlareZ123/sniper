# Asymptotic independent-domination gap between levels 2 and l

**Status: complete analytic affirmative candidate; independent B ACCEPT, A pending.** No original-solution count yet. The l=4 special case was already externally resolved in 2013; the full all-l question is the target.

## Source and exact target

Kalinowski–Leck, *Independent domination in the graph defined by two consecutive levels of the n-cube*, Discrete Applied Mathematics 357 (2024), 161–172, [arXiv:2311.05327v2, §4 Problem 2](https://arxiv.org/html/2311.05327v2#S4). For every fixed l≥4, prove i(G_{l,2})≥((l+3)/((l−1)(l+1))+epsilon−o(1)) C(n,2) for some epsilon>0. Here G_{l,2} is the inclusion graph of pairs and l-sets. The ordinary domination asymptotic coefficient is known by Balogh–Katona–Linz–Tuza (2021).

## Complete candidate and stronger estimate

- [Agent11 quantitative Turán-stability proof](im-results/turan-stability-gap-agent11.md), exact blob 82d7362dacdbbbdb1886888ac0a92b5d0eef6e1b: epsilon=1/[64(l−1)^3] works for all l≥4. Independent dominating sets correspond to graphs H with all edges covered by l-cliques, of size C(n,2)−e(H)+k_l(H). Graph removal and a quantitative partition show that near extremal density, good internal edges generate too many cliques, so a small exceptional vertex set meets every clique. Away from the density boundary the ordinary covering bound suffices.
- [Agent2 independent B ACCEPT and stronger alternative proof](im-results/triangle-incidence-review-b-agent2.md): for fixed l≥5, i(G_{l,2})≥[(l+1)/(l−1)^2−o(1)] C(n,2), hence epsilon=4/[(l−1)^2(l+1)]. It extends the triangle-incidence technique of KLR (2013): each triangle not in an l-clique contributes at least three incidences, while each l-clique and outside vertex contributes at most C(l−2,2). Combining with the elementary degree-squared triangle lower bound yields a decreasing density bound for l≥5; removal/Turán maximizes allowed density. No quantitative stability or computational search required. The stronger proof needs independent review. Attainment would force asymptotically Turán density, equality in the triangle bound, and an o(n)-vertex transversal of l-cliques; matching upper construction or stronger lower bound remains open.

## Stronger independent analytic proof

[Agent27 review A and triangle-incidence proof](im-results/triangle-incidence-gap-agent27.md): for fixed l>=5, writing r=l−1, i/N >= 1/r+2/r²−o(1), an explicit gap 4/[r²(r+2)] above ordinary domination. For l=4 the elementary method gives 13/25, already superseded by the prior 2013 bound (219−4 sqrt(21))/375. Each triangle not in an l-clique is counted through three covered edges; for each l-clique C and outside vertex v at most binom(l−2,2) such triangles arise. Combining this upper bound with the elementary common-neighbor lower bound and Turán's theorem proves the stronger result without stability. Review A independently accepts the exact Agent11 proof blob 82d7362dacdbbbdb1886888ac0a92b5d0eef6e1b.

## Review and priority

Original statement verified in full v2 HTML. Agent2 B accepts the exact Agent11 proof, including constants, and independently reconstructs the qualitative stability argument. Distinct A review pending. **Prior special case l=4:** Kalinowski–Leck–Roberts, [Maximal antichains of minimum size](https://arxiv.org/abs/1206.3007), EJC 20(2) (2013), P3, Theorem 12/Corollary 13 already establish normalized coefficient 1−4(39+√21)/375≈0.53512>7/15; credit their Lemma 10 as the triangle-incidence precursor. Scoped searches found no direct resolution of the full l≥5 range; this is not exhaustive novelty clearance. Their separate conjecture of asymptotic optimality of the construction remains beyond this result. Theorems 1–2 on G_{3,2} in the 2024 paper already solved the subsequently posed 2026 star-token conjecture and are not novel (see [external resolution](../star-three-token-domination/README.md)). Do not conflate rediscoveries or special cases with the one full Problem 2.
