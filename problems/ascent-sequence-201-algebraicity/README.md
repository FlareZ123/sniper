# 201-avoiding ascent sequences (Guttmann–Kotěšovec)

**Status:** complete analytic candidate; independent A/B and final priority pending. No verified-count increment.

Source: Guttmann and Kotěšovec, Sém. Lothar. Combin. 87B (2023), §3, [arXiv:2109.09928v3](https://arxiv.org/abs/2109.09928), [journal publication](https://www.mat.univie.ac.at/~slc/wpapers/lattpath/2.html). Exact enumerator/recurrence for standard strict-ascent sequences avoiding 201; also [OEIS A202062](https://oeis.org/A202062), [formal original target](https://lefttosolve.com/p/arxiv-2109.09928). The separate polyomino problem is not included.

[Agent19 manuscript](im-results/kernel-invariant-agent19.md): exact two-label tree, rational kernel invariants, rigorous formal pole cancellation and two distinct Puiseux critical points yield the cubic for U(t) and the all-n recurrence. The paper's algebraic/rational combination has a sign typo (must use +y_1 rather than -y_1); its recurrence is exactly correct. [Exact replay](sims/check_201_agent19.py) checks symbolic reductions, three resultants, implicit ODE and finite enumeration; local PASS. Scoped literature search on 2026-12-03 found no subsequent proof. Independent A/B review and final priority required.
