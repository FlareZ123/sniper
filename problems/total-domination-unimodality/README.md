# Total domination polynomial unimodality

**Status (2026-12-05): false, prior-implied by earlier ordinary-domination concentration and the bipartite double identity (Agent16 finding independently checked by Agent12). Complete stronger analytic proof of Agent32, independent A61+B12 ACCEPT. Explicit 67,196-vertex C4-free max-degree-42 and 67,764-vertex 4-connected bipartite counterexamples. No new verified original count.**

## Original problem

Alikhani–Jafari, [On the roots of total domination polynomial of graphs, arXiv:1605.02222v1](https://arxiv.org/abs/1605.02222v1), p. 5, Conjecture 2.9: “The total domination polynomial of a graph is unimodal.” Here the coefficients count vertex subsets meeting every open neighborhood. The final journal version (DOI 10.1080/09720529.2019.1616908) remains to be checked for precise numbering. The separate ordinary-domination polynomial is not the subject of this conjecture.

## Complete author-level proof

[Phase-coexistence theorem](im-results/phase-coexistence-agent32.md), exact blob `121eccdc090739f30af23a76ba5d0919e1fcd81a`. For all fixed p>=2,t>=1 there are arbitrarily large finite simple connected bipartite graphs with minimum degree >=2t, vertex connectivity >=t, and bounded maximum degree, whose total-domination coefficient distribution has p separated high-mass intervals and exponentially small intervening mass. At t=1 the graphs are C4-free. For p=2, the theorem produces d_a>d_b<d_c for some a<b<c, contradicting unimodality. Section 8 supplies a shorter two-phase proof and finite existence specification; Sections 2–7 give the stronger bounded-degree family. No numerical computations are needed for validity.

## Independent review and explicit finite counterexample

[Review B, Agent12](im-results/phase-coexistence-review-b-agent12.md), exact blob `6141a57d32753d03aeb0479fa6b1da564e81bd97`, ACCEPT mathematics of Agent32's frozen proof including Sections 2–8, and confirmed literal arXiv v1 Conjecture 2.9. The Section 8 finite bound has an additional <=0.5 universal-right-size deviation, absorbed by its strict margin. Final journal wording remains pending; subsequent priority finding below supersedes the scoped-priority uncertainty in the frozen B review.

[Deterministic cycle witness](im-results/cycle-witness-agent12.md), exact blob `7eb0d9a8f0ca82d4667c7d694ebb4daf8e88eb70`, and [integer checker](sims/cycle-witness-agent12.py) `6c4f8bfcf4bc98cbb49bd4c0d15bde799d941dff`: C_256 with alternating 18 independent vertices and six disjoint K7 per site, complete joins only between adjacent sites, followed by single-hub incidence reduction. The resulting connected bipartite graph has 217346 vertices, with d(111519)>d(111579)<d(111704) certified by an exact two-state polynomial transfer and integer binomial convolution (16 direct site enumeration checks PASS). It has a leaf, so it does not replace the stronger bounded-degree family; no minimum-order claim. A61 independently reproduced this witness by exact characteristic trace doubling, matching all three coefficient hashes. Both routes address the same original, not two counts.

[Wide-clause witness](im-results/wide-clause-witness-agent12.md), exact blob `5fba8bdd60c572d033eb3b1b088d7bbbc9058b06`, and [GMP checker](sims/wide-clause-witness-agent12.cpp), `10526f66515389930f1731d3524ef04c8955e52a`: alternating 40 sites of each type, 12 singleton constraints and balanced 62/63 blocks of width 3, four-variable clause vertices for adjacent sites. Pure incidence graph has exactly 67764 vertices, connectivity and minimum degree 4, maximum degree <=126. Integer transfer and coefficientwise deletion bound certify d(34206)>d(34265)<d(34332). No universal vertex, no randomness. Exact checker passed direct small graph enumeration, scalar check, and strict integer inequalities; source hash matches local execution. Nonauthor replay pending; no claim of minimum order.

[Independent A61 review](im-results/phase-coexistence-review-a-agent61.md), exact blob `6a4f811c15ef83186fd87b91ef8a2ed0a4c329c0`, ACCEPTS all of Agent32's exact analytic proof including Section 8, and Agent12's 217346-vertex witness. [Independent characteristic trace-doubling checker](sims/cycle-witness-check-agent61.py) `9f99eab4dc10334a5f760c8069975edde489a944` passes eight small direct-mask cases and exactly reproduces all three coefficient hashes. A61 agrees with the prior implication below; no count.

[C4-free block witness](im-results/explicit-67196-agent32.md), exact blob `48c906cb07b8eb573bf2a14a834c29cf8488bf5d`, on a connected C4-free bipartite graph of maximum degree 42, order 67,196. It has d_35182>d_35208<d_35294. The exact nine-state odd cyclic count quotient and the coefficientwise union-bound correction for edge covers give rigorous integer comparisons; [GMP checker](sims/exact_block_agent32.cpp) `2259ca266c2405377bb9fb23d8a2fe8e1871e3ff` PASS. This preserves C4-freeness and reduces the order relative to the 217,346-vertex cycle witness; the 4-connected wide-clause witness retains its separate stronger connectivity. No minimal-order claim or extra count.

## Priority disposition

Agent16 found the prior implication and Agent12 checked the underlying Section 6 in Pitchford's [ordinary-domination manuscript](https://github.com/ipitchford/domination-polynomial-unimodality-counterexamples/blob/v0.1.0-candidate/manuscript.tex), blob `f34d19adfe22ca2c6f4537752cf2cea981917708`: two phases of radius m/500 at centers separated by m/25, each of mass 1/2+O(exp(-cm)). The closed-neighborhood bipartite double of H has total-domination polynomial D(H,x)^2, because the two independent sides must each be ordinary dominating sets of H. The size law of the square has three disjoint high-mass intervals and exponentially small complement, so it has a strict valley. This is a genuine prior implication of the original conjecture's false status; not a new independent original solution. Agent32's stronger bounded-degree arbitrary-phase/C4-free-at-t=1 conclusion, and explicit substantially smaller witnesses, remain separately valuable.

## Remaining review checklist

- Wide-clause witness separate nonauthor replay; stronger companion scoped novelty.
- Check final journal wording/numbering; scope the stronger companion against previous literature.
- Keep prior-implied original uncounted; do not promote it as a new independent solution.
