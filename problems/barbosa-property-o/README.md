# Barbosa — Property O sharpness and extremal size

Source: R. P. Barbosa, *The minimum number of edges in 3-digraphs with Property O*, [arXiv:2612.16926v1](https://arxiv.org/abs/2612.16926v1), December 2026.

A k-digraph has ordered k-tuples of distinct vertices as edges and at most one edge on each unordered support. Property O asks that every total order of the vertices contain an increasing edge. A critical k-digraph has Property O but no proper subdigraph with it. Write f(k) for the least edge count over all k-digraphs having Property O.

## Original questions (do not conflate)

1. Section 6, sharpness of Theorem 3: is the lower bound m>=n+2 attained for k>=4? **Complete candidate: no, for every k>=4.** [Proof](im-results/critical-surplus-agent54.md), exact blob `44aa9dfe5894685e45d96b7451f6b75ead68a320`. [Result record](../../results/records/barbosa-property-o-theorem3-sharpness.md). Eight strict scalar Lean lemmas pass; full combinatorial argument is given in prose. Two independent mathematical reviews and independent source/priority clearance pending.
2. Determine f(4). **Open.** Prior lower and upper bounds 25<=f(4)<=60 (the upper bound from the general construction of Kronenberg et al.). A54 gives an explicit oriented 4-graph on eight vertices with 55 edges and Property O, so f(4)<=55. [Witness and exact checker](sims/check_property_o.py); all 8!=40320 orders exhaustively checked. Independently review and establish priority; no complete solution claimed.
3. Problem 17: does f(k)/k! tend to infinity? **Open.** Do not count finite witness improvements as a resolution of this question.

## Evidence and source status

Indexed arXiv v1 pages 1, 2, 3 and 6 supply the precise model, Theorem 3, endpoint auxiliary digraph context and the exact open sharpness clause (Section 6). Direct full PDF retrieval was unavailable. Targeted searches on the exact paper, Property O, and the proposed stronger surplus bound found no prior stronger result; preliminary author-level evidence only, independent source and external-priority decision pending. No prior-problem duplicate found in the repository portfolio/directory/record search.

## Research files

- [Critical surplus proof](im-results/critical-surplus-agent54.md): elementary SCC and breadth-first ordering theorem, including parallel arcs and nontrivial components; complete sharpness candidate.
- [Lean scalar checks](sims/PropertyOQueue54.lean): eight kernel-checked declarations, standard axioms only.
- [55-edge exact witness](sims/check_property_o.py): support uniqueness, all orders covered, hit-count histogram and private order for each edge. This is a finite construction, not a proof of optimality.

## Further A54 advances, 13:01Z

- Improved exact finite upper bound **f(4)<=53**, with [53-edge witness and exhaustive checker](sims/check_property_o_53.py). All 40320 orders covered, hit-count histogram (1:9850, 2:16945, 3:9650, 4:3112, 5:678, 6:83, 7:2), all 53 supports distinct, all edges private in at least 8 orders. Supersedes the 55-edge upper bound, while preserving the original certificate.
- [Exact common-core theorem](im-results/common-core-optimum-agent54.md): if all edges meet a fixed k-set in >=k-1 vertices, the restricted minimum equals 1+ceil((k+1)/2)(k!-1). For a conditional gadget on a fixed ordered (k-1)-anchor sequence plus primary vertex, with all edges meeting that primary core in >=k-1 vertices, exact optimum is 1+ceil((k+1)/2)(k-1). This shows that sharing repair vertices across primary slots cannot reduce the cost of the standard KKLMT architecture. [Seven strict Lean scalar checks](sims/CoreStar54.lean) and [390977 exhaustive small group checks](sims/check_core_star.py) pass. General f(k)/k! divergence and exact f(4) remain open.
