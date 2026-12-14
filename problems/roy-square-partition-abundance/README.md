# Roy Conjecture 3.2 — exact multiplicative signs for square partitions

**Status:** Complete candidate, awaiting verification.

For the unrestricted perfect-square partition function p, Roy's Conjecture 3.2 predicts the exact sign of p(m)p(n)-p(m+n) for every positive m<=n (Table 2). The author-side proof settles every row, including all equality and reversed-inequality exceptions.

- [Complete proof and exact sign table](results/proof.md), blob `d25e60df262579f74b02d4716bf79c432f058aa9`.
- [Exact arithmetic verifier](sims/verify_square_abundance.py) (two enumeration methods).
- [Lean finite and arithmetic certificate](sims/SquareAbundance.lean), eleven declarations passed with strict no-sorry flags. The combinatorial lemma itself is a prose proof.
- [Result record](../../results/records/roy-square-partition-abundance.md).

**Method.** For a set of allowed parts {1,a} union B, a>=2, with B above a and gaps >=2a-1, write P for all partitions, Q for partitions omitting a. The proof groups partitions into disjoint crossing-part fibers, showing Q(m+n)<=P(m)Q(n) for m>=a. The recurrence for P then makes the multiplicative margin nondecreasing by steps of a in either sufficiently large coordinate. For squares a=4 this reduces the infinite conjecture to counts through 31 and the elementary 4/9 numerical semigroup.

**Source:** Arindam Roy, [arXiv:2404.03153v4, Conjecture 3.2 and Table 2](https://arxiv.org/html/2404.03153v4); [published article](https://doi.org/10.1007/s00026-026-00847-5). Gajdzica's [prior large-argument theorem](https://arxiv.org/abs/2401.16267) does not by itself establish the exact rows; the new proof does not depend on it. Exact preprint scope matched, published final table independently checking remains due. Scoped literature search 2026-12-13 found no complete earlier sign classification; priority HOLD until independent checking. Do not count as internally verified yet.

**Next:** Two nonauthor reviewers should check the crossing-fiber lemma, all sign rows, source match, and priority, including recent 2026 restricted-partition papers. Broader application to other power-partition functions is open for exploration.

## Companion results (same gap lemma)

- [Exact sign classification for all higher-power partitions](results/higher-powers.md), blob `384a6f98e525996e8345f05faa95e12a29fb0cea`: universal strict/equality region for d>=4; complete cubic table; Apéry formula for all small arguments; sharp uniform thresholds. [Python checker](sims/verify_power_abundance.py).
- [Roy Conjecture 5.1, ary partitions](../roy-ary-partition-abundance/README.md): separate original question, completely classified for every base. New [shared Lean certificate](sims/PowerAryAbundance.lean), twelve declarations passed.
- Prior comparison: Gajdzica's Theorem 3.1 (arXiv:2401.16267) is a related finite-reduction lemma under gaps at least min B and argument restrictions. Our proof uses gaps at least 2a-1, with no restriction on n and m>=a; this reaches squares (minimum gap 7, min B=9). Priority HOLD pending independent literature review.
