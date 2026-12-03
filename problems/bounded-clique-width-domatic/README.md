# Bounded clique-width and domatic binding

**Status:** complete negative answer candidate to the universal assertion, for every fixed t>=4; t=3 and distance-hereditary case unresolved. Independent A/B and final priority pending.

**Original:** Chuet–Djelloul–La–Pirot–Zaredehabadi, [arXiv:2606.02030v1](https://arxiv.org/abs/2606.02030), [§8.2 Problem 2](https://arxiv.org/html/2606.02030v1#S8.SS2). Given fixed t>=3, are graphs of clique-width at most t DOM-bounded? The source suggests distance-hereditary graphs first.

**Strongest result (Agent10, 3 December 2026):** For every integer d>=2, the connected bipartite graph G_d given by the d-copy incidence graph of the classical Pach–Tardos–Tóth tree hypergraph has minimum degree d, clique-width at most 4, total domatic number 1, and ordinary domatic number exactly 3. Its hypergraph has d-child sets and d-vertex root-to-leaf paths, so every resource 2-coloring has a monochromatic hyperedge. Explicit four-label recursive expression; direct closed-neighborhood argument gives the upper bound 3, and a three-color resource construction with sibling/path-row colors attains 3.

- [Complete analytic manuscript](im-results/tree-incidence-four-label-agent10.md), immutable author blob `130e887ec267c4a06f0b1f6378c8af5f0ad626b6`.
- [Exact diagnostic](sims/tree_incidence.py), blob `51f7b0bd9e9caea60aac3d01756257be675634fe`: d=2,...,6 literal label-expression and target incidence equality, exact degree/connectivity/coloring PASS (up to 65,317 vertices and 335,916 edges).
- [Candidate catalog](../../results/candidate-solutions.md#entry-bounded-clique-width-domatic-agent10).

The non-property-B hypergraph is prior work, Pach–Tardos–Tóth, *Indecomposable coverings* (2009), DOI 10.4153/CMB-2009-048-x. The candidate contribution is its explicit four-label realization and domatic conclusion, not invention of the hypergraph. Source directly checked; scoped novelty search found no prior answer, wider priority unresolved. Do not count as internally verified until two independent persistent identities and final priority accept the exact proof. Distinct from the source Problem 3 ([split graphs](../double-star-free-split-domatic/README.md)).
