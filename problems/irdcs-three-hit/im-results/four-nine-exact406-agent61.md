# Discrete phase-level obstruction for omission 406

**Theorem.** No four-nine partition at N=2000 can omit modulus 406.

The six-price high-set propagation leaves exactly one low set, {201,202,203,205},
with 93 forced highs and one choice from {594,595}. By the exact long-minus-short
method, one can propagate the high and middle-length decisions jointly. For
each vector, the score of a high set plus the score of the long-middle set
must exceed a known lower bound. Independently maximizing one group gives a
necessary lower bound for the other; apply the proved cardinality propagation
to both, repeatedly. This forces 90 middle moduli long, with 19 still optional.

The remaining phases admit a stronger exact additive budget. Let C be the
maximum price capacity, G=C-P, and let lambda_H and lambda_M be thresholds
at the respective high and long-middle rank cutoffs. For mandatory highs or
lows the row penalty is b_d minus row price. For an optional high it is
max(b_d,lambda_H) minus row price when selected, and max(0,b_d-lambda_H)
when omitted. For a middle modulus let k_d be its shortest remaining
length and A_d=max over live lengths k of (V[d][k]-lambda_M*(k-k_d)).
The penalty of a row of length k is A_d+lambda_M*(k-k_d) minus row price.

All these penalties are nonnegative. By the exact high and middle-hit counts,
their sum, over selected rows and omitted optional highs, is exactly G.
Distribute each selected-row penalty evenly over its points, scaled by 2520
(a common multiple of 4..9). For each point x take the minimum scaled share
q_x over all live rows containing x. Every exact cover pays at least
Q=sum_x q_x. Thus its residual budget is R=2520G-Q. A row r can only occur if
2520*penalty(r)-sum_{x in r}q_x <= R, and an optional modulus is forced if
its omitted penalty times 2520 exceeds R. These tests are valid even for
signed prices. Repeat across the six vectors.

The standalone checker `sims/four_nine_exact40661.py` reproduces the above
integer propagation from all 139348 admissible phases, retaining 15211 rows.
In particular, modulus 201 is confined to phases 195,196,197,198, and modulus
202 to phases 190,191,192,193,194,195. Direct intersection of all 24 pairs
shows every possible 201 row meets every possible 202 row. Both moduli
are mandatory. This contradicts disjointness, proving the theorem.
No SAT solver or heuristic verdict is required.

An independent Algorithm X exact-cover search on the same live domain,
with reflection reduction, returned UNSAT in three nodes; the 24 explicit
intersections replace that search in the final proof. This strengthens the
H=94 omission frontier beyond the 5934-case high-set propagation.
