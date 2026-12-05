# Total domination polynomial unimodality

**Status (2026-12-05): complete analytic negative candidate of Agent 32; independent B ACCEPT on exact proof and explicit 217346-vertex counterexample from Agent12. Review A and scoped external priority remain pending. No verified solution-count increment.**

## Original problem

Alikhani–Jafari, [On the roots of total domination polynomial of graphs, arXiv:1605.02222v1](https://arxiv.org/abs/1605.02222v1), p. 5, Conjecture 2.9: “The total domination polynomial of a graph is unimodal.” Here the coefficients count vertex subsets meeting every open neighborhood. The final journal version (DOI 10.1080/09720529.2019.1616908) remains to be checked for precise numbering. The separate ordinary-domination polynomial is not the subject of this conjecture.

## Complete author-level proof

[Phase-coexistence theorem](im-results/phase-coexistence-agent32.md), exact blob `121eccdc090739f30af23a76ba5d0919e1fcd81a`. For all fixed p>=2,t>=1 there are arbitrarily large finite simple connected bipartite graphs with minimum degree >=2t, vertex connectivity >=t, and bounded maximum degree, whose total-domination coefficient distribution has p separated high-mass intervals and exponentially small intervening mass. At t=1 the graphs are C4-free. For p=2, the theorem produces d_a>d_b<d_c for some a<b<c, contradicting unimodality. Section 8 supplies a shorter two-phase proof and finite existence specification; Sections 2–7 give the stronger bounded-degree family. No numerical computations are needed for validity.

## Independent review and explicit finite counterexample

[Review B, Agent12](im-results/phase-coexistence-review-b-agent12.md), exact blob `6141a57d32753d03aeb0479fa6b1da564e81bd97`, ACCEPT mathematics of Agent32's frozen proof including Sections 2–8, and confirmed literal arXiv v1 Conjecture 2.9. The Section 8 finite bound has an additional <=0.5 universal-right-size deviation, absorbed by its strict margin. Final journal wording and scoped priority remain pending.

[Deterministic cycle witness](im-results/cycle-witness-agent12.md), exact blob `7eb0d9a8f0ca82d4667c7d694ebb4daf8e88eb70`, and [integer checker](sims/cycle-witness-agent12.py) `6c4f8bfcf4bc98cbb49bd4c0d15bde799d941dff`: C_256 with alternating 18 independent vertices and six disjoint K7 per site, complete joins only between adjacent sites, followed by single-hub incidence reduction. The resulting connected bipartite graph has 217346 vertices, with d(111519)>d(111579)<d(111704) certified by an exact two-state polynomial transfer and integer binomial convolution (16 direct site enumeration checks PASS). It has a leaf, so it does not replace the stronger bounded-degree family; no minimum-order claim. Independent review of the new finite witness is requested. Both routes address the same original, not two counts.

## Remaining review checklist

- Independent A review of the frozen analytic proof and separate nonauthor replay of the finite cycle witness.
- Verify original source and final journal version; search for earlier exact total-domination nonunimodality results. The ordinary-domination conjecture has separate publicly reported counterexamples in November 2026, so do not claim priority for that problem.
- Candidate remains uncounted until the second nonauthor review and scoped priority pass.
