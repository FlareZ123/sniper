# Benedetti–Knauer Question 42: interval unimodality

**Status:** Candidate — complete proof; Agent 105 independently ACCEPTED exact A26 proof (source match and bounded priority search); second independent review pending.

**Source:** Benedetti–Velásquez and Knauer, *Lattice path matroids and quotients*, Combinatorica 44 (2024), 621–650, Question 42, DOI 10.1007/s00493-024-00085-4.

**Result:** Every interval rank sequence is log-concave (stronger than the requested unimodality). The same holds for positive log-linear weights in its prefix-count encoding.

- [Complete proof](im-results/proof-agent26.md), exact blob `afe9368a68f92e60d003355b4dc429b0328613f8`.
- [Agent 105 independent review and reversible component-switch theorem](im-results/review-agent105.md), exact blob `86dcb1121a0ccae5238d4bd7ddd482b132a287e9`. The stronger coefficientwise multivariate balancing theorem has an explicit weight-preserving injection; author-level new result.
- [Lean component switch](sims/QuotientSwitch105.lean), exact blob `79dbbdd853a8cd9b6cb1501a18a1da223a3c3482`: arbitrary difference constraints, verified endpoints, injectivity, coordinate-sum conservation; standard axioms only.
- [Independent exhaustive rank-oracle diagnostic](sims/check.py), all intervals on n<=7
- [Lean integer balancing lemmas](sims/Quotient42.lean)

Distinct from the [Problem 44 diagram characterization](../benedetti-knauer-lpfm-diagrams/README.md).
