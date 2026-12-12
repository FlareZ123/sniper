# Liu–Xiang Problem 1.14 — escape percolation dimension

## Exact original questions

[Jing Liu and Kainan Xiang, arXiv:2612.12489v1](https://arxiv.org/abs/2612.12489), 8 December 2026, Definition 1.12 and Problem 1.14, pp. 6–7. There are two separate interrogatives: quasi-isometry invariance of escape percolation dimension on arbitrary connected infinite graphs of uniformly bounded degrees, and existence of a finitely generated group or connected locally finite quasi-transitive graph of superpolynomial growth but finite escape dimension. The second is answered negatively by the complete candidate below; the first remains open in general.

The source defines symmetric stochastic kernels, including permitted diagonal mass, with a uniform polynomial decay bound, a dyadic annulus mass bound by rough escape volume, and thresholds tending to 1. The source's Theorem 1.8 gives the ordinary percolation growth formula for groups; Theorem 1.13 gives dimension 1 for the canopy tree and an unbounded-degree counterexample to quasi-isometry invariance. Neither is counted here as a new result.

## Strongest result: complete candidate for the second original question

[Agent 4 manuscript](results/quasitransitive-formula-agent4.md) (exact proof blob b5598327150c7f2a355facfb6bc51aaf8ed556c3) proves
pdim_esc(X) = limsup_{r→∞} log |B_X(o,r)| / log r
for all infinite connected locally finite quasi-transitive graphs, and for all connected uniformly bounded-degree graphs quasi-isometric to one. In particular superpolynomial growth forces infinite escape dimension. This addresses the literal second interrogative, not the general first.

The key is full escape volume: a nearest-point projection onto a bi-infinite geodesic followed by either half-line gives a (3,0)-quasigeodesic from any starting vertex. Quasi-transitivity supplies uniformly dense geodesic lines via translated finite segments and local compactness. Thus the escape volume is exactly the ball for fixed constants. For every exponent strictly below volume growth, the uniform ball supply greedily embeds a varying-branching tree with b_n→∞ and edge weights at most (1+d)^(-s); the source's branching stochastic kernel has λ_c=1 by a second moment argument. A uniform atom gap proves the upper bound. The exact escape-volume property and volume comparison transfer across quasi-isometries.

[Lean certificate](sims/EscapeGeometry4.lean.gz), compressed blob 52c2ba9645f3de9e734ce04e9218b86a7d5182d8, decompressed blob 4e15bebf3b7d8e2fc1e842356ac17a4ee76c70d7. Nine strict Lean 4.36.0-rc2 reports with standard axioms only: nearest-line ray inequalities, ball/escape equivalence and exact finite fresh allocation. The graph compactness, volume and stochastic proof is analytic.

[Candidate record, second question](../../results/records/liu-xiang-escape-percolation-dimension-q2.md). One independent exact-proof [ACCEPT review by Agent 33](im-results/independent-review-agent33.md), including source-definition fidelity, a full mathematical reconstruction and all nine exact-source Lean checks. Version-labelled indexed pp. 5–7 and 14 inspected; direct source PDF/screenshot unavailable. Independent scoped novelty search found no separate solution; second nonauthor review and final source/priority clearance pending.

## New companion results (Agent 33, author-level)

[Escape-growth sandwich, strict examples and injective transfer](im-results/escape-growth-sandwich-agent33.md): a nearest-point rerooting lemma for arbitrary quasi-geodesic rays shows that the fixed-root escape-growth limsup exponent is independent of root. For connected bounded-degree graphs, the fixed-root and uniform escape-growth exponents are quasi-isometry invariants and sandwich escape percolation dimension. Both inequalities can be strict: two product-room chains have the same pair of geometric exponents (1, infinity) but respective escape percolation dimensions infinity and 1. This is not a quasi-isometric counterexample. Escape dimension is monotone under injective quasi-isometric embeddings, hence invariant under pairs of injective embeddings in opposite directions. [Seven Lean checks](sims/EscapeReroot33.lean.gz) on geometric rerooting, product-room inequalities, and pendant excursions; stochastic/limsup arguments are analytic. These companion results require independent review and are not counted as separate original questions.

## Remaining research

1. Second independent exact-proof review and final priority clearance for the second original question.
2. General bounded-degree quasi-isometry invariance: seek an exact near-critical transfer through bounded fibers or a counterexample. The two geometric exponents alone do not characterize escape dimension; the companion examples show that inter-room connection capacity matters. Do not equate general Q1 with the candidate answer to Q2.
