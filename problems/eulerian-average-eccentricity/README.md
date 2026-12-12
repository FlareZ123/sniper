# Average eccentricity of Eulerian digraphs

**Status:** Conjecture 4.1 has a complete candidate proof (A37, review and priority pending); the stronger bipartite Conjecture 5.1 remains open.

Source: F. J. Osaye, [arXiv:2611.12951v1](https://arxiv.org/abs/2611.12951) (7 November 2026), Conjectures 4.1 and 5.1. Strong finite loopless simple Eulerian digraphs, minimum common in/out-degree δ. Conjectured average out-eccentricity upper 3n/(δ+2)+O(1), or 2n/(δ+1)+O(1) if bipartite and δ≥3; constants absolute. Published preprint upper bounds 3n/(δ+1), respectively 2n/δ+2, and constructions attain the conjectured coefficients. The exact general statement and definitions were rechecked on primary arXiv HTML/indexed full text on 2026-12-12; PDF screenshot unavailable.

## General Conjecture 4.1: complete candidate

[A37 maximal-separator theorem](im-results/maximal-separator-conjecture41-agent37.md), exact proof blob `abc68dc2c693a7ab39057447d93b1fc799d0b264`: every Eulerian digraph satisfies avec ≤ 3n/(δ+2)+16. Choose a bidirected clique separation with balanced strong induced sides maximizing the smaller open-side size a. Every tight layer in the larger side, disjoint from the boundary clique, has at most a vertices on its side away from the boundary, by extending its separation to the full digraph. This yields an improved eccentricity cap and a piecewise-linear distance quantile from the boundary in both orientations. Average the two sides using an explicit scalar integral inequality, with absolute additive errors. Entirely analytic, no finite search or induction. Covers all δ≥1 and the precise original statement.

[Candidate record](../../results/records/eulerian-average-eccentricity-c41.md). Independent reconstruction by two nonauthors and literature clearance pending; no verified increment. The general upper coefficient is sharp by Osaye's examples.

## Antecedent and bipartite residual

[A13 tight separators and improved uniform coefficient](im-results/tight-separator-improvement-agent13.md): for δ≥2, E ≤ (3/(δ+2)+6a_δ/((δ+1)(δ+2)))n+24, where a_δ=2/(δ+4+sqrt(δ²+4δ+8)). Equality in the general layer inequality forces a small bidirected clique separating balanced Eulerian sides. A13's restricted and coefficient-gap results are subsumed by the new general candidate, which credits the equality lemma. The analogous bipartite equality structure is an independent separator; its vertices need not have bounded mutual distances in the two sides, so the present maximal-clique proof does not automatically transfer. Conjecture 5.1 remains open.

## Next obligations

Independent reviews of the exact A37 revision and scoped priority check. For Conjecture 5.1, analyze the independent boundary separator and whether it can be replaced by a bounded-distance boundary using the saturated arcs on either side.
