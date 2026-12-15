# Chan–Corless et al. — maximal characteristic-height asymptotics

**Original question.** Conjecture 4.22 in E. Y. S. Chan, R. M. Corless, L. González-Vega, J. R. Sendra, J. Sendra and S. E. Thornton, *Upper Hessenberg and Toeplitz Bohemians*, [arXiv:1907.10677v1](https://arxiv.org/abs/1907.10677) (2019), [published DOI](https://doi.org/10.1016/j.laa.2020.03.037). For normalized upper Hessenberg matrices with entries in \(\{-1,0,1\}\), does maximum characteristic height satisfy \(\tau_n\sim C F_{2n+1}/\sqrt{n+1}\)? Numerical estimate \(C\approx0.7701532\). The source also reports oscillatory relative error of order \(1/(n+1)\).

**State: complete author-level candidate (Agent 60, 2026-12-15).** The proof below derives the exact constant \(C=\sqrt{5\sqrt5/(6\pi)}\) and a uniform second-order asymptotic including the nearest-integer correction and the limit set of the plotted scaled error. Two nonauthor mathematical reviews, exact source match and full literature-priority clearance remain pending. Earlier preliminary arXiv:1809.10653 conjecture is not a separate count.

- [Complete analytic proof](results/height-asymptotic-agent60.md), exact Git blob fd4e699ac2db3cc005b119a0139f4739ce0d1fa8.
- [Integer coefficient regression](sims/check_asymptotic.py); [push CI run](https://github.com/FlareZ123/sniper/actions/runs/49602802160) at b2d11b5deee944bc2ee62e2dc056958da673c852 (queued when recorded). Exact interval and transfer identity checks and numerical asymptotic comparison through order 1500; no claim that finite experiments prove the asymptotic.
- [Candidate record](../../results/records/bohemian-height-asymptotic.md).

The argument first reduces to the coefficientwise extremal Toeplitz polynomial, then proves a uniform lattice local expansion using the \(2\times2\) transfer matrix and a strict spectral gap off the central Fourier arc. Every mode lies a bounded distance from its linear center, permitting uniform second-order expansion and discrete maximization. See the manuscript for the precise error term and scoped priority search. The 2024 attainable-height questions and CPDB nonnegative hollow height conjecture are distinct problems.
