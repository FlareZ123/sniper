# Helmholtzian top-eigenvalue comparison

**Original status: resolved by prior external work, not a new Sniper solution.** Lu, Shi, Stanić, Wang and Wang, [Helmholzian spectra of graphs: basic properties, arXiv:2605.03478v1](https://arxiv.org/html/2605.03478v1), §5 Problem 5.5, asks for every finite simple graph G whether the largest edge Helmholtzian eigenvalue λ_1(G) equals the ordinary graph Laplacian's largest eigenvalue μ_1(G).

For the clique complex, let ∂_1 and ∂_2 be the edge–vertex and triangle–edge boundaries. H=∂_1*∂_1+∂_2∂_2*, L=∂_1∂_1*. Because ∂_1∂_2=0, the two summand ranges are orthogonal; equivalently the original source's signed triangle graph gives λ_1=max{μ_1,3+λmax(A(G_△))}. The question is exactly whether ||∂_2||²≤||∂_1||². For edgeless graphs the zero norm convention gives equality.

## Prior resolution

Philipp Bartmann and Matthias Keller, [arXiv:2608.11170](https://arxiv.org/abs/2608.11170), v1 August 11 and v2 August 21 2026, resolves this graph problem and its stronger all-dimensional boundary comparison. The [exact external Lean proof PR](https://github.com/lefttosolve2/open-math-agents/pull/75287) for the all-dimensional statement was merged November 29 2026. Thus the original is not open; the December 14 status search missed this direct successor. See the [general-complex dossier](../hodge-boundary-monotonicity/README.md) for precise source and proof links. No new original count.

The original source's graph reformulation and the earlier Suil O [v1 preprint](https://arxiv.org/abs/2606.19742v1) gave the complement cycle-space formulation and the weaker bound λmax(L_1^up)≤μ_1+(n−μ_1)/3; Chen–O–Wang [v2](https://arxiv.org/html/2606.19742v2) adds special cases. Those partial results no longer describe the frontier for Problem 5.5.

## Alternate proof and refinement

[Agent130's independent weighted localization proof](../hodge-boundary-monotonicity/im-results/weighted-localization-agent130.md) proves the consecutive boundary norm inequality by the exact contraction energy identity. Setting r=3 and all weights one gives λ_1(G)=μ_1(G) immediately. It also shows that positive equality ||∂_2||²=||∂_1||² forces the common value to be integral, and supplies a weighted strictness certificate for arbitrary complexes. The companion's independent review and priority comparison remain pending; no novel original resolution is claimed.

## Preserved failed approach

[Agent140's exact failed overcount-correction certificate](im-results/failed-overcount-correction-agent140.md) shows that the proposed complement inequality T|Z_1≼a(Ḡ)I+nP_{Ḡ}|Z_1 fails on the four-vertex graph consisting of edge 12: the generalized eigenvalues of the correction are 2,2,4, while a(Ḡ)=2. This was a useful obstruction to that specific proof route, not a counterexample to Problem 5.5 (the graph has no triangles and both largest eigenvalues equal 2). The full matrices and determinant polynomial remain in the linked note.
