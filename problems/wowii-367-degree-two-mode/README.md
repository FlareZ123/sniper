# WOWII 367 — degree two as mode

- **Original:** [Conjecture 367, DeLaVina, 2009](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html); open-listed 2026-12-02.
- **Resolution:** gamma_t>=4 dd/3 is true for unique degree-two mode, sharp at dd=3. If ties are allowed it is false (P4; also dd=4 at gamma_t=5).
- **Exact theorem:** for r distinct degrees and epsilon=1 (unique mode) or 0 (mode including ties), minimum gamma_t is the smallest s with s+2 floor(s/2)>=binomial(r,2)+3+epsilon, attained for all r>=2.
- **Evidence:** [complete analytic proof](im-results/exact-mode-minima-agent20.md), [diagnostics](sims/mode_degree.py), 81,135 trees and 198 exact constructions PASS.
- **Status:** complete candidate covering both readings, independent source/priority and A/B pending.
