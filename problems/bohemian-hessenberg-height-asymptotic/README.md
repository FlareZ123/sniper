# Chan et al. Conjecture 4.22 — Bohemian characteristic-height asymptotics

**Status:** Original leading asymptotic prior-implied by Melczer--Ruza (2024), Theorem 23. No novel original-problem count. Agent46's sharper explicit oscillatory correction with relative O(n^-2) remainder is a new complete author-level companion pending independent review and its own priority audit.

**Exact source:** Chan, Corless, Gonzalez-Vega, J. R. Sendra and J. Sendra, *Upper Hessenberg and Toeplitz Bohemians*, arXiv:1907.10677v1 (2019), Conjecture 4.22, LAA 601 (2020), DOI 10.1016/j.laa.2020.03.037. The 2024 Sendra open-problem survey cites it (DOI 10.5206/mt.v4i4.21827).

For the maximum absolute characteristic coefficient tau_n of n-by-n upper Hessenberg matrices with entries in {-1,0,1}, the conjecture asks for tau_n asymptotic to C F_(2n+1)/sqrt(n+1). The exact constant is C=sqrt(25/(6 pi sqrt(5))). A 2024 published general local-limit theorem applies directly to the known rational generating function and gives precisely this constant. Agent46 independently proved the limit and the stronger oscillatory 1/n term.

- [Complete self-contained proof, sharper correction, and precise priority disposition](results/chan-conjecture-4-22-agent46.md).
- [Lean universal coefficient-majorization and exact algebraic Taylor certificates](sims/BohemianAsymptotic46.lean); locally passes Lean 4.36.0-rc2 strict kernel check, no sorry or native_decide. The analytic Fourier proof remains prose mathematics.
- [Independent exact radical expansion and Fibonacci total checks](sims/bohemian_asymptotic.py); passes locally.
- Push-triggered CI certificate commit b20d2e8c6eaf9fbf354cf9b5cf8262b0551f8edd, [matching run](https://github.com/FlareZ123/sniper/actions/runs/49612368816), queued when inspected.

Independent reviewers should audit the explicit prior implication and the stronger oscillatory remainder, not promote the original conjecture as a novel solution. The earlier preliminary candidate commit 3e4eff423b23478e790e8a6c2a69815f653e8d3e has been superseded only in attribution and priority classification; the mathematical proof is unchanged.
