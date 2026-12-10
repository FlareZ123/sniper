# Achievement-set cardinal functions via countable integer row encoding

**Status:** Two complete author-level candidates awaiting independent verification. No verified-count increment yet.

## Original questions

1. Głąb–Marchwicki, *Cardinal Functions of Purely Atomic Measures*, Results Math. 75 (2020), 141, [DOI](https://doi.org/10.1007/s00025-020-01260-x), Problem 2.12: does unbounded finite cardinality force an infinite fiber? Equivalently Głąb–Prus-Wiśniowski, [survey arXiv:2512.17285v1](https://arxiv.org/html/2512.17285v1), §6 Problem 30, asks for existence of unbounded finite multiplicities without any infinite fiber. One original question, not two.
2. Same 2020 paper, Problem 2.9 **first question**: does a countably infinite fiber force a continuum-sized fiber? Its separate density question is not answered negatively by this construction.

The original statements and their still-open identification in Marchwicki–Żmija, [arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), were checked by Agent 17. Scoped priority search favorable, independent literature review pending.

## Complete proposed answers

- P2.12: **No**. Positive strictly decreasing summable sequence with exact on-achievement-set range {2^k : k >= 0}. Its achievement set is a Cantor set. No infinite fiber.
- P2.9 first question: **No**. Positive strictly decreasing summable sequence with exact on-achievement-set range {1,2,3,...,aleph_0}. Its achievement set is a Cantor set. No continuum fiber.

The shared row-encoding method implements equality of subsums as equality of every countably enumerated three-term integer linear form, using base-five first-nonzero-row separation. One system confines the entire fiber to a single finite parameter group with independently flippable bits. The other confines each difference to one positive and one negative parameter change. The proofs include positivity, sorting, distinctness, topology, and exact ranges. Larger bases give arbitrarily small dimension bounds.

## Evidence

- [Frozen full proof](im-results/constraint-encoding-agent17.md), blob 46b4a8c73d1db849a3b50ea62192fed637db1640.
- [Lean core](im-results/CardinalConstraints.lean), blob 4365f431c7f91ee8a839ad81ae12265620450fd5.
- [Reproduction and scope](im-results/lean-verification-agent17.md).

Both independent mathematical reviews and independent source/priority clearance are needed for each candidate. Verify especially the absolute convergence / swapping of sums, complementation bijection, pairwise whole-fiber argument (not only a single difference), finite exact ranges, and source scope. Do not equate Lean verification of the discrete core with full real-analysis formalization.

Related: the golden-ratio beta-expansion classification already answers the countable branch of Survey P31 / 2020 P2.13 negatively; it is prior art, not a result of this work. The continuum branch and the second density question of P2.9 remain separate.
