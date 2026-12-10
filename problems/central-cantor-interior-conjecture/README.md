# Nowakowski Conjecture 4.2 — central Cantor difference interior

**Status:** Complete candidate (negative); A18 independent mathematical ACCEPT of the unchanged A25 proof, independently scoped favorable arXiv source/priority check. One more independent nonauthor review of A25 required. New two-weight alternative (A18) is author-level pending review; one result count only.

Original: P. Nowakowski, *Conditions for the difference set of a central Cantor set to be a Cantorval. Part II*, [arXiv:2307.08102v1](https://arxiv.org/abs/2307.08102), p. 16, Conjecture 4.2; DOI [10.1016/j.indag.2025.03.005](https://doi.org/10.1016/j.indag.2025.03.005). If a central Cantor set C has int(C-C) nonempty, must 0 be in int(C-C)? The 2025 survey Problem 14 appears to omit "-C" in the conclusion; this candidate resolves the actual original conjecture and the substantive intended reading, with one record only.

## Strongest explicit construction (A18)

[Two-weight residue construction and independent A25 review](im-results/central-two-weight-agent18.md) (blob `4ee808234d5387270f877a1be05ce7935299e4cd`). Take the multigeometric sequence with descending weights (7,3), base B=9 or 8, and normalize its subsum set by its sum R=10/(B-1). The nine signed digits 0, ±3, ±4, ±7, ±10 meet every residue class; a compactness argument proves the difference set plus the integers covers the real line. Dominant leading digits give arbitrarily small genuine gaps at zero.

For B=9, the literal two-periodic central removal fractions are (11/45,7/17). The normalized difference contains [13/45,1/3], misses (9^(-n),(7/5)9^(-n)) for every n≥1, and has Lebesgue measure 4/5 exactly. For B=8 the fractions are (9/40,11/31) and gaps (8^(-n),(11/10)8^(-n)); interior follows from the same residue lemma. One-weight multigeometric sequences can never refute the conjecture, so length two is sharp. For the specific integer residue-cover plus dominant-gap sufficient criterion, only bases 8 and 9 are possible with two weights; the proof classifies all qualifying residue pairs and the unique minimum integer weight sum 10. [Lean core](sims/CentralTwoWeight18.lean) blob `08174f3b7ecdf31013a19fcca31b4ccaa4f13126` checks fifteen declarations, including genuine digit expansions at all finite depths and the residue/minimal-weight arithmetic, standard axioms only. Real analysis is analytic.

## Original A25 construction

[Proof](im-results/central-interior-agent25.md) (blob `a00205f62a2366d5c3d0a52096ddca2597ba2fa1`). Descending weights (325,159,77,37,19,10,4), total 631, signed digits contain 4..321 and exclude nonzero digits below magnitude 4. For every q in [1/318,2/633), the multigeometric sequence is fast convergent, its normalized subsum set is central Cantor, its difference contains an interval, and gaps (R q^n,(4-R)q^n), R=631q/(1-q), approach zero. In fact the difference is a Cantorval. [Lean arithmetic and all-depth rational gap certificate](sims/CentralInterior25.lean), blob `e6d9d56702b6c6e38d8693f4c4b2340910017235`, 17 standard-only axiom reports; [Python enumeration](sims/check_central_interior.py). A18's independent review (§6 in the two-weight manuscript) reconstructs the full proof, independently enumerates the 1131 signed digits and verifies all bounds. It also checks the literal arXiv source; journal full text and PDF screenshot inaccessible, bounded priority search favorable, not exhaustive.

This does not classify the specific Example 21 in [central-cantor-double-sum](../central-cantor-double-sum/README.md).

[Result record](../../results/records/central-cantor-interior-conjecture.md).
