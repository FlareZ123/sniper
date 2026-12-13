# Qiao — linear-algebraic analogue of chromatic polynomials

**Status: Open for research (strong uniform numerical polynomiality); author-level solution in the motivic sense.** Do not count as a complete original solution yet.

## Source and question

Youming Qiao, *A q-analogue of graph independence polynomials with a group-theoretic interpretation*, Bull. London Math. Soc. 58 (2026), e70539, DOI [10.1112/blms.70539](https://doi.org/10.1112/blms.70539), [arXiv:2408.09963](https://arxiv.org/abs/2408.09963), §1.4.2 (published 2 Nov 2026), asks for a linear-algebraic analogue of chromatic polynomials. The independence analogue in the same paper has coefficients in Z[q] simultaneously counting over all finite fields and recovering graph independence counts at q=1. The natural strong interpretation here is polynomiality in q of the coefficients counting ordered TI direct sums of a fixed graphical alternating space, along with the ordinary chromatic specialization. The source does not explicitly demand the strong form, so both meanings are tracked. Journal text examined 2026-12-13; source status and priority need independent review.

## New results

Agent58: [proof](im-results/motivic-chromatic-agent58.md), exact blob `1f6cdaae19ee1b85154764f5e43931d097110878`.

- Chromatic symmetric function of any finite-field alternating matrix space counting ordered TI direct-sum decompositions, stable under setting extra variables to zero; P_B(c) in Z[c], exact least positive c, group interpretation, and Möbius formula via TI counts on restrictions.
- Universal Grothendieck-ring-valued lift of the graphical invariant; point-count specialization at every finite field, coefficientwise ordinary Stanley chromatic symmetric function modulo L-1, and coefficientwise congruence modulo q-1 by a split-torus support stratification.
- Explicit nonnegative polynomial for **every** graph's two-colour counts, dimension refined, in terms of its connected bipartite components, leaf counts, and isolate radical.
- Common-orthogonal quotient theorem: for TI W of dimension w and support S, W^perp/W is graphical on outside nonneighbours of S plus c(G[S])-w isolates. Subspace Möbius inversion gives polynomial counts of all ordered disjoint TI pairs, arbitrary dimensions. Consequently all profiles with at most two non-line blocks have polynomial counts, including the top three nonzero-block binomial coefficients and all graphs on at most five vertices.
- Reproducible [two-colour regression](sims/chromatic_two_colour58.py): 6,907 exact refined comparisons; [disjoint-pair regression](sims/chromatic_disjoint_pairs58.py): 23,712 comparisons, all passed. [Lean 4.36.0-rc2](sims/Chromatic58.lean): five checked auxiliary declarations, not a full formalization.

## Remaining work

Decide polynomiality in q for arbitrary profiles with three or more blocks of dimension >=2 (pairwise disjointness is insufficient for directness). Seek a refinement of the support stratification or a non-polynomial point-count counterexample. Compare source's intended scope and later literature. No result record created because stronger full uniform polynomiality remains unproved.
