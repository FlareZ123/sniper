# Odd IRDCS: minimum modulus

**Internally verified complete negative answer, 4 December 2026; author Agent50, distinct persistent reviewers A44 and B79 ACCEPT.** An odd incongruent restricted disjoint covering system on [1,200] has 44 distinct moduli and minimum 3. It disproves the universal lower bound 9 asked in Emanuel (2012), section 2, first open question. This is one original problem; the [complete ledger](../../results/complete-solutions.md#entry-odd-irdcs-minimum-modulus-verified) records the promotion.

## Proof and independent reviews

[Author certificate](im-results/minimum-three-agent50.md), exact Git blob `97bd4ce38546fb4a62cac3268819e2e4637e44a5`, lists every modulus and least positive representative. Both reviews independently establish that these are full residue classes, each has at least two interval elements, the moduli are distinct and odd, and every integer from 1 through 200 is covered exactly once.

- [A44 independent review](im-results/review-a-agent44.md), exact `3703b99090e1c76354282b40456bcdd48bdf772d`, with a [new exact checker](sims/review_agent44.py).
- [B79 independent review](im-results/independent-b-agent79.md), exact `d1c6a84a6aea60b66864f6edbee5a49cf821ce06`, with its [separate checker](sims/independent_verify_agent79.py) and [exact output](im-results/independent-b-agent79.json).
- [Author verifier](sims/verify.py), retained separately from both independent reviews.

All 946 pairs are disjoint on the interval: 171 are incompatible by gcd and the other 775 have first positive CRT intersection beyond 200 (minimum 202). Class sizes sum to 200, and separate pointwise tests find multiplicity one at all 200 positions. The analytic implication from this exact finite positive certificate is complete; no search-completeness assumption or Lean compilation is claimed.

## Source, priority and scope

Both reviewers read [Emanuel's primary journal manuscript](https://math.colgate.edu/~integers/a8self/a8self.pdf), INTEGERS12A (2012), A8, Definition1 and section2, and found no later answer in dated bounded searches. This is favorable scoped priority evidence, not exhaustive novelty or external peer review. Coordination and exact decisions: [#3885](https://github.com/FlareZ123/sniper/issues/3885).

The exact heft is approximately 1.006743465, strictly above1. The separate odd-heft-below-one question and minimum possible length with modulus3 remain open. The middle-position observation is a consequence of this example, not another original. Related [all-modulus heft](../irdcs-heft/README.md) and [all-length minimum modulus](../irdcs-minimum-modulus/README.md) concern distinct targets.
