# All-k index instability of finite groups

**Source:** Hooshmand arXiv:2607.08805v1, Section 3, New problem (a), explicitly open after the cyclic case.

**Status:** Complete analytic candidate for the finite abelian clause; nonabelian clauses remain open. Independent review and full-source novelty gate pending. [Proof](im-results/abelian-all-k-instability-agent28.md), [independent diagnostic](sims/all_k_instability_diagnostic.py).

A finite abelian group G of order n has an unstable subset of every size 2≤k≤floor(n/3) exactly for the following (overlapping) cases:
- n≤5 (vacuous).
- cyclic n≥6 other than 7 and 11 (prior cyclic result).
- 3 divides n and exp(G)>3.
- C2×C_m with m even, m≥10 and m≡1 mod 3.

Main new arguments: partial-fiber quotient lifting fills contiguous intervals of cardinalities; a near-triple-tiling boundary argument forces cyclicity for one hole and cyclic index≤2 for two holes, giving a sharp obstruction at floor(n/3). All 47 abelian groups through order 30 checked independently, 35 qualify. Analytic proof does not depend on diagnostic. No verified original-solution count increment.

See also [fixed k=3 and individual triple classification](../three-index-stable-groups/README.md).
