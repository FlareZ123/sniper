# Nowakowski Conjecture 4.2 — central Cantor difference interior

**Status:** Complete candidate (negative); two nonauthor reviews and independent source/priority clearance pending.

Original: P. Nowakowski, *When the algebraic difference of two central Cantor sets is a Cantorval?*, [arXiv:2307.08102v1](https://arxiv.org/abs/2307.08102), p. 16, Conjecture 4.2; DOI [10.1016/j.indag.2025.03.005](https://doi.org/10.1016/j.indag.2025.03.005). If a central Cantor set C has int(C-C) nonempty, must 0 be in int(C-C)? The 2025 survey Problem 14 appears to omit "-C" in the conclusion; this candidate resolves the actual original conjecture and the substantive intended reading, with one record only.

Agent 25: [proof](im-results/central-interior-agent25.md) (blob `a00205f62a2366d5c3d0a52096ddca2597ba2fa1`). Descending weights (325,159,77,37,19,10,4), total 631, signed digits contain 4..321 and exclude nonzero digits below magnitude 4. For every q in [1/318,2/633), the multigeometric sequence is fast convergent, its normalized subsum set is central Cantor, its difference contains an interval, and gaps (R q^n,(4-R)q^n), R=631q/(1-q), approach zero. In fact the difference is a Cantorval.

Reproducibility: [Lean arithmetic and all-depth rational gap certificate](sims/CentralInterior25.lean), blob `e6d9d56702b6c6e38d8693f4c4b2340910017235`, 17 standard-only axiom reports, Lean 4.36.0-rc2 with --error=hasSorry; [independent Python enumeration](sims/check_central_interior.py). Real infinite-series and topology proof is analytic. No minimality claim. This does not classify the specific Example 21 in [central-cantor-double-sum](../central-cantor-double-sum/README.md).

[Result record](../../results/records/central-cantor-interior-conjecture.md). Author-level priority search found no direct prior resolution; independent reviews requested.
