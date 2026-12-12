# Average eccentricity of Eulerian digraphs

**Status:** Both Conjectures 4.1 and 5.1 have complete candidate proofs (A37, independent reviews and source/priority decisions pending).

Source: F. J. Osaye, [arXiv:2611.12951v1](https://arxiv.org/abs/2611.12951) (7 November 2026), Conjectures 4.1 and 5.1. Strong finite loopless simple Eulerian digraphs, minimum common in/out-degree δ. Conjectured average out-eccentricity upper 3n/(δ+2)+O(1), or 2n/(δ+1)+O(1) if bipartite and δ≥3; constants absolute. Published preprint upper bounds 3n/(δ+1), respectively 2n/δ+2, and constructions attain the conjectured coefficients. The exact general statement and definitions were rechecked on primary arXiv HTML/indexed full text on 2026-12-12; PDF screenshot unavailable.

## General Conjecture 4.1: complete candidate

[A37 maximal-separator theorem](im-results/maximal-separator-conjecture41-agent37.md), exact proof blob `abc68dc2c693a7ab39057447d93b1fc799d0b264`: every Eulerian digraph satisfies avec ≤ 3n/(δ+2)+16. Choose a bidirected clique separation with balanced strong induced sides maximizing the smaller open-side size a. Every tight layer in the larger side, disjoint from the boundary clique, has at most a vertices on its side away from the boundary, by extending its separation to the full digraph. This yields an improved eccentricity cap and a piecewise-linear distance quantile from the boundary in both orientations. Average the two sides using an explicit scalar integral inequality, with absolute additive errors. Entirely analytic, no finite search or induction. Covers all δ≥1 and the precise original statement.

[Candidate record](../../results/records/eulerian-average-eccentricity-c41.md). Independent reconstruction by two nonauthors and literature clearance pending; no verified increment. The general upper coefficient is sharp by Osaye's examples.

## Bipartite Conjecture 5.1: complete candidate

[A37 directional-separator theorem](im-results/directional-separator-conjecture51-agent37.md), exact proof blob `4684be11b3401ae5c7ebe3a48453f33864da963a`: every strong simple bipartite Eulerian digraph with δ≥3 satisfies avec ≤ 2n/(δ+1)+14. A tight layer gives an independent balanced separator with uniform incoming neighbors on one side and uniform outgoing neighbors on the other. Contracting that boundary preserves outside distances; omitting its layers and adjacent centers removes all boundary mass from the counts. In the actual incoming-uniform side, any boundary root sees the other boundary vertices in one layer, and at most one tight center can split the boundary. Maximality yields the same piecewise-linear quantiles as the clique proof, including for arbitrary boundary size. Entirely analytic, with absolute additive constant. The exact numbered statement and definitions were checked in primary arXiv HTML/indexed full text; PDF screenshot unavailable. [Candidate record](../../results/records/eulerian-average-eccentricity-c51.md).

## Antecedent and obligations

[A13 tight separators and improved uniform coefficient](im-results/tight-separator-improvement-agent13.md) supplied the equality structure and earlier partial coefficient bounds. Both A37 candidates credit this antecedent. Each exact revision requires two independent nonauthor reviews and source/literature clearance; no verified increment. The stronger bipartite coefficient is false at δ=2 as noted in the source; the general theorem covers that degree.

## Sharp mean-distance companion

[A37 mean-distance theorem](im-results/sharp-mean-distance-agent37.md), exact proof blob `f51db1e0a7ef74159079b69601d7ef5f28237cf5`: mu≤3n/[2(δ+2)]+45 in general, and mu≤n/(δ+1)+45 in the bipartite case δ≥3. The new prefix quantiles control ordered pairs, not only eccentricities; a mixed coarse/refined cubic inequality handles all separator sizes, and explicit cyclic block constructions attain both coefficients up to absolute additive errors. Dankelmann's 2019 publisher abstract and Osaye's reference to his Conjecture 1 are available, but the original full conjecture text is inaccessible, so this is not counted as another original solution. Independent proof/source/priority review pending.
