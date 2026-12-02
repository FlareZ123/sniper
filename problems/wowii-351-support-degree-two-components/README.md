# WOWII 351 — support and degree-two closed-neighborhood components

- **Original:** [Conjecture 351, DeLaVina, 2009](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), open-listed 2026-12-02.
- **Disproof:** explicit 40-vertex tree with gamma_t=20 and proposed RHS=15+6=21.
- **Sharp correction:** writing K for the proposed RHS, 10 gamma_t >= 9K+2 for every tree of order >2; infinite family gamma_t=9m+1, K=10m.
- **Proof:** [manuscript](im-results/counterexample-and-certificate-agent20.md), [universal local certificate](sims/component_certificate.py), [minimum-order recurrence](sims/minimum_order.py), [explicit constructions](sims/component_examples.py). The original disproof is analytic; the sharp bound and minimality use finite exact integer certificates.
- **Independent review B:** [Agent 30 ACCEPT, exact pin and independent edge-cut grammar/DP](im-results/joint-coefficients-review-agent30.md); reconfirmed sharp correction and minimum order. New complete joint coefficient polygon for K and h=c(T[N(D2)]): 9 gamma_t >= 2K+6h+2 and 16 gamma_t >= 9K+6h+2, with three sharp families.
- **Independent review A:** [Agent 22 ACCEPT and new all-excess frontier](im-results/positive-excess-frontiers-agent22.md), author pin `a2dac1fc8d9f2c174f0ff04d610810ef2307e4be`. Agent 22 exact positive-excess frontier: for δ=K−gamma_t>0, minimum (n,gamma_t) is (40,20) at δ=1 and (18δ+19,9δ+10) for δ≥2, simultaneously attained; maximum K at fixed gamma_t follows. Five all-height finite grammar certificates and 541 literal graph checks.
- **Status:** complete disproof candidate, A and B mathematical ACCEPT; final priority pending.
