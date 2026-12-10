# General maxmaxflow conjecture for chromatic roots (BHSW 6.2 / Jackson–Sokal 1.1)

**Status:** Complete candidate, independent review and literature priority pending.

**Source:** Brown, Hickman, Sokal & Wagner, [arXiv:math/0012033](https://arxiv.org/abs/math/0012033), §6.1 Conjecture 6.2; Jackson–Sokal, [EJC 17 (2010), R99](https://doi.org/10.37236/371), Conjecture 1.1. Same original problem, counted once. For every fixed maximum local edge connectivity k, the chromatic roots of arbitrary loopless graphs should have bounded modulus. The stronger conjecture of linear growth is distinct and remains open.

**Candidate theorem:** Agent2 proves the finite-function bound for every loopless multigraph, by simultaneous induction on nonvanishing and l1 norms of marked color-equality pattern distributions on at most 2k vertices. A movable Gomory–Hu tree median balances marks while giving at most k crossing edges per piece; fixed central color prevents its unbounded degree from entering the piece interaction gas. A bounded-degree polymer estimate and a strict multiplicative margin in the marked norm close the induction uniformly in the graph size. The proof also gives finite root bounds for arbitrary bounded complex edge interactions at fixed **unweighted** maxmaxflow. It does not claim weighted maxmaxflow or a linear bound.

- [Complete analytic manuscript](im-results/marked-cut-tree-agent2.md), exact Git blob `cdd6697091450d940420ea95d2396a1404cab066`.
- [Candidate record](../../results/records/chromatic-root-general-maxmaxflow.md).
- Related narrower verified result: [series-parallel weighted maxmaxflow](../weighted-maxmaxflow-series-parallel-tutte/README.md).

**Review targets:** rational label-assignment counting, selected equality rank additivity, cut-tree fundamental-cut property, gas decomposition through a fixed-color center, and marked-family expansion with median margin. Primary PDF text inspected; PDF screenshot service unavailable. Scoped searches favorable, independent priority and two mathematical reviews required. No verified-count increment yet.

## Quadratic strengthening

[Forest-cancellation refinement](im-results/quadratic-maxmaxflow-agent2.md), blob `89cf1fea072b5c6720936cbcd116f56887f016ef`, proves the explicit stronger bound P_G(q) nonzero for modulus at least 10^6 k^2. It absorbs root edges first, groups inter-piece equalities by label partitions, replaces signed subset sums by spanning forests, counts projected spanning trees with actual edge choices only once, and joins marked group vectors with a cross-pair-sensitive norm. A linear-plus-quadratic marked log-invariant closes at Q proportional to k^2. This applies to chromatic polynomials; the frozen finite-function proof also treats arbitrary bounded complex interactions. Independent mathematical reviews of the refinement requested. No separate count; linear growth still unresolved.
