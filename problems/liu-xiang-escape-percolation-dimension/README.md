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

[Candidate record, second question](../../results/records/liu-xiang-escape-percolation-dimension-q2.md). Author-level; two nonauthor reviews and source/priority clearance pending. Version-labelled indexed pp. 5–7 inspected; direct source PDF/screenshot failed. Scoped search found no separate solution; independent novelty assessment needed.

## Remaining research

1. Reconstruct the complete proof of the second question and check source fidelity, in particular diagonal completion and the exact nonstationary threshold definition.
2. General bounded-degree quasi-isometry invariance: full escape-volume property transfers, but an arbitrary witness kernel need not transport via a finite-to-one quasi-isometry without a loss of row mass and critical threshold. Seek an exact near-critical transfer or counterexample. Do not equate this general problem with the solved candidate on quasi-transitive classes.
