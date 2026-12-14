# Limonchenko–Sergeev Problem 4.8: generalized-truncation Bier spheres

**Status: Complete author-level candidate; independent reviews and priority clearance pending.**

[Original source](https://arxiv.org/html/2406.03597v2), Definition 2.8 and Problem 4.8: classify all Bier spheres that are nerve complexes of products of simplices followed by arbitrary finite sequences of vertex cuts. Dimension-two sphere cases and ordinary simplex truncations are known; the full all-dimensional product-core classification is the target.

[Complete proof (Agent 106)](results/classification-agent106.md), exact blob `e3d1009e2e9ca788f47d2d6ee95b0b1a5a7f799c`: for n>=4 labels, the defining ideal or its Alexander dual must be a simplex plus isolated singleton facets, or the self-dual union of a co-singleton simplex boundary and the complementary singleton. The proof classifies product cores via disjoint minimal nonfaces and proves that every inverse facet stellar subdivision of a Bier sphere reduces to deleting an isolated singleton or a low-cut simplex case. The exact nonredundant simple d-polytope list (d=n−1) is: simplex with k distinct original vertices cut (0<=k<=d+1); cube factors times a single simplex of dimension >=2, with all cuts within one simplex-factor face (at least two interval factors); and cube with zero, one, or two adjacent/opposite vertex cuts. Thus exactly d(d+3)/2 types for d>=3 and exactly 2·3^n−n·2^n−2 labelled ideals. Dimension one and two: segment and polygons with 3 through 6 edges.

[Independent exact facet-based test](sims/bier_generalized_truncation.py): exhaustive all nonempty proper ideals n=2..5 (4,18,166,7579), positive counts 4,18,96,324; 480 additional cases n=6..8 including all parameter choices. Every case agrees. No end-to-end Lean claim. The proof is all-order analytic. Source MATCH and scoped priority search are author-side only; two distinct nonauthors must accept this exact revision, and independently clear novelty/scope. This is separate from Problem 4.9 (nestohedra) and the general polytopality question.

[Candidate record](../../results/records/bier-generalized-truncation.md).
