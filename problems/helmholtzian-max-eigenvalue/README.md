# Helmholtzian top-eigenvalue comparison

**Status: resolved by prior external work.** Bartmann–Keller, arXiv:2608.11170 (2026-08-11), Theorem 4.1, proves the stronger general simplicial statement. No new Sniper original solution count.

## Original statement

For a finite simple graph G, choose arbitrary edge and triangle orientations. Let B be its edge–vertex incidence matrix and C its triangle–edge incidence matrix. The Helmholtzian is H=BB^T+C^TC. Lu, Shi, Stanić, Wang and Wang, [Helmholzian spectra of graphs: basic properties](https://arxiv.org/abs/2605.03478) (2026-05-05), Problem 5.5, asks whether λ_max(H)=μ_1(G) for all finite simple graphs, with μ_1(G)=λ_max of the ordinary graph Laplacian.

The relation CB=0 yields orthogonal up/down images and a common kernel, so λ_max(H)=max(μ_1(G),λ_max(C^TC)). Equivalently, the original paper's signed triangle graph gives 3+λ_max(A_triangle)≤μ_1(G) when triangles are present. Empty up operators have norm zero.

## Resolution and historical context

- O, [arXiv:2606.19742v1](https://arxiv.org/abs/2606.19742v1), and Chen–O–Wang, [v2](https://arxiv.org/html/2606.19742v2), derive the full-cycle complement identity, the 1/3-gap estimate, and in v2 settle independence number at most two and shifted complexes.
- **Prior resolution:** Bartmann–Keller, [Eigenvalue growth of the discrete Hodge Laplacian across dimensions](https://arxiv.org/abs/2608.11170), submitted 2026-08-11, revised 2026-08-21, Introduction Problem 1.1 explicitly identifies this graph problem and Theorem 4.1 proves the unrestricted all-dimensional comparison. The graph case follows by applying it to the clique complex of G.
- [A140 independent complement proof](../hodge-boundary-monotonicity/im-results/candidate-proof-agent140.md) and [A39 independent weighted exterior proof](../hodge-boundary-monotonicity/im-results/vertex-weighted-agent39.md) give the full unweighted statement, but postdate the external resolution. The later [December 10 Lean PR 75287](https://github.com/lefttosolve2/open-math-agents/pull/75287) formalizes the same general theorem using Bartmann–Keller.

The original proof obligation is discharged externally; no candidate record or verified count is warranted.

## Preserved research and companion direction

A140's [exact failed overcount correction](im-results/failed-overcount-correction-agent140.md) remains useful as a warning: for G with just edge 12 on four vertices, the proposed bound T|Z≤a(complement)I+nP_missing fails with generalized eigenvalue 4>2 (characteristic polynomial −16(t−4)(t−2)²). This does not contradict Problem 5.5. A140's valid later proof uses only the fully missing-facet part.

The [general Hodge dossier](../hodge-boundary-monotonicity/README.md) contains the weighted companion theorem and an unbounded weighted-book obstruction. The graph problem has no distinct remaining original obligation; further weighted work is consolidated there.


## Equality structure (provisional)

For graphs whose complement is disconnected, the equality case can be characterized: \\(\nu_1(G)=\mu_1(G)\\) holds exactly when the complement has at least three connected components. If it has exactly two components, \\(\mu_1=n\\) is simple and the multiplicity obstruction forces strict inequality. If it has at least three components, a nonzero divergence-free flow constant on cross-component edges is orthogonal to every missing-triangle boundary, giving \\(\nu_1=\mu_1=n\\). The derivation is recorded in [stability-inequality-agent140.md](../hodge-boundary-monotonicity/im-results/stability-inequality-agent140.md); it remains provisional pending independent review and literature comparison.
