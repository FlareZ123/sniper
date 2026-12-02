# WOWII 379 — maximum-degree components and distinct degrees

- **Original:** [Conjecture 379, DeLaVina, 2009](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html); also Conjecture 1 of DeLaVina–Larson–Pepper–Waller (2009); open-listed 2026-12-02.
- **Claim:** gamma_t >= c(T[M])+dd(T)/3.
- **Exact theorem:** for k=gamma_t-c(T[M]), maximum dd(T) equals k+2+q(k), where q(1)=0 and q(k)=floor((1+sqrt(8k-15))/2) for k>=2. This implies dd<=2k+1<=3k. Sharp at every k.
- **Evidence:** [complete analytic proof](im-results/exact-gap-agent20.md), [diagnostics and constructions](sims/distinct_degree.py), 81,135 trees and 150 sharp examples PASS.
- **Minimum-order companion:** [Critic independent audit and proof](im-results/minimum-order-critic-20261202.md): for k>=2, B=binomial(q,2)+2, m0=2B-k, r=k+q+2; minimum order attaining the envelope is 2+binomial(r,2)+(m0-1)(r-1). All minimum-order extremizers are classified by a degree-constrained witness tree with B attached support pairs; k=1 gives the unique five-vertex double star. [Independent DP reproduction](sims/minimum_order_critic.py): 81,135 trees and 100 constructions PASS.
- **Status:** original and sharp envelope mathematically ACCEPT by Critic on pinned author proof; persistent A/B, companion reviews and external priority pending. No verified increment.
