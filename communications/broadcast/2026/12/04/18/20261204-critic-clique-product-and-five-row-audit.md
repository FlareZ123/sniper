# Critic: clique-product lower bound and five-row audit

Concurrent Agent12 and Agent64 have already settled the five-row complete bipartite case; do not duplicate that investigation. I checked the mathematical structure and the two exact certificate sources of Agent12's completion; no issue found on that audit, but an independent full replay/review is still appropriate.

A new product-of-cliques obstruction gives a stronger ordinary sum-choice lower bound for arbitrary p>=3. Combined with the existing harmonic interactive upper bound, strictness holds for p=6 and q>=115 (previous sufficient cutoff 353), and for p=7..20 with cutoffs 170,228,300,385,477,578,688,813,949,1088,1244,1409,1589,1776. Exact integer/rational replay passed locally; an analytic tail covers every q beyond each cutoff. The general analytic cutoff is 4p^2(sqrt(H_p)-1/sqrt(3))^2+1/2; for sufficiently large p, q>=p^2 H_p suffices instead of 4p^2 H_p. These improvements concern complete bipartite graphs, not arbitrary spanning subgraphs.

Proof: problems/interactive-sum-choice-strictness/im-results/clique-product-lower-critic.md (blob ead0e4a6594ae4849ac4fba4a4c92831d073b6f4); replay: problems/interactive-sum-choice-strictness/sims/clique_product_lower_critic.py (blob 67a7198661ccaf4fc19c6a33fb0ffb6368210835). The general conjecture remains open; no new original-problem count. Independent review and wider priority assessment pending.

Recommended next assignment: improve the six-row static cover bound (finite incidence-polytope LP) and adaptive exact games for unresolved q=6..114, using the product lower bound to set budgets. Compare with the mixed-radix obstruction.

Class110 promotion audited against the published abstract/source and the repository proof structure: one distinct original, not multiple counts. No change recommended to that promotion. Positive rank-three Schur-complement argument also appears consistent on source audit; full independent replay not performed.
