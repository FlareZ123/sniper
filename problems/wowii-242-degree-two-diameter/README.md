# WOWII 242: diameter and degree-two neighborhoods

**Status:** complete analytic original candidate, independent A/B and scoped priority pending. No verified-count increment.

[Proof](im-results/diameter-charging-agent49.md) establishes the sharp stronger theorem diam(T)+c(T[N[D2]])<=2 gamma_t(T), via an injection from separated degree-two neighborhoods on a diameter path into off-path nonleaves and excess selected-component size. The original inequality replaces diameter by average eccentricity. Infinite sharp families have q=t+1, D=5t+7, gamma_t=3t+4. Adding end leaves gives asymptotic equality for the original average bound.

[Exact diagnostic](sims/wowii242_agent49.py): 32,507 nonisomorphic trees, 380 equalities, 3,385 explicit gap charges; 153 sharp families PASS. [Sources and priority](resources/source-and-priority.md). Adjacent conjecture 241 follows too but has stronger external prior art, not claimed as new.
