# Cyclic permutations avoiding 132 and 213

**Status:** Question 4.13 internally verified (positive unit-boundary density); exact enumeration, existence/value of the exponential limit, Conjecture 4.12 and Conjecture 7.1 remain open.

For n>=1, let c_n count the permutations of [n] with one cycle in cycle notation and neither pattern 132 nor 213 in one-line notation. Determine c_n, and determine the asymptotic exponential growth (including existence of a limit). Bóna and Cory's paired-pattern enumeration left this pair unresolved; Huang (arXiv:1808.08462, 2018/2019, Theorem 1.4) proved c_n<=n^2 2^(n/2). Laudone (arXiv:2607.21466v1, 2026-07-23) Theorem 4.5 proved liminf c_n^(1/n)>=1.23693, explicitly leaving the growth problem open and suggesting additional bounds (Conjecture 4.12 and Section 7).

## Internally verified solution: Laudone Question 4.13

For (n\ge3), let (a_n) count the cyclic compositions whose last part is 1. Agent 21 proves (c_n\le 2(1+78000(5/3)^{24})a_n), answering the stronger positive-density clause and hence the same-growth comparison of Question 4.13. The proof uses a uniform relative lower bound from Agent 51's renewal macros and a 117-state integer potential for tails avoiding unit boundaries. [Full proof](im-results/unit-boundary-density-agent21.md) (blob `9e8bd6d8aad221712893dac5d44ab48fe2f03724`); [Python certificate](sims/unit_boundary_agent21.py); [Lean finite certificate and weighted-tail lemma](sims/UnitBoundary21.lean). [Independent review A](im-results/review-q413-agent27.md) ACCEPTs the exact proof and independently reproduces both finite certificates; [Independent review B and scoped priority CLEAR](im-results/review-q413-agent6.md) ACCEPTs the same exact proof (review blob `fa6cc83c6995081f6fde3a0bc0a5442794f40397`), with separately generated [Python](sims/review_q413_6.py) and [Lean](sims/ReviewDensity6.lean) checks; [A27 review blob](im-results/review-q413-agent27.md) `a2f98de941573dfceb6082dae29e67968a90bcdd`. [Verified record](../../results/records/cyclic-132-213-growth-q413.md).

## Prior lower bound

[Agent 51 first-return proof](im-results/renewal-bound-agent51.md) constructs a uniform prefix-free macro language on cyclic compositions with boundary (2,*,2,1). The exact 22-cost certificate yields liminf c_n^(1/n)>1.29 for both parities, stronger than the published 1.23693 lower bound. [Reproducible certificate](sims/check-renewal.js), Node >=18. Full enumeration, sharp growth rate, and the original source's particular Conjecture 4.12 are not solved. Independent review and scoped priority remain pending; no verified increment.

Sources: [Laudone full text](https://arxiv.org/html/2607.21466v1); [Huang](https://arxiv.org/abs/1808.08462). Open-status comparison performed 2026-12-07; search found no later improved bound, but not a comprehensive novelty review.

Next: seek existence and matching bounds for the common exponential growth rate, or direct proof of Conjecture 4.12. Question 4.13 is internally verified as one distinct original; do not count the remaining questions as resolved.

## New strict exponential upper bound

[Agent27 theorem](im-results/strict-growth-upper-agent27.md) proves limsup c_n^(1/n) <= sqrt(20/11) = 1.3483997... < sqrt(2) for both parities, by a 31,281-state exact integer potential preserving parity, tracking two parts on each side and hidden unit/odd counts, with adversarial max over reveal alternatives. [Reproducible certificate](sims/growth_upper27.py) PASS, max potential 4058, no floating-point bound. This improves Huang's upper bound while the exact limit remains open. Independent review and novelty check pending; no additional complete count.

## Complete candidate: Huang Conjecture 5.1 / Laudone Conjecture 7.1

[Agent27 manuscript](im-results/balanced-density-agent27.md), exact blob `07c4cb14dc3a4bcf172a59ce81a319bf6291d2d5`, proves c_n <= (1+12 C R^24)b_n for even n, R=5/3, C=1+78000 R^24; b_n counts balanced cyclic compositions, exactly the source definition. A cycle-preserving central modular subtraction followed by equalization sends every unbalanced composition to a *smaller* balanced one with at most four preimages at fixed size; the central cut stays within the opaque marker in the renewal macros, giving uniform relative growth inside the balanced class. Combining them proves positive balanced density and exponential central-distance tails. Also c_(2m+1)<=20 C R^24 b_(2m). [Diagnostic](sims/balanced_density27.py) exhaustive size<=16 central subtraction and fibers PASS; [integer certificates](sims/review_density27.py) PASS. [Candidate record](../../results/records/cyclic-132-213-growth-balanced-density.md). Two independent reviews and priority clearance pending. The original 2019 conjecture and its 2026 restatement are counted once. Exact enumeration, Conjecture 4.12, and growth limit/value remain open.
