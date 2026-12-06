# Nowhere-zero group irregularity strength: additive constant

**Status:** complete original candidate (A62), independent mathematical reviews and source/priority disposition pending. No count increment.

**Original:** Anholcer–Cichacz–Przybyło (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204), [DOI](https://doi.org/10.1016/j.amc.2018.09.056), Conjecture 4.1. Asks for an absolute constant C such that every finite simple graph on n vertices without components of order below three satisfies s*_g(G)≤n+C, where the minimum is over group orders working for every Abelian group of that order, with nonzero edge labels and globally distinct incident sums.

**Complete theorem:** C=58 suffices. In fact every Abelian group of any odd order divisible by three and at least n+53 admits the labeling, even with no zero vertex weight. This is a separate original scope from the general exact determination [P1.3 dossier](../nowhere-zero-group-irregularity-strength/README.md).

- [Complete manuscript](im-results/skolem-star-tiles-agent62.md).
- [Lean certificate](sims/NowhereZeroStarTilesAgent62.lean), exact blob `e9f9f7fe79bfbc6788479eadaab7269a20a534f0`: abstract Abelian-group 24-element tile, six center-sum relations, atom disjointness/coverage, injection into actual group, resource arithmetic, explicit order choice. Lean 4.36.0-rc2 kernel PASS with standard axioms only. Skolem theorem and graph reductions analytic.
- Central mechanism: a subgroup of order three allows four arbitrary inverse quotient coset pairs to be tiled into six distinct four-stars. Lift the published odd-order Skolem partition of the quotient into actual good sextuples. Reserve whole blocks for even stars, pairs of triples for odd stars/zero-sum parts, and inverse pairs for the remainder. At most 38 labels lost to rounding and 15 to unused quotient cosets. A graph weight-set transfer for distinct nonzero weights with group-size surplus removes zero edges (Jones–Zhang/A25 technique credited); stars/triangles direct.
- Published prerequisite: Tannenbaum (1981), Theorem 2, odd-order Skolem partitions; precise restatement Cichacz–Suchan DMTCS (2024), Def. 1.4/Thm. 1.5. Bounded priority search found 2025 ordinary irregularity and 2026 directed signed irregularity results, not this complete nowhere-zero bound; direct source PDF transport unavailable. Wider priority and two independent nonauthor reviews remain necessary.

Review the exact original scope, full coset tile and lift, arithmetic and all graph component cases, source theorem applicability and later literature.
