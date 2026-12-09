# Released packing polytope

**Source:** Fekete, Hinrichsen, Leoni, Lopez Pujato, [Released packing functions in graphs](https://arxiv.org/abs/2608.11169), arXiv:2608.11169v1, §§4–5 and Observation 2.2(iii). The paper leaves general polyhedral characterization and equality of released and ordinary optima open.

**Status:** substantial partial resolution, pending independent proof and priority reviews; no verified original-problem count increment.

- [Facet theorems](im-results/facet-theorems.md): exact local convex hull for positive heterogeneous bounds; necessary and sufficient finite combinatorial criterion for every subset big-M inequality; complete polynomial-time characterization for every uniform upper bound and capacity; NP-completeness of recognizing a full-neighborhood facet even with fixed uniform upper bounds and a universal center.
- [Diagonal optimum and equality](im-results/diagonal-optimum.md): exact min-cut optimization when k_i=u_i>=2, and complete graph characterization of equality with ordinary packing when uniform k=u>=2: coronas and isolates for u=2, edgeless graphs for u>=3.
- [Exact integer rank diagnostic](sims/check_uniform_facets.py): all 9,084 nontrivial subset facets on atlas graphs of order at most 5 and u=1,2,3; 19,800 full-neighborhood tests through order 6 (including trivial coefficient boundary), all PASS.

**Remaining:** global polytope facets beyond the subset family; generalized equality beyond the diagonal; independent review and scoped novelty checks. Zero upper bounds and nonzero lower bounds excluded from these results. The source §5 is a broad research program; the present theorems do not claim all of it.
