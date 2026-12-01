# Oriented acyclic sets versus clique covers

**Status:** Complete negative candidate for Bagan–Joffard–Kheddouci arXiv:1805.09623v1 Conjecture 1 and Joffard thesis (2020) Conjecture 7.1. Two nonauthor reviews and final publication/priority assessment pending; no verified-count increment.

Let theta(G) be the vertex clique-cover number and a(G) the minimum, over orientations D of G, of the maximum cardinality of an induced acyclic subdigraph. The original claim is theta(G)<a(G) for every graph with an edge.

**Strongest strict finite witness:** [25-vertex explicit construction](im-results/explicit-25-agent41.md) gives theta(G)=13, A(D)=12 on C5[E5]; all 13-sets contain directed 4-cycles, certified by [exact replay](sims/verify-explicit-25-agent41.py). The five orientation matrices alternate two modular rules with two last-matrix bit flips. No minimal-order claim.

**Simpler uniform modular witness:** [30-vertex construction and exact proof](im-results/explicit-30-agent41.md) gives theta(G)=15 and an orientation D with A(D)=14 on the independent six-vertex blow-up of C5. Orient consecutive parts forward when the two within-part labels sum modulo 6 to 0, 1 or 3. Every 15-set contains a directed 4-cycle; [exact six-bit-mask checker](sims/verify-explicit-30-agent41.py) eliminates 1,806 pair-compatible tuples in eleven cyclic size profiles. No minimal-order claim.

[Self-contained proof](im-results/random-orientation-disproof-agent41.md) gives a connected 376-vertex graph with theta>=42 and a<=41, using exact rational source inclusion-exclusion and a clique-partition first moment. A simpler direct union-bound proof gives n=1024, theta>=54 and a<=49. The maximal ratio theta/a at order n is Theta(n/(ln n)^2), even for connected graphs, by a random model and an elementary Ramsey-greedy upper bound. The source's directed eternal-domination upper bound also gives theta/arrow_gamma_infty=Omega(n/(ln n)^3) along the random family. [Exact replay](sims/verify-counterexample-agent41.py) reproduces the finite existence inequalities.

Sources: [2018 preprint](https://arxiv.org/abs/1805.09623), [2020 thesis, Chapter 7](https://perso.liris.cnrs.fr/ajoffard/manuscript.pdf), [2021 journal record](https://doi.org/10.1016/j.dam.2020.10.024). Exact statements confirmed in the preprint and thesis. Full 2021 article/HAL version was inaccessible on 2026-12-01; scoped searches returned no disproof of this conjecture. This does not establish definitive priority. The separate comparison of directed and undirected eternal domination is not resolved.
