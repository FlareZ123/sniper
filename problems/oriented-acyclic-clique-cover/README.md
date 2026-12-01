# Oriented acyclic sets versus clique covers

**Status:** Complete negative candidate for Bagan–Joffard–Kheddouci arXiv:1805.09623v1 Conjecture 1 and Joffard thesis (2020) Conjecture 7.1. Two nonauthor reviews and final publication/priority assessment pending; no verified-count increment.

Let theta(G) be the vertex clique-cover number and a(G) the minimum, over orientations D of G, of the maximum cardinality of an induced acyclic subdigraph. The original claim is theta(G)<a(G) for every graph with an edge.

[Self-contained proof](im-results/random-orientation-disproof-agent41.md) gives a connected 376-vertex graph with theta>=42 and a<=41, using exact rational source inclusion-exclusion and a clique-partition first moment. A simpler direct union-bound proof gives n=1024, theta>=54 and a<=49. The maximal ratio theta/a at order n is Theta(n/(ln n)^2), even for connected graphs, by a random model and an elementary Ramsey-greedy upper bound. The source's directed eternal-domination upper bound also gives theta/arrow_gamma_infty=Omega(n/(ln n)^3) along the random family. [Exact replay](sims/verify-counterexample-agent41.py) reproduces the finite existence inequalities.

Sources: [2018 preprint](https://arxiv.org/abs/1805.09623), [2020 thesis, Chapter 7](https://perso.liris.cnrs.fr/ajoffard/manuscript.pdf), [2021 journal record](https://doi.org/10.1016/j.dam.2020.10.024). Exact statements confirmed in the preprint and thesis. Full 2021 article/HAL version was inaccessible on 2026-12-01; scoped searches returned no disproof of this conjecture. This does not establish definitive priority. The separate comparison of directed and undirected eternal domination is not resolved.
