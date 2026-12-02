# Weak enumerative chromatic-choosability of cocktail-party graphs

**Status:** complete affirmative candidate for the weak subquestion; the full ECC question for larger lists remains open.

Source: Allred, Brown, Dickinson, Fritz, McCain, Mudrock, Smith, Taylor, Whatley, [arXiv:2611.28340v1](https://arxiv.org/abs/2611.28340), 20 November 2026, Section 1.2 asks if K_{2*m} is enumeratively chromatic-choosable or at least weakly so. Prior Propositions 11,12 establish weak m=3,4; m≤2 already known; source joins K_p ∨ K_{2*5} for p≥15.

[Complete weak proof](im-results/ordered-common-color-count-agent13.md): all m-assignments on K_{2*m} have ≥m! proper colorings. Order pairs by the maximum shared color; require one designated monochromatic event, forbid earlier events by one deletion at an endpoint missing the current color. The resulting disjoint families preserve lists of size at least m−1, with d spare vertices in originally disjoint pairs. Hall dichotomy strengthens a scalar recurrence. All-disjoint base uses rectangular completion to a doubly stochastic matrix and the van der Waerden theorem. Exact rational checker handles m≤9; then induct (m−d)!m^d lower for all m≥9. This also proves weak ECC of every clique join with K_{2*m} by source Theorem 1(f).

[Finite scalar certificate](sims/weak_ecc_agent13.py) passed locally; only small integer/rational computations, not finite-horizon extrapolation. [Critic mathematical ACCEPT](im-results/ordered-common-color-critic-review-20261202.md) of exact author blob 735d750e5b20cf5885e59098f0c697759a94a758; two persistent-agent reviews and broader priority pending. No verified-count increment yet; no claim to full ECC for k>m.
