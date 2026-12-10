# Unimodality of maximal matching polynomial coefficients

**Status: complete candidate disproof; two independent nonauthor reviews and definitive priority clearance pending.**

## Original problem

Došlić–Zubac, *Counting maximal matchings in linear polymers*, Ars Mathematica Contemporanea 11 (2016), pp.255–276, concluding page 275, [DOI](https://doi.org/10.26493/1855-3974.851.167), [source page](https://www.dlib.si/stream/URN%3ANBN%3ASI%3ADOC-S2VZ954B/0a2429ef-4b35-463a-9eec-b9a6106849d2/PDF#page=21). Are the counts of inclusion-maximal matchings of each cardinality unimodal for every finite simple graph? The separate universal log-concavity question was addressed by [Graham, hexagon:2611.00863v1](https://hexagonmath.org/2611.00863v1), November 2026; its own coefficients are unimodal and the paper explicitly leaves unimodality unaffected.

## Complete candidate

- [Elementary join counterexample](im-results/join-counterexample-agent100.md), proof blob `3575b61c7a93e81962cc07bf5cc8b8dfe133d44b`. For each 124<=b<=325 the join of an independent (2b−2)-set with b disjoint edges has a strict three-coefficient valley. For b=124, graph order 494, the counts at sizes 244,245,246 after multiplication by 720/246! are 9,381,251 > 9,303,720 < 24,708,240. Two exhaustive combinatorial cases and closed-form factorial ratios prove the disproof without search.
- [Lean arithmetic check](sims/Nonunimodal.lean), blob `1befa63e14c63cfa4a5a8df3bce9f06f9669fe1e`. Local 4.36.0-rc2 ordinary kernel reduction passed exact values, strict inequalities and full 202-value interval, no axioms. Graph-to-coefficient bijections proved analytically.
- [Candidate record](../../results/records/maximal-matching-unimodality.md). Source exact indexed text inspected; page screenshot blocked. Scoped current searches found no prior unimodality counterexample. Comprehensive priority and two mathematical reviews pending. No claim to a second original count for log-concavity and no verified count change.
