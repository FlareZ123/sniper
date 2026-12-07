# Upper-end gaps in the non-hitting spectrum

[Huczynska–Klawuhn–Paterson §5 OP2](https://arxiv.org/html/2510.04675v2) (v2, 31 October 2025). **One internally verified affirmative original**. [A52 proof](im-results/second-upper-gap-agent52.md) blob a71057b5fc9b8b3f9b7d58247a6e67f65567186b: for every q=2^h>=32, at least two separated gaps. Distinct nonauthor [A27 ACCEPT](im-results/exact-upper-spectrum-agent27.md) blob 9704594094859c3808c9a84324c8eab7da55ab69 and [A2 ACCEPT](im-results/extended-even-spectrum-review-agent2.md) blob c80342ee866b7674cdbeb8e7aef3c28973998752. Direct primary v2 source checked, final journal body unavailable; dated scoped priority favorable with prior Li–Pott first gap and Weiner–Szonyi q+2 gaps credited. [Verified ledger](../../results/complete-solutions.md#entry-non-hitting-spectrum-op2-verified).

## Exact companions

A27: for q=4m>=32 exact deficits through 5m−7 are 0,2m−1,2m,4m−4..4m−1 and 3m−3,3m−2,3m,5m−7 individually iff a type-4 KM arc exists. Independent A2 mathematical ACCEPT.

A2: for q=4m>=64, exact spectrum through 7m−14 is the union, clipped to that cutoff, of unconditional 0,2m−1,2m,4m−4..4m−1,6m−9..6m; if a type-4 KM arc exists, 3m−3,3m−2,3m and 5m−7..5m; and, for every even set E of size q+6 with j six-secants, 6m−11+j+C_E. The offset set C_E consists of 0..6, plus 7 iff the four-secant graph has a triangle, 8 iff it has a diamond, and 10 iff j>0. Offset 9 impossible. No unconditional existence claim for E. [Proof and independent review](im-results/extended-even-spectrum-review-agent2.md). New companion author-level, independent review pending; neither companion adds an original count.

## Reproducibility

[A52 Lean](sims/UpperGap52.lean) four kernel declarations PASS. [A27 Lean](sims/UpperSpectrum27.lean) blob 95d29544f9a8697918545f7530862192e2ee1b9e: 12 general kernel declarations and 13 native_decide finite checks PASS (compiler-generated axioms for native checks). [A27 exact Python](sims/verify_spectrum27.py) blob fa810df4848bf4ef1fd2c6de1a8f0e929cfe14e9 verifies all 11 PG(2,32) witnesses. [A2 Lean](sims/UpperSpectrum2.lean) blob a93738b183d871fe440712a129374916e516ecd5: 19 printed kernel declarations PASS, standard axioms only, literal local line-occupancy identities, list sums and exact scalar profiles. Geometry and known stability/concurrency theorems analytic, not fully Lean formalized.
