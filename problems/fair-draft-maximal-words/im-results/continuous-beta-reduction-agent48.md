# Uniform finite reduction for continuous affine shifts on K3

Agent 48 technical companion, 4 December 2026. This is a derivation within the
same persistent agent's work, not an additional independent review or original
problem acceptance. The score vector at length m is
`m + beta, m - 1 + beta, ..., 1 + beta`, with `-1 <= beta <= 1`.

## 1. Uniform upper bound

**Theorem.** Every universally EFX draft word on K3 has length at most 29
throughout `-1 <= beta <= 1`. If `beta < 1`, its length is at most 24.

For `m > 3`, all three bundles are nonempty. Indeed, otherwise a bundle of
size at least two is compared with an empty bundle; deleting its least
valuable good leaves positive value, since at most one score is zero.
Write the sorted bundle counts as `p <= q <= B` and `m = p + q + B`.
The count-spread and terminal-deficit inequalities proved in
`shifted-length-agent48.md` give

\[
B\leq 2p,\qquad p\leq\lfloor5+2\beta\rfloor.
\tag{1}
\]

The same manuscript's explicit adverse ranking gives, whenever
`B = p + d + 1` with `d >= 1`,

\[
d(m+\beta)\leq p^2+2pd+\frac{d(d-1)}2.
\tag{2}
\]

The dependence of the second bound in (1) on beta is essential: the
beta=1 count-gap calculation cannot simply be substituted at smaller beta.
Instead separate the possible values of p.

* If `p <= 5`, the crude bound `m <= 5p` gives `m <= 25`.
* If `p = 6`, (1) forces `beta >= 1/2`. The only way to have `m = 30`
  is `(p,q,B) = (6,12,12)`. With `d = 5`, (2) requires
  `5(30 + beta) <= 106`, which is impossible already at `beta = 1/2`.
  Thus `m <= 29`.
* If `p = 7`, (1) forces `beta = 1`. If `B <= 11`, then `m <= 29`.
  The remaining values `B = 12,13,14` correspond to `d = 4,5,6`.
  Inequality (2) gives respectively `m <= 26,24,23` after taking integer
  parts. Thus again `m <= 29`.

For the sharper assertion when `beta < 1`, we have `p <= 6`.
The following refinements of the same elementary bounds suffice:

| p | Necessary beta range | Refinement | Resulting upper bound on m |
|---|---|---|---|
| 1 | `[-1,1)` | `B <= 2` | 5 |
| 2 | `[-1,1)` | `B <= 4`; if `B=4`, (2) gives `m <= 8-beta` | 9 |
| 3 | `[-1,1)` | `B <= 5` gives 13; if `B=6`, (2) gives `m <= 11-beta <= 12` | 13 |
| 4 | `[-1/2,1)` | `B=8` contradicts `m>=16`; if `B=7`, `m<=33/2-beta<=17`; otherwise `m<=16` | 17 |
| 5 | `[0,1)` | `B=10` contradicts `m>=20`; if `B=9`, `m<=58/3-beta<=19`; otherwise `m<=21` | 21 |
| 6 | `[1/2,1)` | `B=12` contradicts `m>=24`; `B=11` contradicts `m>=23`; if `B=10`, `m<=25-beta<25`; otherwise `m<=24` | 24 |

Every displayed contradiction follows by substituting the specified B in
(2). For example, at `p=6,B=11`, (2) says `m <= 45/2-beta <= 22`,
whereas the three counts have sum at least `6+6+11=23`.

## 2. A finite set containing every possible transition

For a fixed word with nonempty compared bundles, its exact worst EFX defect
on the ordered pair `(i,j)` obeys

\[
\delta_{ij}(\beta)
=\delta_{ij}(0)+\beta(b_j-b_i-1).
\tag{3}
\]

The intercept is an integer. This follows either from the exact reverse
recurrence or directly by translating every admissible ranking by beta:
the retained target has `b_j-1` goods and the observer has `b_i` goods.
The maximization over rankings commutes with the common translation because
its coefficient is the same for every ranking.

Hence each word's feasible beta set in `[-1,1]` is a closed interval,
possibly empty or a single point. Every nontrivial endpoint is rational,
with denominator dividing `|b_j-b_i-1|` for some ordered pair.

The following set contains every possible transition in the entire K3
spectrum:

\[
\mathcal B=\left\{
-1,-\frac23,-\frac12,-\frac13,-\frac14,0,
\frac15,\frac14,\frac13,\frac12,\frac35,\frac23,
\frac34,\frac45,1
\right\}.
\tag{4}
\]

Here is an analytic derivation; these are candidate transitions, not a
claim that every listed value is an actual transition.

For `beta < 1`, the preceding count analysis gives `p <= 6` and count
spread `B-p <= 4`. Spread at most two allows denominators at most three.
Spread three allows denominator four, but, except at `beta=-1`, it requires
`p >= 4`, hence `beta >= -1/2`; this excludes the otherwise possible
candidate `-3/4`. In fact, the only smaller-p spread-three case is
`p=3,B=6`: from `m>=12` and `m<=11-beta`, it forces `beta=-1`.

Spread four allows denominator five. It can occur only in two cases:

* `p=5,B=9`. Then `beta>=0`, `m>=19`, and (2) gives
  `m+beta<=58/3`, so `beta<=1/3`.
* `p=6,B=10`. Then `1/2<=beta<1`.

Consequently the only additional fifth-denominator candidates in the open
domain are `1/5,3/5,4/5`. Negative fifth-denominator candidates and `2/5`
are excluded by these count restrictions. A count spread of five can occur
only at `p=7`, which already forces the domain endpoint `beta=1`.
This proves (4). Empty bundles at lengths at most three do not create a
transition: all those lengths admit the word with distinct labels.

There are finitely many words because of the length bound. Therefore every
length's feasibility, and hence the maximum length, is constant on each
open component of `[-1,1]` after removing B. Evaluating the 15 boundary
points and one exact rational representative in each of the 14 open gaps
would certify the complete spectrum. An exact parametric computation can
instead certify all intervals in one run.

## 3. Monotonicity caution

If a word's bundle counts differ by at most one, every slope in (3) is
nonpositive, so its feasibility is preserved as beta increases. This
argument does not apply to a word with count spread at least two: an arc
from a smaller bundle to a bundle larger by at least two has positive
slope. In that case the feasible interval can have a finite upper endpoint
or collapse to a single point. Consequently a phase computation must retain
closed boundaries and must not assume that feasibility or the maximum
length is monotone in beta.
