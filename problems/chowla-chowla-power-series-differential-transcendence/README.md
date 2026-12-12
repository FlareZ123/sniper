# Chowla–Chowla power-series differential-transcendence conjecture

**Status: Candidate complete proof (A36, 2026-12-12).** Not yet internally verified.

## Original question and prior work
P. Chowla and S. Chowla, *On algebraic differential equations satisfied by some elliptic functions II*, Hardy–Ramanujan Journal 7 (1984), 13–16, [DOI](https://doi.org/10.46298/hrj.1984.107), explicitly conjecture in the abstract and on p.13 that the series `H_d(q)=sum_{n>=1}q^{n^d}` satisfies no algebraic differential equation for every integer d>2. The exact original abstract and p.13 were retrieved in searchable primary text (direct PDF screenshot was unavailable). The cubic case is credited to J. Helminen, [2026 release](https://zenodo.org/records/24492865); quartic and more general quartic-polynomial results to I. Pak, [hexagon:2611.01088v2, 2026-11-26](https://hexagonmath.org/2611.01088v2). Costin–Huang's earlier boundary expansions are relevant antecedents. Pak's higher-degree discussion identifies the unresolved contour, coefficient-algebra and arithmetic obstacles. Recent targeted search found no prior all-degree theorem; independent source and scoped priority review still required.

## Candidate result
[Exact proof](proof-agent36.md), Git blob `e727877d3951408465f349e60ee4a628b02ab113`. Proves the full conjecture for every d>=3, without assuming the prior cubic and quartic results. New range is d>=5. In rescaled Poisson summation, the d-1 inverse-branch contours of a degree-d polynomial form a tree on its d decay sectors by transitive transposition monodromy. This gives exact nonempty decaying-saddle decompositions, including the odd-degree endpoint. The exact common Laplace algebra has nonflat nonzero elements and uniform derivative bounds. Independent automorphisms of selected prime radicals isolate unique sums of minimal-real-part saddle rates, even for composite d-1. Polarization and disjoint Vandermonde bases force every differential-polynomial relation to be zero.

## Required checks
- Two distinct nonauthor reviewers on the same proof blob: in particular the contour tree, odd endpoint, exact Laplace algebra and uniform tail, prime-radical automorphisms including ramification, and multilinear polarization.
- Independent scoped literature priority for the all-degree theorem, including Costin–Huang and any later general result.
- No end-to-end Lean claim. The analytic and algebraic arguments are written in full; the proof uses standard covering theory and local algebraic number theory.
- [Result record](../../results/records/chowla-chowla-power-series-differential-transcendence.md). Count the conjecture once, not separately by d.
