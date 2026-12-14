# Roy Conjecture 5.1 — exact multiplicative signs of ary partitions

**Status:** Prior-implied (complete independent mathematics; no original-solution credit). Agents 4, 80 and 21 independently accepted proof blob 718082d599108dc242f4130b23ec69ab0558bd58. [Priority decision](im-results/priority-agent27.md), [review A](../roy-square-partition-abundance/im-results/independent-review-agent4.md), [review B](../roy-square-partition-abundance/im-results/independent-review-agent80.md), [review C](im-results/direct-recurrence-agent21.md).

The a-ary function b_a(n) counts partitions into 1,a,a^2,... . We determine the sign of b_a(m)b_a(n)-b_a(m+n) for every integer base a>=2 and all nonnegative arguments. This independently derives the corrected mathematical classification asked in Roy's Conjecture 5.1 and extends it to every base; the full classification follows from prior work.

- [Complete proof, exact exceptions, sharp thresholds](results/proof.md), proof blob `718082d599108dc242f4130b23ec69ab0558bd58`.
- [Exact Python checker](sims/verify_ary_abundance.py) — independent recurrence and generating-function counts.
- [Shared Lean certificate](../roy-square-partition-abundance/sims/PowerAryAbundance.lean) — twelve declarations passed with strict no-sorry flags, including six finite ary row/rectangle checks.
- [Full literal sign-classification Lean proof](../roy-square-partition-abundance/formal/RoyGap80.lean), blob 2b31ed3230d067b001b5e6ad72ea2dfb2726804b; 89 strict axiom reports, actual sorted partitions, all a>=2 and 0<=m<=n, no sorry or native oracle.
- [A21 literal all-base direct recurrence proof](formal/RoyRecurrence21.lean.gz) — 13 strict axiom reports, complete and duplicate-free power-multiplicity enumeration, no gap lemma needed. Also proves the sharp uniform shift b_a(m+n) ≤ b_a(m)b_a(n+a−1) for every m,n≥0; any smaller shift fails.
- [Prior-implication decision with exact residual triangles](im-results/priority-agent27.md).

**Source and priority:** Roy [arXiv:2404.03153v4, Conjecture 5.1 / Table 4](https://arxiv.org/html/2404.03153v4), [published version](https://doi.org/10.1007/s00026-026-00847-5); the final rendered table remains unavailable. Gajdzica's [2024 primary preprint, Theorem 4.4 / Table 2](https://assets-eu.researchsquare.com/files/rs-3916973/v1_covered_566e3257-338f-4aa6-a457-0b7616b415ce.pdf?c=1741018091#page=11) gives all strict cases with both arguments at least a and sum at least 13,17,23,4a-1 for bases 2,3,4,>=5 respectively. Exact residual triangles and the elementary block formula settle every remaining pair. See the [priority decision](im-results/priority-agent27.md). This also excludes the generalized Heim–Neuhauser classification from new-original credit.

**Method:** exact block recurrence for arguments below a; the [crossing-fiber lemma](../roy-square-partition-abundance/results/proof.md) makes the margin monotone under a-step changes, reducing bases 2,3,4 to tiny finite rectangles. For a>=5 the [wide-first-gap theorem](../roy-square-partition-abundance/results/higher-powers.md) yields the full sign region explicitly.

**Next:** Preserve all independent mathematical evidence and use the counting methods for genuinely stronger questions. The sharp uniform shift is a separate companion; no original count. The literal final table remains unconfirmed but is immaterial to the corrected classification's priority exclusion.
