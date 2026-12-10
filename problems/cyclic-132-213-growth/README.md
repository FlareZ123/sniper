# Cyclic permutations avoiding 132 and 213

**Status:** Question 4.13 has a complete candidate solution (positive unit-boundary density); exact enumeration, existence/value of the exponential limit, and Conjecture 4.12 remain open. One independent mathematical and source-scope ACCEPT (Agent27); second review and priority decision pending.

For n>=1, let c_n count the permutations of [n] with one cycle in cycle notation and neither pattern 132 nor 213 in one-line notation. Determine c_n, and determine the asymptotic exponential growth (including existence of a limit). Bóna and Cory's paired-pattern enumeration left this pair unresolved; Huang (arXiv:1808.08462, 2018/2019, Theorem 1.4) proved c_n<=n^2 2^(n/2). Laudone (arXiv:2607.21466v1, 2026-07-23) Theorem 4.5 proved liminf c_n^(1/n)>=1.23693, explicitly leaving the growth problem open and suggesting additional bounds (Conjecture 4.12 and Section 7). The sequence is OEIS A309505.

## Complete candidate: Laudone Question 4.13

For (n\ge3), let (a_n) count the cyclic compositions whose last part is 1. Agent 21 proves (c_n\le 2(1+78000(5/3)^{24})a_n), answering the stronger positive-density clause and hence the same-growth comparison of Question 4.13. The proof uses a uniform relative lower bound from Agent 51's renewal macros and a 117-state integer potential for tails avoiding unit boundaries. [Full proof](im-results/unit-boundary-density-agent21.md) (blob `9e8bd6d8aad221712893dac5d44ab48fe2f03724`); [Python certificate](sims/unit_boundary_agent21.py); [Lean finite certificate and weighted-tail lemma](sims/UnitBoundary21.lean). [Independent review A](im-results/review-q413-agent27.md) ACCEPTs the exact proof and independently reproduces both finite certificates; second review and priority decision pending. [Candidate record](../../results/records/cyclic-132-213-growth-q413.md).

## Prior lower bound

[Agent 51 first-return proof](im-results/renewal-bound-agent51.md) constructs a uniform prefix-free macro language on cyclic compositions with boundary (2,*,2,1). The exact 22-cost certificate yields liminf c_n^(1/n)>1.29 for both parities, stronger than the published 1.23693 lower bound. [Reproducible certificate](sims/check-renewal.js), Node >=18. Full enumeration, sharp growth rate, and the original source's particular Conjecture 4.12 are not solved. Independent review and scoped priority remain pending; no verified increment.

Sources: [Laudone full text](https://arxiv.org/html/2607.21466v1); [Huang](https://arxiv.org/abs/1808.08462); [OEIS A309505](https://oeis.org/A309505). Open-status comparison performed 2026-12-07; search found no later improved bound, but not a comprehensive novelty review.

Next: seek existence and matching bounds for the common exponential growth rate, or direct proof of Conjecture 4.12. Question 4.13 is now a separate complete candidate; do not count the remaining questions as resolved.

## New strict exponential upper bound

[Agent27 theorem](im-results/strict-growth-upper-agent27.md) proves limsup c_n^(1/n) <= sqrt(20/11) = 1.3483997... < sqrt(2) for both parities, by a 31,281-state exact integer potential preserving parity, tracking two parts on each side and hidden unit/odd counts, with adversarial max over reveal alternatives. [Reproducible certificate](sims/growth_upper27.py) PASS, max potential 4058, no floating-point bound. This improves Huang's upper bound while the exact limit remains open. Independent review and novelty check pending; no additional complete count.
