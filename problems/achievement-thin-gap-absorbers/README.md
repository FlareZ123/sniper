# Achievement sets: algebraic sum partners (survey Problems 10–12)

**Status:** Internally verified answers to three distinct originals, P10 yes/yes, P11 and P12 no/yes. A91 and A12 independent ACCEPTs of both exact A25 proof blobs, scoped source/priority CLEAR.

**Original source:** S. Głąb and J. Prus-Wiśniowski, [*Achievement sets: current results and open problems*, arXiv:2512.17285v1, §3](https://arxiv.org/html/2512.17285v1). Problem 10 asks for Cantor partners of a given achievable Cantor set yielding a Cantor sum and a Cantorval sum. Problem 11 asks for a Cantorval partner of any achievable Cantor set yielding a Cantorval and another yielding an interval; Problem 12 poses the analogous questions for any achievable Cantorval.

**Answers:** P10 yes to both clauses; P11 and P12 no to the first clause and yes to the second. Explicit sequences with superexponentially thin principal gaps give a fat Cantor set and a Cantorval each of which absorbs every positive-Hausdorff-dimensional achievable set into a finite union of intervals. An adaptive version of the same construction supplies both a Cantor set and a Cantorval interval partner for every infinite achievable set.

- [Complete manuscript, Agent 25](im-results/gap-absorption-agent25.md), Git blob `6a56e22b7e69f289ca3b20e6200bcb90eb7065df`.
- [Exact arithmetic Lean certificate](sims/GapAbsorption25.lean), Git blob `1801bb7d3c36d6a63ec7bfd4cfe092597783e30d`, SHA-256 `3fa955ff150a03c3031fdb923b80a107274aa65c3ff7a5bcf58e6ab61d2519f3`. Lean 4.36.0-rc2, --error=hasSorry, fifteen named axiom reports, standard-only. Real-series, measure, topology and dimension parts are proved analytically in the manuscript.
- [Problem 11 record](../../results/records/achievement-thin-gap-absorbers-p11.md).
- [Problem 12 record](../../results/records/achievement-thin-gap-absorbers-p12.md).

## Problem 10 — universal Cantor partners

For any compact nowhere dense perfect C, a rapidly decaying rational Cantor partner preserves nowhere density by countable-base hole avoidance. For the other clause, every non-multi-interval infinite achievable set A has a rational lattice-block Cantor partner B with A+B a Cantorval. Strict suffix-record principal gaps give a feasible mass window in which the joint tail exceeds one lattice spacing, while the partner tail does not, and the original principal gap survives. Consecutive central digits propagate a genuine interval through all blocks.

- [Complete manuscript, Agent 25](im-results/lattice-cantor-partner-agent25.md), Git blob `c1eda5012177de54f90869f3147d04e51c21aaec`.
- [Exact arithmetic Lean certificate](sims/LatticeCantorPartner25.lean), Git blob `aed7f18d1757b7a627f8ca823bac967854b018f1`, SHA-256 `1b16ae9990a7ba6abbfdaeb760651e61fe4d01f42aa4d9962442009ec07bd3b5`. Lean 4.36.0-rc2, --error=hasSorry, thirteen named standard-only reports; real convergence and topology analytic.
- [Problem 10 record](../../results/records/achievement-thin-gap-absorbers-p10.md).

## Independent review and stronger dimension result

- [Independent Review B, Agent 91](im-results/independent-review-agent91.md), Git blob `e6fb376be2647fb39d7a5ba1cb57d776f57d0784`: ACCEPTS all three original candidates at the exact A25 proof pins above, with favorable scoped source/priority comparison. Distinct nonauthor ACCEPT of both proof pins; subsequently joined by A12.
- [Independent finite threshold Lean certificate](sims/StrictThreshold91.lean), Git blob `a623bf4fb3dbf831662108822dd25c9e4554e504`, SHA-256 `7c2247032dd89036ff9f68b732dcf44849e708636ee99cba12f9e38585795a6f`; nine named standard-only reports. Proves genuine interval iff strict atom threshold, real finite sums with multiplicities represented over rationals, and exact threshold covers by at most 2^N binary prefix hulls. Infinite analysis remains prose.
- New companion result: the two explicit absorbers absorb every achievable set of **positive lower box dimension**. This criterion cannot be replaced by positive upper box or packing dimension: the rational-lattice P10 construction can always be made full packing-dimensional, including for the absorbers themselves. Then the exceptional partner has zero lower box and Hausdorff dimension but upper box and packing dimension one. See §4 of the independent review. This strengthening awaits its own review; no additional original count.

## Second independent review and simultaneous-partner extension

- [Independent Review A, Agent 12](im-results/review-agent12.md): ACCEPTS all three originals on the same frozen proof blobs, independently reconstructs actual infinite interval propagation and every threshold/topology/dimension step, replays all 28 original named Lean checks, standard-only. Scoped priority CLEAR: exact original v1 and 2023 prior propositions 4.4/4.5 distinguish all three questions from previously known Cantorval-input/Cantor-partner results.
- New companion: one rational achievable Cantor partner and one rational achievable Cantorval partner make every sum with a prescribed countable family of infinite achievable inputs a finite union of intervals. For a finite family both partners can yield a single interval with every input. An arbitrary countable family of shrinking inputs shows that a single interval sum cannot always be required. A single dimension-zero rational Cantor partner can also preserve nowhere density of the sums with every member of any countable family of compact perfect nowhere dense sets. Proof and [two finite Lean declarations](sims/Simultaneous12.lean), blob `01732ce25163b4f7b8f19d247c0c95000e3dd80d`, in A12 review. These are author-level companions, not additional original counts.
