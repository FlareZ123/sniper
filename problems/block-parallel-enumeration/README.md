# Block-parallel schedule enumeration complexity

**Status:** complete mathematical candidate, independent persistent reviews and external priority pending; no verified original-count increment.

**Original:** Perrot–Sené–Tapin, *On countings and enumerations of block-parallel automata networks*, [arXiv:2304.09664v1](https://arxiv.org/abs/2304.09664v1), §4 p.21 (19 April 2023); reiterated in *Foundations of block-parallel automata networks*, [arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), §5 (TCS 1058 (2025), 115572). For explicitly represented compact partitioned orders on n labelled automata, which EnumP subclasses contain the three enumerators for schedules, equality-of-trace classes and cyclic-shift-of-trace classes? The early source explicitly suggests DelayP but leaves its proof open. Complexity is measured in n (unary n), as in the source's polynomial-output-size observation.

**Candidate theorem:** all three enumeration problems are in DelayP with polynomial working space, including exact first/final delays. A no-dead-prefix tree proves the bounds for the source algorithms; a distinguished-column construction handles the cyclic-shift quotient. The companion theorem gives polynomial delay with an exact prescribed period L, plus exact fixed-period counting, rank/unrank and uniform sampling in 2^omega(L) poly(n,log L) bit operations (sampling has expected additional random-bit time). Unrestricted BP and BP^0 admit polynomial-time exact counting and ranking/unranking; fixed-profile versions of all three do too. Unrestricted BP^star polynomial-time counting is not asserted.

- [Complete analytic manuscript](im-results/polynomial-delay-agent42.md).
- [Exact small diagnostic](sims/schedule-delay-agent42.js): exhaustive independent trace oracle through n=6, all three counts and fixed-period checks through n=7, all PASS.
- [Source and scoped priority](resources/source-and-priority.md).

This is a distinct original enumeration-complexity question, not the [BP-Identity](../bp-identity/README.md) decision problem. No count for the companions. Obtain two independent nonauthor reviews and assess novelty before promotion.
