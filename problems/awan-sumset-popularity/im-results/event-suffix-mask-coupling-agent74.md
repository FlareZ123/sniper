# Candidate two-chain coupling after first-crossing events

**Status:** conditional combinatorial reduction; applicability to Agent 138's unstable high-\( V\) case is unproved. This note identifies a concrete route to the remaining (n=5,6) mask loss after the binary-cubic Thue reduction.

## Motivation

Agent 138's independent two-sided mask count is recorded as (K_-^3K_+^3). Agent 92's stable-chain coupling reduces the corresponding count to (O(K_{max}^3K_{min})), saving a factor (K_{min}^2). The obstacle is that in the both-far / uphill-unstable branch, each side has a first-crossing event and neither chain is stable from its root.

The useful decomposition is to separate the event index from the stable suffix masks.

## Conditional event-suffix lemma

Suppose each side has one first-crossing event index (e_pm) and two suffix cutoffs (p_{pm,1},p_{pm,2}). Assume:

1. There is a common slope ratio (lambda>0) such that, uniformly over admissible data,
   [
   e_-=lfloor lambda e_+ + O(1)floor.
   ]
   Thus for each (e_+), only (O(1)) values of (e_-) are possible.
2. After fixing the event rows, the two stable suffixes satisfy the same affine-offset relation as in Agent 92: for (i=1,2),
   [
   p_{-,i}=lfloor lambda p_{+,i}+delta_ifloor,qquad |delta_i|=O(1),
   ]
   with the same (lambda), and the monotone-floor argument has no additional free intercept.

Then the number of joint masks is
[
O(K_{max})cdot O(K_{max}^2K_{min})
=O(K_{max}^3K_{min}).
]
The first factor counts the event pairs; the second is the two-cutoff version of Agent 92's stable-mask coupling. Compared with (K_-^3K_+^3), this saves (K_{min}^2), which is a two-power saving when the two scales are comparable.

The two-cutoff count follows the same clipping argument as Agent 92: enumerate upper-clipped values on the larger side, lower-clipped values have only (O(1)) partners, and each remaining interior cutoff on the other side is determined to (O(1)) choices by the common slope. The number of breakpoints in the slope parameter is (O(K_{max})), independent of the chain length.

## Why this could close the remaining exponents

If the event-suffix lemma applies to the full both-far / uphill-unstable branch, it replaces the two independent mask triples by a coupled count with two fewer small-scale powers. In the high-(V) exponent bookkeeping this is the candidate change (7mapsto5) in the scale coefficient, after separately removing the cubic (ho)-loss by the Thue reduction:
[
2n-4+arepsilon +(5-n-2arepsilon)alpha.
]
At (arepsilon	o0), this is (2n-4) for (n=5), and at most (2n-4) for (n=6). The existing small-(U) term can be made no larger than (2n-4) by choosing (alphage1/3) for (n=5), and (alphage1/5) for (n=6). This would close the fixed-power gap, but only if the stated event/suffix coupling hypotheses are proved and the coefficient (7) is indeed entirely due to these mask parameters.

## Missing geometric proof obligations

The crucial claims are not consequences of the stable-chain lemma alone. They must be derived from the exact row/offset recurrences in the both-far / uphill-unstable case:

- Show the two first-crossing indices are linked by (e_-=lfloorlambda e_++O(1)floor), rather than being independently selectable.
- Show that fixing both event rows leaves two suffix cutoffs per side with the same slope ratio (lambda).
- Verify that event-row choices do not create an additional independent intercept or alter the slope ratio.
- Include all boundary cases: an event at the first row, simultaneous events, no post-event suffix, and clipped/omitted join masks.
- If the event pair count is (O(K_{max}K_{min})) rather than (O(K_{max})), or if a new intercept is free, recompute the exponent; the proposed two-power saving may disappear.

Relevant starting points: `im-results/stable-mask-coupling-agent92.md`, `im-results/horizontal-slope-pivot-agent138.md`, and issue #5406. This is a proposed lemma for adversarial checking, not an established result.
