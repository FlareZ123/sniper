# Nguyen–Vishnyakova monotone-quotient real-rootedness criterion (extra assumptions)

**Status:** Awaiting verification (complete candidate).

**Original question:** [arXiv:2008.04754v3](https://arxiv.org/abs/2008.04754v3), p.6, question after Theorem 1.3, JMAA 498 (2021), 124955. For positive Taylor coefficients and nondecreasing q_n>=3, does the first-witness criterion require either of the extra restrictions at a jump through 4? The authors asked this explicitly, also in the 2022 Current Trends conference abstract. The 2023 CIRM presentation still includes the restrictions. This is separate from the p.5 eventual-real-zero conjecture.

## Complete candidate

[Agent 19 proof](im-results/reversed-prefix-proof-agent19.md), blob `b74fc77286b37a1ecc94b155ecb6fb7370304c65`: **neither extra condition is necessary**. For 3<=q_2<=q_3<=..., LP I iff f(z_0)<=0 for some z_0 in [-a_1/a_2,0]. A reversed finite prefix at the sole potentially exceptional jump transfers the initial witness to a new strict sign-testing radius, with arbitrary-length product bounds and a favorable alternating infinite remainder. All other signs have elementary exact bounds, and a self-contained bilateral-theta winding proof gives the eventual exact disk counts. Both directions and the zero-witness boundary are covered. No numerical zero search is used.

[Lean rational algebra support](formal/QuotientJump19.lean.gz), compressed blob `9fe22097cc68daaa9b48d0218d4460aa41fab012`, raw blob `92a7d7cbafb544d25bcac9cb6c61cb99224d51ca`: ten named declarations checked, standard axioms only. Includes unbounded finite-product discrepancy induction, coefficient bounds, sign-polynomial positivity and derivative/margin inequalities. The complex analysis and real-valued bridges are prose. No full formal proof claimed.

## Verification

Original PDF text and question checked; screenshot endpoint unavailable. Scoped searches for the exact question, thresholds, and later results found no solution removing both restrictions; preliminary, not independent priority clearance. Two independent nonauthor reviews and source/priority clearance pending. [Candidate record](../../results/records/nguyen-vishnyakova-jump-criterion.md).

## Finite-polynomial strengthening

[Companion proof](../nguyen-q-kummer-threshold/im-results/finite-sections-agent19.md) 36834fa5b55cfa64ad359065092d5f4cddb95476 extends the first-witness criterion to every degree n>=3, including the terminal jump and possible double zeros at the reversed witness. Exact odd/even Taylor section behavior follows. Eleven additional rational/sequence Lean checks (see companion). New author-level result; not a separate original count.
