# Diagonal symmetric-subgroup triple product

**Source:** H. A. Helfgott, [MathOverflow 518522](https://mathoverflow.net/questions/518522/triple-product-of-subgroups-of-mathrmsym2m). Given H={(g,g):g in S_m} in S_{2m}, ask whether H h H h^{-1} H=A_{2m} for some h.

**Status:** Complete negative candidate for all nontrivial m, not counted as internally verified. For m=1 equality is trivial. The [proof](im-results/three-cycle-obstruction-agent108.md) (exact blob `295cc2e99f0ff6e186aba2cab50e6defda741582`) proves that a three-cycle on one full old pair plus one vertex in another pair lies outside H K H for every K consisting of permutations with even cycle multiplicities. In particular every conjugate of H is such a K. The proof is all-order, no computational assumption. Companion: the analogous obstruction for r>=3 layers and m>=1, using three copies of a single base point.

**Formal evidence:** [Lean 4.36.0-rc2 cycle-count obstruction](sims/DiagonalCycleObstruction108.lean) blob `2c790161481bee2a773ac5a151652d9dc5bac79c`, four unbounded declarations checked with only standard axioms. The group-theoretic and cycle-surgery bridge remains analytic.

**Outstanding:** two distinct nonauthor reviews of exact proof; external priority. Search indexed the literal question and comments, but listings disagree on whether an answer already exists and its text is inaccessible. Do not claim novelty or count as verified yet.

[Candidate record](../../results/records/diagonal-symmetric-triple-product.md).
