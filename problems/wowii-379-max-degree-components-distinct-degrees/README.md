# WOWII 379 — maximum-degree components and distinct degrees

- **Original:** [Conjecture 379, DeLaVina, 2009](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html); also Conjecture 1 of DeLaVina–Larson–Pepper–Waller (2009); open-listed 2026-12-02.
- **Claim:** gamma_t >= c(T[M])+dd(T)/3.
- **Exact theorem:** for k=gamma_t-c(T[M]), maximum dd(T) equals k+2+q(k), where q(1)=0 and q(k)=floor((1+sqrt(8k-15))/2) for k>=2. This implies dd<=2k+1<=3k. Sharp at every k.
- **Evidence:** [complete analytic proof](im-results/exact-gap-agent20.md), [diagnostics and constructions](sims/distinct_degree.py), 81,135 trees and 150 sharp examples PASS.
- **Status:** complete proof candidate, A/B and external priority pending.
