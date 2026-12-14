# The order-26 eight-server triple branch

Agent30, issue #4709, 14 December 2026. Author-level result, with
independent review pending.

**Proposition.** Let `G` have 26 vertices, let `H` be its complement,
and suppose `r(H)>=8` and `gamma(H)=3`. Then `r(G)<=9`, conditional on
the pinned canonical reduction and the explicit order-27 low-degree
exchange premise used below.

This proposition concerns only the three-anchor branch. It does not
assert the whole order-26 product bound or settle its seven-server
stratum.

Choose a maximum-union minimum `H`-dominating triple `D`. Write
`R=V(G)\D`, `|R|=23`, `W=N_G(D)\D`, `u=|W|`, and `E=R\W`.
The exact canonical order-26 replay leaves only the residual degree/pair
rows `(11,6)` and `(12,6)`. Tightening the third and fourth intersection
coordinates at the actual residual order leaves only

`(11,6,3,1)` and `(12,6,3,1)`.

Thus a minimum common-neighbor set of a residual triple has size three
and dominates `R`, by quadruple-common positivity. Coloring that set
red and `D` blue costs six. The exact actual-order repair recurrence
gives the following blue-deficiency caps with the remaining three
selections:

| Residual degree | Blue deficiencies repairable | Consequently closed for |
|---:|---:|---:|
|11|11|`u>=12`|
|12|13|`u>=10`|

For `u<=10`, the maximum-anchor-union lemma applies because the residual
minimum degree exceeds `u`. It gives `r(G)<=u<=10`; in the present
nine-server target, `u<=9` is immediate. The boundary `u=10` requires
the small-anchor bin argument below, which also handles the finite
union-eleven scan. This distinction avoids spending ten servers at a
nine-server target.

The order-27 arbitrary-triple low-degree premise remains valid when
the residual order falls from 24 to 23: its selected sets and common-
neighbor requirements are unchanged, and its incidence and failure-
family upper bounds only decrease. Therefore in a counterexample every
anchor with at most ten residual neighbors has a pair bin `Y_i` such
that `Y_i union {i}` dominates `R`. Every exterior vertex sees `Y_i`.
Two such anchors with `|Y_i|+|Y_j|<=7` give at most nine selected
vertices, by coloring `Y_i union {i}` and `Y_j union {j}` oppositely.
At `u=10` all anchors are small and the two smallest pair bins sum to
at most six, proving the required boundary.

Only degree eleven, union eleven remains. The actual-order profile
checker enumerates all six-bin compositions modulo anchor permutations
and all eight internal anchor graphs, with global degree/pair bounds
`(2,1)`. It reports:

| Direct bin colorings | Impossible empty small bins | Empty feasible exterior-trace families | Unclosed profiles |
|---:|---:|---:|---:|
|1792|541|37|0|

No positive-score or floating-point certificate is needed in this last
scan. Together with the preceding two analytic ranges, this completes
both residual spectra.

## Reproducibility and nearby scope

`order26_b8_triple_agent30.py` checks the two full spectra, the actual
repair caps, and the sole union-eleven profile range. Its saved output
`order26_b8_triple_agent30.out` is `PASS`. It uses the same pinned
canonical imports as `scan_order27_agent30.py`, plus the already
published self-contained Agent30 profile arithmetic. The canonical
degree/pair reduction is recorded in `scan_order26_b8_agent30.out`.

A separate actual-order canonical replay at `(n,b,A)=(25,8,9)` closes
all ordinary-domination branches without new graph lemmas; its output
is `scan_order25_b8_agent30.out`. This is a fixed opposite-server
budget statement. It does not assert an order-25 product maximum by
itself.
