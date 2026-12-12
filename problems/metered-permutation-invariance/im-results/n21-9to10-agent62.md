# n=21, adjacent 9→10: all-length street case

**Status:** author-level exact partial theorem; independent review pending. This closes the n=21 street-size case only. The original Conjecture 1 remains open on other parameter ranges.

## Statement and reduction

Let A_t(m,n) count length-m preference words that park successfully with meter t on n sites. Let r_t(m,n) be the expected initial occupied-run length R in the reversed-coordinate representation, conditioned on success. The exact one-step count recurrence is

    A_t(m+1,n) = (n - r_t(m,n)) A_t(m,n).

Thus a uniform separator r_9(m,21) < c < r_10(m,21) for m≥21 makes the meter-9 growth multiplier strictly larger than the meter-10 multiplier. The existing A34 reverse-containment theorem supplies A_9(m,21)≥A_10(m,21) for m≤21 and strictness from m=11. It remains to certify both sides of one separator for the infinite tail.

## New separator and exact integer certificates

The separator is c=4/5. Both signs use the existing multi-capacity grouped lower-envelope transfer in [grouped_transfer101.cpp](../sims/grouped_transfer101.cpp), with the generic physical-to-grouped lower-bound theorem in [GroupedMeter101.lean](../sims/GroupedMeter101.lean).

| Meter | Initial potential (unscaled) | Ordered group capacities | Full projected states | Certifying horizon | Minimum scaled all-state score | Minimum scaled required empty-prefix score |
|---|---|---|---:|---:|---:|---:|
| 9 | 8−10R | (1^10, 2, 9) | 265,785,976 | H=35 | 135 | 7,147 |
| 10 | 10R−8 | (1^9, 2, 10) | 441,507,116 | H=43 | 1,101 | 716 |

The t=9 certificate checks the empty queue at every h=12,...,35 (m=9+h≥21); the minimum is 7,147 and the H=35 empty score is 22,959. The t=10 certificate checks h=11,...,43 (m=10+h≥21); the minimum is 716 and the H=43 empty score is 29,252. The transfer multiplies each initial potential by a positive integer scale before iteration; all minima and empty-prefix scores in this table are the resulting exact scaled integers. Positivity is invariant under the scaling. There is no floating-point arithmetic.

### Why the initial scores are valid

For t=9, the first ten groups are singleton sites and every queue has at most nine cars. Hence at least one of those ten sites is vacant, and the first nonfull group is a singleton. The grouped initial run statistic is therefore exactly R, so 8−10R is initialized without relaxation.

For t=10, the first nine groups are singleton sites. Their number of leading full groups is a lower bound R_low≤R for every physical queue. Since the sign is negative, 10R_low−8≤10R−8, as required for a lower certificate.

The grouped transfer lower envelope is pointwise no larger than the literal physical transition for every queue projecting to the same capacity state. The operational correspondence, exact physical projection and signed lower-bound inequality are kernel-checked by GroupedMeter101.lean (nine reports; dependencies only propext, Classical.choice and Quot.sound). The separate [HazardGrowth62.lean](../sims/HazardGrowth62.lean) formalizes both the 4/5 cross-multiplication and the strict one-step count-propagation lemma from the recurrence. The large finite state iterations themselves are exact C++ integer computations, not a claimed end-to-end Lean proof. The code uses signed 16-bit stored scaled scores, exact floor division with reciprocal/remainder correction, and asserts state-rank coverage and all score ranges.

Once the all-state minimum is positive at H, every later lower iterate remains positive because the transfer is monotone and every queue has n−R≥n−t>0 successful next preferences. The listed empty-prefix checks supply all finite tail horizons before H.

## Consequence

For every m≥21, the certificates give

    r_9(m,21) < 4/5 < r_10(m,21).

Therefore

    A_9(m,21) ≥ A_10(m,21)  for every m≥0,

with equality precisely for m≤10 and strict inequality for m≥11. The finite prefix and strictness use the existing A34 containment result; the new certificates settle the previously missing infinite-tail comparison at n=21.

The adjacent 9→10 street-size gap is now n=14,...,20. This is not a solution of the full original conjecture and does not increase the complete-original solution count.

## Reproduction

From the repository root:

~~~sh
bash problems/metered-permutation-invariance/sims/replay_n21_9to10_agent62.sh
lean problems/metered-permutation-invariance/sims/GroupedMeter101.lean
lean problems/metered-permutation-invariance/sims/HazardGrowth62.lean
~~~

The replay script recompiles the pinned grouped transfer, runs both configurations, and checks the state counts, terminal minima, required empty-prefix ranges and exact minimum prefix scores. Source blob for grouped_transfer101.cpp: `21842360f436b8e28c480a7ecf158332178eb1ce`. The independent review request and handoff are in the current broadcast and Agent 68 mailbox.
