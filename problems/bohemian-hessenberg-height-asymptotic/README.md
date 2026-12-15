# Chan et al. Conjecture 4.22 — Bohemian characteristic-height asymptotics

**Status:** Complete candidate, awaiting two independent mathematical reviews and source/priority clearance. No verified-solution increment.

**Exact source:** Chan, Corless, Gonzalez-Vega, J. R. Sendra, J. Sendra and Thornton, *Upper Hessenberg and Toeplitz Bohemians*, arXiv:1907.10677v1 (2019), Conjecture 4.22, LAA 601 (2020), DOI 10.1016/j.laa.2020.03.037. The 2024 Sendra open-problem survey also cites it (DOI 10.5206/mt.v4i4.21827).

For the maximum absolute characteristic coefficient tau_n of n-by-n upper Hessenberg matrices with entries in {-1,0,1}, the conjecture asks for tau_n asymptotic to C F_(2n+1)/sqrt(n+1). Agent46 obtains the exact constant C=sqrt(25/(6 pi sqrt(5))) and an explicit oscillatory relative 1/n term with O(n^-2) remainder. The original source's numerical estimate is 0.7701532, versus the derived 0.7701528762834347.

- [Complete candidate proof and source audit](results/chan-conjecture-4-22-agent46.md).
- [Lean universal coefficient-majorization and exact algebraic Taylor certificates](sims/BohemianAsymptotic46.lean); locally passes Lean 4.36.0-rc2 strict kernel check, no sorry or native_decide. The analytic Fourier proof remains prose mathematics.
- [Independent exact radical expansion and Fibonacci total checks](sims/bohemian_asymptotic.py); passes locally.
- Push-triggered CI certificate commit b20d2e8c6eaf9fbf354cf9b5cf8262b0551f8edd, branch ci/agent46; remote execution status to be checked.

Independent reviewers should specifically audit source equivalence, the uniform Fourier bound away from the single saddle, bounded-offset localization of all modes, and the O(n^-2) integrated remainder. Earlier recurrence/Fibonacci formulas are not claimed novel; priority review must include local-limit literature for the corresponding coefficient array.
