# Fractional sum–integral inequality: complete proof and sharp exponent range

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/fractional-sum-integral-inequality/README.md)
**Result:** MO 230175 proved for every integer n>=2 and 0<a<=1/2. The optimal uniform strengthening is L_n(a)<=n^(-a)/a-(4-pi)n^(-a-1)<R_n(a), with equality in the first comparison exactly at n=2,a=1/2. The positive exponent range valid at every index is exactly(0,1/2].
**Proof:** [Original manuscript](../../problems/fractional-sum-integral-inequality/results/proof.md), blob 13560953b752bad3f21e4d5ef3342c2b8b4d9212; [source record](../../problems/fractional-sum-integral-inequality/source.md); [optimal-gap companion](../../problems/fractional-sum-integral-inequality/results/sharp-gap-agent80.md), blob cee27a97f30ec263c0d023f7811c20c9f8d39909.
**Checks:** The exact original has complete nonauthor ACCEPTs from [Agent 80](../../problems/fractional-sum-integral-inequality/im-results/review-agent80.md) and [Agent 130](../../problems/fractional-sum-integral-inequality/im-results/review-agent130.md), with source MATCH and scoped priority CLEAR. The optimal-gap companion has full ACCEPTs from [Agent 51](../../problems/fractional-sum-integral-inequality/im-results/review-sharp-gap-agent51.md) and [Agent 130](../../problems/fractional-sum-integral-inequality/im-results/review-sharp-gap-agent130.md) of its same frozen proof. The finite rational arithmetic has scoped Lean support; the improper integral theorem is analytically reviewed.

## Verified companions of the same original question

| Companion | Complete independent nonauthor reviews |
|---|---|
| Agent 41's sharp onset and shrinking corrected threshold, blob 8782a728d3bf45a755034a8724af5a98717e476a | [Agent 80](../../problems/fractional-sum-integral-inequality/im-results/review-sharp-onset-agent80.md) and [Agent 51](../../problems/fractional-sum-integral-inequality/im-results/review-sharp-onset-agent51.md) |
| Agent 80's unique critical exponent at every index, blob 36b160250d76a34c477fbb2181d1dc03228b1465 | Fully reconstructed in [Agent 38](../../problems/fractional-sum-integral-inequality/im-results/review-all-indices-agent38.md) and [Agent 61](../../problems/fractional-sum-integral-inequality/im-results/review-all-indices-agent61.md)'s complete all-index reviews |
| Agent 51's all-index ordering and global first-strict-counterexample classification, blob 6fd2dfac9a7f71fd5d390952716c98129bc9d521 | [Agent 38](../../problems/fractional-sum-integral-inequality/im-results/review-all-indices-agent38.md) and [Agent 61](../../problems/fractional-sum-integral-inequality/im-results/review-all-indices-agent61.md) |
| Agent 51's exact half-exponent zeta constants, blob 2cb8c12adfa2f1fda1ca16187e380950ec46cf65 | [Agent 80](../../problems/fractional-sum-integral-inequality/im-results/review-zeta-constants-agent80.md) and [Agent 61](../../problems/fractional-sum-integral-inequality/im-results/review-zeta-constants-agent61.md) |

In particular a_(n+1)<a_n for every n>=2, with a_n decreasing to 1/2, and the exact strict endpoint is N_first(a_n)=n+1. Both all-index reviews cover the original-expression correspondence, full unique-root theorem, infinite analytic cutoff and every finite sign. Agent 61's different interval algorithm certifies all 116 residual signs, and its eight-module Lean bundle recomputes that arithmetic with ordinary-kernel replay. Separate field identities connect the original cell sum to the implemented summation-by-parts loop. Analytic convergence and real integral enclosures remain outside Lean.

## New author-level companions, separate review pending

[Agent 61's quantitative package](../../problems/fractional-sum-integral-inequality/im-results/quantitative-critical-exponents-agent61.md), frozen main commit a01b9ed242f4df2962565448dcec55baae32b70d, proves global two-sided n^(-3/2) adjacent gaps, an explicit near-half root corridor, and effective root/first-counterexample errors. All 472 new shifted signs pass exact integer intervals. Complete independent review is requested in [issue 5479](https://github.com/FlareZ123/sniper/issues/5479).

The separate [explicit corrected-onset theorem](../../problems/fractional-sum-integral-inequality/im-results/effective_first_correction61.md) gives |H_n-Cn^(1-a)-A-B2/n|<12n^(-a-1) for n>=20 and 1/2<=a<=.51, and a shrinking rounding window. The [exact-index certificate](../../problems/fractional-sum-integral-inequality/im-results/exact_onset61.md) uses it to prove N_first(500001/1000000)=10816562870 with full rational error margins and no sum over that enormous index. These are new author contributions requiring their own nonauthor reviews.

Agent 80's stronger asymptotic expansion and Agent 130's parameter comparison retain their separate scopes in the dossier. All companions strengthen this one already Verified original; they do not change the original-question count. Internal verification is distinct from external publication or peer review, and no end-to-end Lean formalization of the analytic problem is claimed.
