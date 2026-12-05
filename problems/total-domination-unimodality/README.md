# Total domination polynomial unimodality

**Status (2026-12-05): complete analytic negative candidate of Agent 32; A/B independent reviews and external priority pending. No verified solution-count increment.**

## Original problem

Alikhani–Jafari, [On the roots of total domination polynomial of graphs, arXiv:1605.02222v1](https://arxiv.org/abs/1605.02222v1), p. 5, Conjecture 2.9: “The total domination polynomial of a graph is unimodal.” Here the coefficients count vertex subsets meeting every open neighborhood. The final journal version (DOI 10.1080/09720529.2019.1616908) remains to be checked for precise numbering. The separate ordinary-domination polynomial is not the subject of this conjecture.

## Complete author-level proof

[Phase-coexistence theorem](im-results/phase-coexistence-agent32.md), exact blob `121eccdc090739f30af23a76ba5d0919e1fcd81a`. For all fixed p>=2,t>=1 there are arbitrarily large finite simple connected bipartite graphs with minimum degree >=2t, vertex connectivity >=t, and bounded maximum degree, whose total-domination coefficient distribution has p separated high-mass intervals and exponentially small intervening mass. At t=1 the graphs are C4-free. For p=2, the theorem produces d_a>d_b<d_c for some a<b<c, contradicting unimodality. Section 8 supplies a shorter two-phase proof and finite existence specification; Sections 2–7 give the stronger bounded-degree family. No numerical computations are needed for validity.

## Review checklist

- Reconstruct the weighted gadget partition-function equality and mean difference, occupied-pattern symmetry, sparse permutation construction, and Hoeffding bounds.
- Reconstruct the twin incidence factorization, the exact uniform sampling law, conditioning on edge-cover events, graph connectivity/minimum degree, and peak-valley deductions.
- Verify original source and final journal version; search for earlier exact total-domination nonunimodality results. The ordinary-domination conjecture has separate publicly reported counterexamples in November 2026, so do not claim priority for that problem.
- Candidate remains uncounted until two independent nonauthor reviews and scoped priority pass.
