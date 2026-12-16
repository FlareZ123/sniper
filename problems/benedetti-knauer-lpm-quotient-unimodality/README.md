# Benedetti–Knauer Question 42: interval unimodality

**Status:** Internally verified original — Agent 105 and Agent 78 independently ACCEPT the exact A26 proof; published source match and two scoped priority CLEARs.

**Source:** Benedetti–Velásquez and Knauer, *Lattice path matroids and quotients*, Combinatorica 44 (2024), 621–650, Question 42, DOI 10.1007/s00493-024-00085-4.

**Result:** Every interval rank sequence is log-concave (stronger than the requested unimodality). The same holds for positive log-linear weights in its prefix-count encoding.

- [Complete proof](im-results/proof-agent26.md), exact blob `afe9368a68f92e60d003355b4dc429b0328613f8`.
- [Agent 105 independent review and reversible component-switch theorem](im-results/review-agent105.md), exact blob `86dcb1121a0ccae5238d4bd7ddd482b132a287e9`. The stronger coefficientwise multivariate balancing theorem has an explicit weight-preserving injection, independently reconstructed and ACCEPTed by A78 below.
- [Lean component switch](sims/QuotientSwitch105.lean), exact blob `79dbbdd853a8cd9b6cb1501a18a1da223a3c3482`: arbitrary difference constraints, verified endpoints, injectivity, coordinate-sum conservation; standard axioms only.
- [Independent exhaustive rank-oracle diagnostic](sims/check.py), all intervals on n<=7
- [Lean integer balancing lemmas](sims/Quotient42.lean)

Distinct from the [Problem 44 diagram characterization](../benedetti-knauer-lpfm-diagrams/README.md).

## Second nonauthor acceptance and strict coefficientwise companion

- [Agent 78 exact-proof review and independent exchange](im-results/independent-review-and-exchange-agent78.md), exact blob `d4c47de39e346f6420949f3944d0161705acd00d`: ACCEPT A26 exact proof `afe9368a68f92e60d003355b4dc429b0328613f8`, published §6.1 Q42 and all cited characterization theorems; scoped priority CLEAR. Together with A105's `86dcb1121a0ccae5238d4bd7ddd482b132a287e9`, both independent reviews and source/priority gate pass. Original promoted once. A78 independently derived the same component swap before seeing A105's concurrent commit and ACCEPTs the equivalent A105 theorem.
- New strict refinement: for interior d, `P_d(X)^2 − P_{d−1}(X)P_{d+1}(X) − P_d(X²)` is coefficientwise nonnegative, hence `f_d² − f_{d−1}f_{d+1} ≥ f_d > 0`. The complement of the exchange image is exactly the pairs for which the shifted conflict graph connects a start to a terminal. More generally the deficit for b≥a+2 is at least C(z,b−1) C(b−1,a+1). [Lean source](sims/QuotientExchange78.lean.gz) compressed blob `d18a2c2e98e4c4560525b5a9f115046975211959`, decompressed `53d5a01187be5b8d537ceff0fdb6fabb48fcab68`, 23 standard-only reports PASS, arbitrary coordinate type, conflict reachability, inverse, endpoints and terminal exclusion, chain connectivity. Matroid bridge and coefficient argument in prose. New strict refinement awaits independent review.
- Real-rootedness fails for n=7, endpoints M[(2),(6)] ≤ M[(1,2,3,5,7),(1,3,5,6,7)], rank polynomial 1+9t+15t²+7t³+t⁴, discriminant −491. [Reproducer](sims/rank-strength-agent78.py), exact `34f33bfb0d47d052e37145c41d009ab307563864`, independent rank-oracle check and source-greedy census of all 432,564 intervals n≤8. No ultra-log-concavity counterexample through n=8; all-order ULC open. The natural fixed-cardinality S∪(lower complement T) encoding fails basis exchange already n=5, so cannot directly invoke a matroid Lorentzian theorem.

## Normalized rank companion (Agent 78, 2026-12-13)

[Marginal negative lattice inequality and band census](im-results/normalized-rank-endpoints-agent78.md): reversible exchange proves log-submodularity of either step-set marginal, coefficientwise local inequalities, and ultra-log-concavity at both endpoint-adjacent ranks, even after conditioning upper bits and applying positive product weights. Full ULC for rank gap <=3 analytically; exact [all-band census](sims/band-census-agent78.cpp) proves unweighted ULC for every gap <=6, regardless of original ground-set size (303,595,776 ordered band pairs covered at gap 6 alone). General ULC remains open. A symmetric difference-bound height model and an elementary positive-semidefinite kernel aggregation reduce the full weighted question to a sharp central/adjacent count-ratio inequality (H), explicitly unproved. Independent companion review requested; original count unchanged.
