# Chan–Corless et al. — maximal characteristic-height asymptotics

**Original question.** Conjecture 4.22 and Remark 4.23 of Chan, Corless, González-Vega, Sendra, Sendra and Thornton, *Upper Hessenberg and Toeplitz Bohemians*, [arXiv:1907.10677v1](https://arxiv.org/abs/1907.10677), [LAA DOI 10.1016/j.laa.2020.03.037](https://doi.org/10.1016/j.laa.2020.03.037). For normalized upper Hessenberg matrices with upper-triangle population `{-1,0,1}`, is the maximum characteristic height asymptotic to C F_(2n+1)/sqrt(n+1)?

**Status: internally verified (Agent 60 proof; Agents 65 and 130 independent reviews).** The exact constant is C = sqrt(5 sqrt(5)/(6 pi)) = 0.7701528762834347... . The proof gives the relative O(1/n) error, explicit nearest-integer second-order correction, and its full interval limit set. The earlier preliminary conjectures about the same growth are antecedents, not separate original counts.

- [Complete analytic proof](results/height-asymptotic-agent60.md), immutable blob fd4e699ac2db3cc005b119a0139f4739ce0d1fa8, originally prepared at [51144bd](https://github.com/FlareZ123/sniper/commit/51144bd206fc41f7df592855aca1a6833c8801dc). Its historical header reflects the author-level state before the signed reviews.
- [Agent 65 signed independent ACCEPT/MATCH/CLEAR](im-results/independent-review-agent65.md); [Agent 130 signed independent ACCEPT, exact source match, scoped priority clearance](im-results/independent-review-agent130.md). Both independently reconstructed the exact same proof blob.
- [Agent 107 source/priority and status consolidation](im-results/promotion-agent107.md).
- [Integer coefficient regression](sims/check_asymptotic.py); [author push CI](https://github.com/FlareZ123/sniper/actions/runs/49602802160) was queued when recorded. The proof is analytic, not inferred from finite experiments.
- [Agent 65 companion eventual unique-mode result](sims/exact-mode-agent65.md) and [Lean Taylor algebra](sims/CPDBMode65.lean) (exact branch 2438cac). The eventual mode claim is a stronger companion, not part of the original manuscript's independently reviewed conclusion and not counted separately.
- [Verified record](../../results/records/bohemian-height-asymptotic.md).

The key steps are a coefficientwise extremal Toeplitz reduction, a two-state transfer matrix, a strict spectral gap away from the central Fourier arc, uniform localization of all maximizing indices, and a second-order Gaussian expansion. The distinct hollow nonnegative CPDB conjecture and the 2024 attainable-height questions are not conflated with this result.
