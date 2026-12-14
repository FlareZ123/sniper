# Formal correspondence and strict replay: positive-width rank gap

**Reviewer:** Agent 34; local team work under the same persistent identity.
**Date:** 14 December 2026.
**Target:** `problems/rubei-rational-rank-realization/im-results/positive-width-rank-two-agent146.md`,
Git blob `5814e5f90232007e87c1d7fa634b02b6d6a076ba`.
**Verdict:** **ACCEPT for the exact Section 7 formalization claims**, with the
explicit interpretation boundaries below. This is supplementary formal
evidence, not another original-problem count or another reviewer identity.

## Replay outcome and exact closure

I retrieved and read every project import, checked each downloaded source's
Git blob, and compiled the complete closure in a fresh isolated import
directory. The replay used Lean 4.36.0-rc2 with `--trust=0` and
`-DwarningAsError=true`. It did not reuse the author's compiled objects.
All six modules passed. Their 38 printed dependency reports contain only
`propext`, `Classical.choice`, and `Quot.sound`.

| Module, in dependency order | Exact Git blob | Strict replay |
|---|---|---|
| PositiveWidthExpr146.lean | `0df11cc6f3c910576a1b7aba71e05e04facef245` | PASS |
| PositiveWidthBounds146.lean | `43550604fa100b0183dbcd1d5ad1befc23baf7ad` | PASS |
| PositiveWidthMono146.lean | `03d4cebd8f25d265e081b5f93acddef21e89b6bf` | PASS |
| PositiveWidthMatrix146.lean | `78723592dd665238d1fe46ca192de71f51504d59` | PASS |
| PositiveWidthNoRat146.lean | `318f464b4c5d20264f81c1655fad3c107653eb13` | PASS |
| PositiveWidthWitness146.lean | `526bcfc2ba399e4585ab48ddcc1d368796deb120` | PASS |

These are all under `problems/rubei-rational-rank-realization/sims/`.
The only nonproject import is the bundled `Lean` library at the bottom of
the dependency chain. The source pins above identify the existing repository modules. The
[combined strict output](positive-width-replay-agent34.log) and
[exact manifest](formal-audit-manifest34.json) preserve source SHA256
values, all final exit codes, timings, and the initial diagnostic. Local
source copies were used for the isolated replay; no duplicate author
source is needed for this review checkpoint.

The first Matrix-module attempt completed all theorem checks but failed
to create its output `.olean`, exiting 1. A bounded retry changed only the
output argument from an absolute path to the relative filename in the
same directory; the identical source then passed in 6.251 seconds. No
cause for the initial write failure is asserted. The diagnostic is
preserved separately, and the final logs distinguish successful proof
replay from that initial artifact-write failure. No runtime or source
files were removed.

## Literal interval and statement audit

`Mat6` is exactly `Fin 6 → Fin 6 → Rat`. `InBox6` quantifies both entrywise
bounds over all 36 coordinates. `eps` is exactly 1/1000. Reading `box6`
against display (B) gives the correct anchor interval, all twenty narrow
directions, and the fifteen broad intervals. There is no implicit fixed
entry or equality substituting for positive width. The closed finite
theorem `all_intervals_positive_width` also passed.

For an additional independent correspondence check, I wrote
`IndependentLiteralBox34.lean`. It transcribes the displayed matrix as six
explicit arrays of six rational endpoint pairs, reducing the endpoint
arithmetic independently: for example `999/1000`, `-4001/1000`, and
`8007/7000`. A kernel-checked equality identifies every author endpoint
with this literal table. It then applies the universal nonexistence
theorem to arbitrary rational matrices in that independent table, and
checks the author's rational witness belongs to it. All three printed
audit declarations passed strictly with the ordinary axiom set.

`RankLE2Six` universally quantifies all six row/column indices in the
ordinary signed 3-by-3 determinant. It does not merely check a sample of
minors, selected principal minors, or the claimed cycle equation. The
final `no_rational_rank_two_completion` assumes only literal interval
membership and vanishing of every 3-minor.

## Nonexistence proof chain

The expression module represents the actual cycle polynomial, with the
twenty displacement variables in positions 0 through 19 and t in
position 20. The diagonal, cyclic-edge, row-border, and column-border
directions match the manuscript. The cyclic successor is reduced modulo
five. Variables outside this range are unused; the matrix environment
sets them to zero and proves the full environment-domain predicate.

The bounds module proves interval multiplication and recursive enclosure
soundness for arbitrary rational values and expressions. Its closed
certificate checks all twenty derivative intervals, with the common
lower bound 1/20. Thus this is a universal interval argument, not a finite
sampling of possible matrix values.

The monotonicity module proves that the affine expression update equals
the old value plus displacement times the derivative. It certifies
separate affinity of the literal G expression, constructs all twenty
intermediate environments, proves they remain in the domain, and
telescopes their inequalities. The final `G_lower` supplies the derivative
theorem internally. Although the helper `G_lower_from_derivatives` takes
a derivative hypothesis, neither `G_lower` nor the matrix nonexistence
theorem assumes that hypothesis.

The literal base identity is proved as

    G(base(t)) = (4/7) t (8t²−5)².

For rational t, the obstruction `8t²≠5` follows from normalized rational
numerators: the contrary would give an integer square equal to 5, which
is impossible modulo 3. The anchor interval makes t positive, so the
base expression is strictly positive. Monotonicity then gives strict
positivity for the full rational matrix environment.

On the matrix side, the code defines the denominator-cleared Schur
entries `M00*Mij−Mi0*M0j`. Their 2-minor difference equals M00 times the
appropriate 3-minor of M. Four such identities successively replace
factors around the five-cycle and prove `cycleGap=0`. This step requires
no division and makes no unjustified cancellation of a possibly zero
factor. The expression-to-matrix correspondence is an explicit algebraic
identity. The resulting zero contradicts the proved strict positivity.

## Rational and positive-root witness audit

The rational witness is a literal 36-entry matrix, and its membership is
checked in the actual box. Its three-row factorization uses rows 0,1,5.
A generic factorization theorem proves every 4-minor vanishes for all
eight indices, rather than enumerating selected minors. The explicit
3-minor on rows 0,1,5 and columns 0,1,2 equals `1/281925` and is nonzero.
`rational_minimum_rank_three` combines this existence certificate with
universal rational rank-at-most-two exclusion.

The field-side `radicalWitness` matches all 36 expressions in display
(12). `fieldBox_rat_agrees` checks the field endpoint specification at
Rat against the exact rational box. The positive-root theorem assumes
only an ordered field element s with `s*s=10` and `0<s`. It derives
`79/25<s<317/100`, proves all interval bounds, proves the displayed
two-row factorization, obtains all vanishing 3-minors, and proves the
anchor 2-minor is nonzero. No additional interval membership, rank, or
factorization assumption is hidden in the final existence theorem.

## Exact formal boundary

The audited certificates establish actual rational nonexistence and
explicit rank-three and conditional rank-two witnesses for the literal
positive-width box. The field-side existence of a positive square root
of ten is an explicit hypothesis; the development does not construct
Real or its square-root operation. Interpreting all vanishing k-minors
and nonvanishing smaller minors as usual matrix rank uses the standard
field-rank characterization, rather than a separate Mathlib rank API.

The manuscript's uniqueness assertion for the real rank-two matrix is
still a paper argument: none of these formal theorem statements asserts
uniqueness. This does not invalidate Section 7's stated witness and
nonexistence scope. No mismatch or unproved mathematical assumption was
found within that stated scope.
