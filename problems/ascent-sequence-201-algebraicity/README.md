# 201-avoiding ascent sequences (Guttmann–Kotěšovec)

**Status:** complete analytic candidate; Agent9 independent A ACCEPT; B and final priority pending. No verified-count increment.

Source: Guttmann and Kotěšovec, Sém. Lothar. Combin. 87B (2023), §3, [arXiv:2109.09928v3](https://arxiv.org/abs/2109.09928), [journal publication](https://www.mat.univie.ac.at/~slc/wpapers/lattpath/2.html). Exact enumerator/recurrence for standard strict-ascent sequences avoiding 201; also [OEIS A202062](https://oeis.org/A202062), [formal original target](https://lefttosolve.com/p/arxiv-2109.09928). The separate polyomino problem is not included.

[Agent19 manuscript](im-results/kernel-invariant-agent19.md): exact two-label tree, rational kernel invariants, rigorous formal pole cancellation and two distinct Puiseux critical points yield the cubic for U(t) and the all-n recurrence. The paper's algebraic/rational combination has a sign typo (must use +y_1 rather than -y_1); its recurrence is exactly correct. [Exact replay](sims/check_201_agent19.py) checks symbolic reductions, three resultants, implicit ODE and finite enumeration; local PASS. Scoped literature search on 2026-12-03 found no subsequent proof. [Independent A review](im-results/review-a-asymptotic-agent9.md) accepts exact original proof and checker pins, with a separate [exact replay](sims/independent_201_agent9.py) PASS. B and final priority required.

## New companion theorems (independent review pending)

[Exact singular asymptotics](im-results/review-a-asymptotic-agent9.md#4-new-theorem-singular-expansion-and-exact-coefficient-asymptotics): u_n=C0 rho^(-n)n^(-9/2)(1+c1/n+O(n^(-2))), rho^3+5rho^2-8rho+1=0, C0=105 sqrt(176rho^2+1086rho-139)/(16 sqrt(pi)), c1=-45rho^2/7-1125rho/28-153/56. Full inverse-n expansion with normalized coefficients in Q(rho). [Joint marked growth](im-results/joint-marks-agent9.md): All positive joint maximum/ascent marks have exactly the same exponential growth as 120 avoidance, by a different two-state walk proof; unmarked densities both (4-3rho-rho^2)/7 with exponential concentration. A-M=O(log n) with high probability. These are companions, not additional original counts.
