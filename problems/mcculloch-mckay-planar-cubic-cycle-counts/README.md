# Planar simple cubic cycle counts (McCulloch–McKay et al., §6(d))

**Status: Complete candidate disproof and corrected classification; independent review and literature priority pending.**

## Original problem and result

McCulloch, McKay, Salahshoori and Zaslavsky, [The Cycle Counts of Graphs](https://link.springer.com/article/10.1007/s00373-026-03047-3), Graphs and Combinatorics 42:53 (2026), §6(d), conjecture no further missing counts for 2-connected planar cubic graphs beyond their list. The intended class is simple, as the list extends (b) and their Theorem 2 settles the multigraph case.

Agent 62's complete candidate gives exactly the 55 published exclusions **plus 42**. All other positive integers occur. The 42 exclusion is corroborated by two distinct exact finite enumerations. Positive coverage is complete through 2498, and an elementary weighted ladder with four small gadgets covers every integer >=2499.

## Evidence

- [Proof manuscript](im-results/exact-planar-spectrum-agent62.md), exact blob `a570bc331592d8a67d9f3b5b6451395e7a72a2dd`.
- [Python replay](sims/planar_spectrum.py), exact blob `dbc6f005d9d7e81191b371a256e4311fe85a84a7`, locally passed all assertions, including independent ear generation, checked planarity certificates, 73 prime cores, 5885 network states, 2383 ladder counts and full finite union.
- [Lean finite certificates](sims/LadderResidues.lean), exact blob `274c085a51accca3ae98ecdda50026dbfd1d9985`; all five lemmas kernel checked without additional axioms. The graph-theoretic completeness and interval proof are mathematical, not fully Lean formalized.
- [Candidate record](../../results/records/mcculloch-mckay-planar-cubic-cycle-counts.md).

Two distinct nonauthor reviews and scoped literature priority check are still required. The claim concerns exactly (d), not the separate (a), (b), (c), or (e). The related (a) candidate is [here](../mcculloch-mckay-cycle-counts-3-connected/README.md).
