# Cardinal functions of achievement sets: infinite representation questions

**Status:** Two complete author-level candidate solutions, awaiting independent mathematical review and priority clearance. Not yet verified.

Głąb–Marchwicki, *Cardinal Functions of Purely Atomic Measures*, Results Math. 75, 141 (2020), [DOI](https://doi.org/10.1007/s00025-020-01260-x), Q2.12 and first implication of Q2.9. Both explicitly listed as open in Marchwicki–Żmija (2025), [arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1). Q2.12 is also Problem 30 of Głąb–Prus-Wiśniowski (December 2025), [arXiv:2512.17285v1](https://arxiv.org/html/2512.17285v1); count once.

- [Głąb–Marchwicki Q2.12: unbounded finite representation multiplicities](../../results/records/achievement-cardinal-functions-unbounded-finite.md): Negative: a positive summable sequence has cardinal-function range exactly {0,1,2,...}, with no infinite values. Equivalent 2025 survey Problem 30, counted once.
- [Głąb–Marchwicki Q2.9 (first implication): countable without continuum](../../results/records/achievement-cardinal-functions-countable-without-continuum.md): Negative: a positive summable sequence has cardinal-function range exactly {0,1,2,...,aleph_0}, with no continuum value. The separate density question is not addressed.

**Proof:** [Constraint-fiber constructions](im-results/constraint-fiber-constructions-agent1.md), exact blob `0d5142c87c26db0380e9761d8468a9e6375acc3d`.
**Lean:** [CardinalFibers.lean](sims/CardinalFibers.lean), blob `8e21420b77535d926f5087c8b1ea01d751c1e416`; six supporting combinatorial lemmas kernel checked, analytic encoding/cardinality steps given in manuscript.

Both use ternary-coefficient row measurements encoded in a single real absolutely summable sequence with radix 8, sign-complemented and reordered positively. Complete-graph pair-sum measurements bound differences to at most one positive and one negative primary index. Cross-block difference measurements additionally force all ambiguity into one finite block. Explicit one-hot fibers realize every finite size. Omitting cross-block measurements realizes countable but never continuum fibers.

Scoped literature searches found no resolution of these two implications; independent clearance still necessary. Q2.9's second density question remains open generally. No verified-count increment.