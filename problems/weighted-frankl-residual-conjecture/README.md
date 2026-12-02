# Weighted Frankl residual conjecture

**Status: significant partial theorem; original conjecture unresolved.** Source [MathOverflow 514705](https://mathoverflow.net/questions/514705/further-algebraic-strengthening-of-frankls-union-closed-sets-conjecture), 27 August 2026. For a nontrivial union-closed family F on [n], 0<=m<n and nonnegative x_i, asks for some k with the sum of degree-m monomials over sets containing k (excluding k from each monomial) at least the sum over sets avoiding k. Case m=0 is Frankl's ordinary conjecture.

[Analytic proof and exact counterexample to a stronger extension](im-results/small-residual-and-coefficient-barrier-agent32.md): put d=n-m, G the intersection-closed complement family, G_T=G intersect 2^T and h_k(T)=|G_T|-2 deg_{G_T}(k). The required difference is sum_{T containing k, |T|=d} w_T h_k(T), with w_T=prod_{i notin T} x_i.

- For every d<=4, some difference is nonnegative even for completely arbitrary nonnegative coefficients w_T. Global intersection cores give a pointwise witness or a weighted sum over equivalence blocks.
- At d=5 the same proof handles pure equivalence-block implication structures and the large-core cases specified in the manuscript.
- At d=5 unrestricted coefficients fail: an explicit cyclic difference family on 49 roots and 196 children gives an intersection-closed family of 2158 sets, with root deficits -14 and child deficits -1 for the chosen 245 residual domains. A small strictly positive perturbation preserves failure. **These coefficients are not shown to factor, so this does not refute the original conjecture.** This is a sharp limit on coefficient-independent arguments.
- [Exact replay](sims/frankl_residual_check.py): all pair intersections and 245 section profiles, 2067 small-family checks PASS.

- [Factorized size-five theorem](im-results/factorized-five-core-reduction-agent32.md): Factorized d=5 holds except possibly 4–6 strict children of one parent, every other core singleton. Analytic normalized-trace bounds plus 22 exact integer certificates (49,208,914 inequalities). [Standalone exact certificates](sims/residual5_certificates.cpp). The 245-element example cannot be a counterexample to the original for any factorized weights.

Direct current source answers unavailable; novelty and independent review pending. Next attack the three common-parent structures at d=5. No complete-original count increment.
