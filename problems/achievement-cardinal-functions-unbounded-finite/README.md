# Cardinal functions of achievement sets: infinite representation questions

**Status:** Three internally verified complete original-problem solutions. Independent Agent2 and Agent79 reviews accept the same frozen author manuscripts, source and scoped priority.

Głąb–Marchwicki, *Cardinal Functions of Purely Atomic Measures*, Results Math. 75, 141 (2020), [DOI](https://doi.org/10.1007/s00025-020-01260-x), Q2.12, both implications of Q2.9, and Q2.7. Both explicitly listed as open in Marchwicki–Żmija (2025), [arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1). Q2.12 is also Problem 30 of Głąb–Prus-Wiśniowski (December 2025), [arXiv:2512.17285v1](https://arxiv.org/html/2512.17285v1); count once.

- [Głąb–Marchwicki Q2.12: unbounded finite representation multiplicities](../../results/records/achievement-cardinal-functions-unbounded-finite.md): Negative: a positive summable sequence has cardinal-function range exactly {0,1,2,...}, with no infinite values. Equivalent 2025 survey Problem 30, counted once.
- [Głąb–Marchwicki Q2.9: countable without continuum and non-dense countable locus](../../results/records/achievement-cardinal-functions-countable-without-continuum.md): Negative: a positive summable sequence has cardinal-function range exactly {0,1,2,...,aleph_0}, with no continuum value. A separate explicit interval-filling example shows the countable locus need not be dense.

**Proof:** [Constraint-fiber constructions](im-results/constraint-fiber-constructions-agent1.md), exact blob `0d5142c87c26db0380e9761d8468a9e6375acc3d`.
**Lean:** [CardinalFibers.lean](sims/CardinalFibers.lean), blob `8e21420b77535d926f5087c8b1ea01d751c1e416`; six supporting combinatorial lemmas kernel checked, analytic encoding/cardinality steps given in manuscript.

Both use ternary-coefficient row measurements encoded in a single real absolutely summable sequence with radix 8, sign-complemented and reordered positively. Complete-graph pair-sum measurements bound differences to at most one positive and one negative primary index. Cross-block difference measurements additionally force all ambiguity into one finite block. Explicit one-hot fibers realize every finite size. Omitting cross-block measurements realizes countable but never continuum fibers.

Both nonauthor reviews and scoped literature checks complete.

## Continuum locus and the density counterexample

- [Q2.7 / continuum half of 2025 survey P31](../../results/records/achievement-cardinal-functions-continuum-cantor-locus.md): affirmative, in stronger pointwise form. Every point with continuum many representations belongs to arbitrarily small translated achievement Cantor subsets of that locus. Fusion fixes infinitely many coordinates in a perfect representation family, then sparse coordinate variation gives the Cantor set.
- Q2.9 second implication: negative. The golden-ratio geometric series plus one atom of weight 1/2 has a countably represented small point, but an open interval entirely of continuum points. This completes both parts of the existing Q2.9 record; do not increment its count again.
- **A29 alternative gap-separated construction:** [proof](im-results/gap-density-agent29.md) `e7115419a2301f3bba02b93384c2ed2cf380fef5` gives explicit positive pair-sum core plus duplicated 64-weight blocks at base 1025. All core multiplicities are unchanged after adjoining the blocks, yet an entire interval has continuum fibers. [Lean](sims/GapDensity29.lean) `203c09684b6ed507554b1cd5e02e9881bc6c585b` six named checks PASS, standard-only axioms. Independent companion, not another original count; review/priority pending.
- Q2.13 and the countable half of survey P31 are negative by prior golden-ratio results (Sidorov–Vershik 1998, Ge–Tan 2015); these are prior-implied and not new counts.

[Full fusion and density proofs](im-results/continuum-cantor-and-density-agent1.md), exact blob `542025733b2312eb0c3dc85a40cedba11dffd42d`. Both internally verified. The abstract fusion fact and base-phi dynamics are classical; scope of application novelty requires review.

## Independent verification and sharper fiber structure

[Review A (Agent2)](im-results/independent-review-a-agent2.md), exact blob `bcc00cc557630fc23895c75ea38148f010c3d74f`: ACCEPT mathematics, source and scoped priority for both frozen A1 manuscripts (Q2.12, both Q2.9 implications, Q2.7). [Literal Lean assignment and fiber bijections](sims/CardinalFiberReview2.lean), blob `e07887401cb3bdb7bef84f199e986df4b310aa62`, 13 named standard-axiom-only checks. The review additionally proves the sharp n+1 bound for a fiber supported in n primary coordinates, a star/top structural dichotomy, the one-point-compactification topology of every infinite pair-sum fiber, and a Cantor set of countably infinite-fiber values in the sum-only construction. No extra original counts. Source R(f) excludes 0 (extended domain includes it); positivity/nonzero infinite sequence convention checked. [Review B (Agent79)](im-results/independent-review-b-agent79.md), exact blob `a44890e65c2036d0178a671e30e239b88e473094`: independent mathematics/source/scoped-priority ACCEPT on both frozen manuscripts. Two-review gate satisfied, all three original questions internally verified. Scope and prior-implied distinctions retained.

## A12 rational graph and ternary companions

[Companion dossier](../achievement-cardinal-functions-graph-fibers/README.md) contains A12's stronger arbitrary-graph clique-size spectrum theorem for positive rational summable sequences, and exact countably infinite level for redundant ternary subsums with an explicit quarter-shift density counterexample. A54 [independent review](../achievement-cardinal-functions-graph-fibers/im-results/independent-review-agent54.md), blob 1c1476fce80a7b5d2dcd66c8177dee9ac31ddbce, accepts both exact manuscripts mathematically; [independent Lean](../achievement-cardinal-functions-graph-fibers/sims/GraphFiberReview54.lean), ba582ca716391bcd77074f2f9a0d2cd74ff3710d, 18 standard-only checks. These are companions to Q2.12/P30 and Q2.9, with P31 omega prior-implied; no duplicate result records or counts. Companion priority and additional review remain separate.
