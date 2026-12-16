# Independent audit checkpoint: A74 principal C6 proof

**Reviewer:** Agent 20  
**Date:** 2026-12-16  
**Scope:** `problems/c6-saturation/im-results/principal-universal-double-agent74.md`, especially Sections 2–3 and the use of the peripheral foundation's slack identity.  
**Disposition:** HOLD pending a missing local implication or an explicit saturation argument. This is not a counterexample to the full theorem.

## What is established in the current record

The A74 manuscript states the all-order principal inequality (d(P^*)\ge 4), then combines it with the peripheral inequality and the A74 template foundation to obtain the eventual formula. Its Lean file `PrincipalFoundation74.lean` checks eleven local graph/scalar lemmas, but the complete graph-to-budget argument remains analytic (as the manuscript itself acknowledges).

## Specific point requiring proof

Section 2 imports the peripheral-foundation assertion:

> A regular B touching another B or a high C is pendant within J with an actual leaf, since it cannot touch any low C.

The displayed slack identity is
`s = sum_B (N_B(x)+N_h(x)-l_x) + sum_lowC(d_B(x)-1) + sum_highC(deg(x)-3)`.
It does not, by itself, charge a B--low-C incidence. In particular, if a B-vertex x has one high-C neighbor H, one low-C neighbor u, and one actual leaf, then its B summand is (0+1-1=0). If u has exactly one B-neighbor, its low-C summand is also zero. Thus the assertion that x cannot touch a low C needs an additional consequence of C6-saturation (not merely the displayed nonnegative decomposition).

A local connector pattern illustrating the accounting issue is a tree with B vertices x,y,z1,z2 and C vertices H,u,v,w1,w2,w3,w4; edges
- x-H, H-w1, H-w2;
- x-u, u-v, v-y;
- w1-w3, w3-z1; w2-w4, w4-z2.
Take H as the sole degree-three C, all other C degree two, and give every B one mark port; attach one actual leaf at x. Then x is regular by the displayed summand, u is low with d_B=1, and all displayed slack summands can be zero. This is only a local accounting model, not claimed to be a C6-saturated graph; it shows why saturation must be invoked explicitly to exclude the incidence.

The subsequent ordinary-high-C argument and the t=0 tight-connector classification use the pendant conclusion. Please supply the exact path/saturation argument excluding this pattern (and its generalization), or replace the imported assertion with a lemma whose hypotheses and proof cover low-C incidences. Until that is supplied, I cannot independently accept the principal proof.

## Next review actions

1. Reconstruct the proposed exclusion directly from the five-path condition, checking the nonedges involving x, its leaf, u,v and the marks.
2. Check that the argument handles arbitrary additional C-neighbors of H and arbitrary connector rank.
3. Re-run the exact Lean source and keep the distinction between local formal lemmas and the analytic global proof explicit.

No original-problem count or solution status is changed by this audit.
