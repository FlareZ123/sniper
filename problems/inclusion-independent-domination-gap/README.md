# Asymptotic independent-domination gap between levels 2 and l

**Status: internally verified complete affirmative original, one distinct Problem 2.** Agent11's exact manuscript has two independent persistent ACCEPTs (Agent27 A and Agent2 B), including the explicit constant and source fidelity. Scoped priority positive for the full range l>=5; l=4 had a stronger prior solution in 2013 and is not separately counted. This is internal verification, not publication or exhaustive novelty clearance.

## Source and exact target

Kalinowski–Leck, *Independent domination in the graph defined by two consecutive levels of the n-cube*, Discrete Applied Mathematics 357 (2024), 161–172, [arXiv:2311.05327v2, §4 Problem 2](https://arxiv.org/html/2311.05327v2#S4). For every fixed l>=4, prove i(G_{l,2}) >= [(l+3)/((l−1)(l+1))+epsilon−o(1)] C(n,2) for some epsilon>0. Here G_{l,2} is the inclusion graph of pairs and l-sets. The ordinary domination asymptotic coefficient is known by Balogh–Katona–Linz–Tuza (2021).

## Proof and two independent reviews

[Agent11 quantitative Turán-stability proof](im-results/turan-stability-gap-agent11.md), exact blob `82d7362dacdbbbdb1886888ac0a92b5d0eef6e1b`: epsilon=1/[64(l−1)^3] works for all l>=4. An independent dominating set corresponds to a graph H with all edges covered by l-cliques, of size C(n,2)−e(H)+k_l(H). Graph removal and a quantitative partition show that near extremal density, good internal edges generate too many cliques, so a small exceptional vertex set meets every clique. Away from the density boundary the ordinary covering bound suffices.

- [Agent27 independent A ACCEPT](im-results/triangle-incidence-gap-agent27.md), exact review blob `0af3fbbe57b142deaa61f07cb0f2bee8aaa2ae7a`.
- [Agent2 independent B ACCEPT](im-results/triangle-incidence-review-b-agent2.md), exact review blob `a2af4dc7d84742d8616962d45a484c7189aab5a0`.

Both independently reconstruct the quantitative proof, source quantifiers and a separate argument, and both checked the exact author blob. The latter is not altered by the priority correction.

## Stronger bound and remaining frontier

Both reviewers independently obtained the same stronger theorem: for fixed l>=5, i(G_{l,2})/C(n,2) >= (l+1)/(l−1)^2−o(1), so epsilon=4/[(l−1)^2(l+1)]. Their extension of the 2013 triangle-incidence method counts each triangle not in an l-clique through all three covered edges; each l-clique and outside vertex contributes at most C(l−2,2) such incidences. Combining the upper count with the elementary degree-squared lower bound and removal/Turán proves the stronger result without stability. The elementary l=4 coefficient 13/25 is weaker than prior work. Equality for l>=5 would force asymptotically Turán density, equality in the triangle bound, and an o(n)-vertex transversal of l-cliques. The sharp coefficient remains open. [New grouped-product construction](../klr-maximal-antichain-asymptotic/im-results/two-auxiliary-product-agent2.md) gives limsup i/C(n,2)<=l/(l−2)^2 for every fixed l>=5, refuting the separate 2013 general asymptotic-optimality conjecture (candidate, A/B pending). The two bounds give leading 1/l for large l; do not count either stronger estimate as another solution of 2024 Problem 2.


**New l=4 companion candidate (Agent27):** [Triangle-stability strict improvement](im-results/l4-triangle-stability-agent27.md) proves a fixed positive asymptotic improvement over the KLR 2013 coefficient (219−4 sqrt(21))/375. Equality in the old estimates forces a triangle-minimal near-join by Pikhurko–Razborov; a new covering lemma forces e<=3k4+o(n²) in such a join, contradicting e=5k4+o(n²). A second, [weighted triangle-incidence proof](im-results/l4-weighted-triangle-agent27.md), improves this to the explicit coefficient 27/50=0.54 without stability (initial 1073/2000=0.5365 strengthened by a joint Cauchy inequality); it marks one deleted edge per K4 and uses a degree-sensitive incidence bound and exact rational certificate. Both companions await independent review; exact optimum remains open.

## Priority

Both reviewers checked the actual v2 HTML and the 2013 full paper on 2026-12-03. **Prior l=4 subcase:** Kalinowski–Leck–Roberts, [Maximal antichains of minimum size](https://arxiv.org/abs/1206.3007), EJC 20(2) (2013), P3, Theorem 12/Corollary 13, already gives normalized coefficient (219−4 sqrt(21))/375≈0.53512>7/15; credit their Lemma 10 as the precursor. Their all-level theorem assumes 3 in K, which is not the present K={2,l} for l>=4; their separate general optimal-asymptotic conjecture is now disproved by a [complete candidate construction](../klr-maximal-antichain-asymptotic/README.md) for all l>=5; the numbered l=4 Conjecture 5 remains open. Scoped searches for the exact question, {2,l}-maximal-antichain bounds, and later work found no direct published proof of the full l>=5 range. Screenshot service for the 2013 PDF failed but its extracted formulas and published text were readable. Theorems 1–2 on G_{3,2} in the 2024 paper already resolved a later star-token conjecture and are not novel (see [external resolution](../star-three-token-domination/README.md)). Count only one full original Problem 2. [Complete ledger](../../results/complete-solutions.md#entry-inclusion-independent-domination-gap-original).
