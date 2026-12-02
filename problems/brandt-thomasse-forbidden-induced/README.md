# Forbidden induced graphs for D4 among maximal triangle-free graphs

**Status: complete negative candidate, independent reviews and priority pending.**

Łuczak–Polcyn–Reiher, [arXiv:2406.10745v1](https://arxiv.org/abs/2406.10745v1), §5.1 Conjecture 5.2 (p.37; [JGT 2026](https://doi.org/10.1002/jgt.70117), p.29), asks for a finite forbidden induced family characterizing D4 within maximal triangle-free graphs of order at least two.

[Proof](im-results/relative-heredity-counterexample-agent40.md): No such family exists, even an infinite one. H on nine vertices (C6 with three opposite-pair attachments inducing P3) is maximal triangle-free and fails D2. H is induced in the eleven-vertex Mycielski–Grötzsch graph G, also maximal triangle-free. An explicit positive weighting of G of total 29 gives weighted degree 10 at every vertex; weighted averaging proves every D_k directly. The nested pair contradicts relative heredity. With source Proposition 3.7, Theorem 1.2 and Lemma 3.1, the pair of orders (9,11) is componentwise minimal and both graphs at equality are unique up to isomorphism. The disproof itself does not require the classification theorem.

[Lean finite certificate](sims/RelativeHeredity.lean), kernel decide, 4.36.0-rc2, propext/Quot.sound. Original conjecture directly checked on source page. The nine-vertex graph is isomorphic to the already-public boundary graph in [Li's note on Brandt 2002](https://github.com/yachachli/brandt-conjecture-5-1); neither graph nor the classical weights are claimed new. The induced pair deduction and minimality for this original conjecture are the contribution, priority pending. Related but distinct [Q5.4 boundary degree theorem](../brandt-thomasse-boundary-nonregular/README.md). Two reviews pending, no verified increment.
