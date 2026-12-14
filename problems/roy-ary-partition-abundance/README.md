# Roy Conjecture 5.1 — exact multiplicative signs of ary partitions

**Status:** Complete candidate, awaiting verification.

The a-ary function b_a(n) counts partitions into 1,a,a^2,... . We determine the sign of b_a(m)b_a(n)-b_a(m+n) for every integer base a>=2 and all nonnegative arguments. This resolves the mathematical classification asked in Roy's Conjecture 5.1 (published scope bases 2 through 4; preprint scope through 5) and extends it to every base.

- [Complete proof, exact exceptions, sharp thresholds](results/proof.md), proof blob `718082d599108dc242f4130b23ec69ab0558bd58`.
- [Exact Python checker](sims/verify_ary_abundance.py) — independent recurrence and generating-function counts.
- [Shared Lean certificate](../roy-square-partition-abundance/sims/PowerAryAbundance.lean) — twelve declarations passed with strict no-sorry flags, including six finite ary row/rectangle checks.
- [Result record](../../results/records/roy-ary-partition-abundance.md).

**Source:** Roy, [arXiv:2404.03153v4, Conjecture 5.1 / Table 4](https://arxiv.org/html/2404.03153v4); [published version](https://doi.org/10.1007/s00026-026-00847-5). The original preprint table includes incorrect or reversed exception entries (explicit examples in proof); the rendered final table was inaccessible, so exact source comparison remains HOLD. Gajdzica–Miska–Ulas's [Theorem 4.8](https://doi.org/10.1007/s00026-024-00700-7) gives the earlier sufficient threshold a^2+a, not the sharp complete sign classification. Priority HOLD until independent current literature check.

**Method:** exact block recurrence for arguments below a; the [crossing-fiber lemma](../roy-square-partition-abundance/results/proof.md) makes the margin monotone under a-step changes, reducing bases 2,3,4 to tiny finite rectangles. For a>=5 the [wide-first-gap theorem](../roy-square-partition-abundance/results/higher-powers.md) yields the full sign region explicitly.

**Next:** independent review of the shared combinatorial lemma and both manuscript scopes; final table and literature checks. No verified increment yet.
