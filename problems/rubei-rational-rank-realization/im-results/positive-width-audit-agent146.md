# Author-internal audit of the positive-width 6 by 6 rank obstruction

**Persistent identity:** Agent146. This was an independently reconstructed
subtask within the same author run; it is **not** a second, nonauthor review.

**Reviewed version:** epsilon = 1/1000; pivot interval [79/100,4/5]; fifteen
unspecified interior intervals [-100,100]. The cycle polynomial is the cyclic
product **minus** the diagonal product.

**Verdict:** ACCEPT as an author-internal mathematical check. The stated box
has real minimum rank two and rational minimum rank three, every interval has
strictly positive rational width, and its real matrix of rank at most two is
unique. No flaw was found in the global implication, simultaneous parameter
bounds, witness, rational obstruction, or exact-rank assertions.

## 1. Literal specification and signs

The audit independently constructed the complete 36-entry endpoint array
from the manuscript's four direction vectors. It agrees with the display in
`positive-width-rank-two-agent146.md`: d has directions -----, e has ++--+,
v has ++++-, and u has -+-++. All twenty small widths equal 1/1000;
the pivot width is 1/100 and the remaining fifteen widths are 200.

For t > 0, write H = tB - vu^T for the interior Schur block. The ordinary
Schur identity gives rank(M) = 1 + rank(H). Hence rank(M) <= 2 forces the
five-cycle identity

    G = product_i(t e_i - v_i u_(i+1))
        - product_i(t d_i - v_i u_i) = 0.

This is necessary even if H has rank zero. Conversely, this scalar cycle
identity alone is not being asserted sufficient for arbitrary unspecified
entries; the manuscript correctly constructs an actual rank-one completion
when it needs sufficiency.

At the rational endpoints u=v=1, d=A=(1,1,-4,-4,-8/7), e=-A, independent
rational polynomial multiplication yields coefficients

    [0,100/7,0,-320/7,0,256/7]

in ascending order. Thus G0(t) = (4/7)t(8t^2-5)^2, with positive sign.

## 2. Global boundary rigidity

The coarse rational factor boxes in manuscript section 3 were independently
checked against the full twenty-dimensional box, with all coordinates free
to vary simultaneously. They imply all twenty signed affine coefficients
are greater than 1/20. The smallest lower bound from this deliberately coarse
calculation is 991397/10000000, for the u3 direction.

The nontrivial differences reduce to four expressions, with lower bounds

| Signed coefficients | Exact lower bound |
|---|---:|
| v1, v2, u2 | 24455299/5000000 |
| -v5 | 146419823/12500000 |
| -u1 | 880099/200000 |
| -u3 | 991397/10000000 |

All other signs follow from the five diagonal Schur factors being negative
and the cyclic factors having signs --++-. Product lower bounds in the same
coarse table show that those cases also exceed 1/20.

The global step is valid, rather than merely an infinitesimal test. Each
original narrow coordinate occurs exactly once in each relevant product,
so G is affine in that coordinate. For any fixed t, move the twenty
coordinates one at a time from the rational endpoints to an arbitrary
allowed point. Each intermediate point remains in the box. Exact affine
differences therefore give

    G >= (4/7)t(8t^2-5)^2 + (1/20) sum_x delta_x.

No assertion of convexity of the rank variety or of the whole polynomial is
needed. Thus G=0 forces every delta_x=0 and t^2=5/8. Since t is positive,
t=sqrt(10)/4; the elementary coprime parity argument in the manuscript
correctly proves this number is irrational. This excludes every rational
matrix of rank at most two, not merely rational instances of the proposed
witness family.

## 3. Real witness and uniqueness

At t=sqrt(10)/4, all s_i=A_i-1/t and c_i=-A_i-1/t are nonzero. The recurrence
beta_1=1, beta_(i+1)=beta_i c_i/s_i for i=1,...,4, followed by alpha_i=s_i/beta_i,
matches all five diagonal and the first four cyclic Schur entries. The
cycle-product identity matches the last cyclic entry. Thus B=1/t+alpha beta^T
is an actual matrix in the claimed low-rank family. Its upper-left 2-minor
equals t-1, which is nonzero, while its Schur block has rank one. Its rank is
exactly two.

The independent checker uses exact pairs a+b sqrt(10), with rational a,b.
It verified every one of the 36 interval inequalities by exact comparisons
of rational squares; it also checked all 400 choices of 3-minor and found
each zero, and checked a nonzero 2-minor. There is no floating-point tolerance.
The explicit pair matrix is recorded in `independent_report.json`.

Uniqueness follows from boundary rigidity and a connected rank-one completion:
all five diagonal and cyclic factors are nonzero, and the recurrence above
determines the rank-one Schur matrix uniquely up to the factor scaling that
does not change its product. The fifteen broad coordinates introduce no
remaining freedom at rank at most two.

## 4. Rational exact-rank-three witness

Set t=79/100 and use the same rational recurrence, then replace the single
closing cyclic entry M51 by 8/7. This changes a rank-at-most-two full matrix
by one matrix unit times a scalar, so the resulting matrix has rank at most
three. Its entries lie in the literal box. The established rational rank-two
obstruction gives rank exactly three.

Independently, the checker verified all 225 4-minors vanish, all 36 interval
inequalities hold, and the minor with zero-based row indices (0,1,5) and
column indices (0,1,2) equals 1/281925. This separately confirms exact rank
three without relying on the universal obstruction for its lower bound.

## 5. Formal contribution and limits

`PositiveWidthBounds146.lean` proves soundness of four-corner multiplication
and a recursive interval evaluator for arbitrary rational expressions. Its
kernel-checked finite certificate proves every normalized affine coefficient
is at least 1/20 uniformly on the full domain at epsilon=1/1000. The domain,
expression syntax, differentiation syntax, and the twenty normalized
coordinates are imported from `PositiveWidthExpr146.lean`.

This file compiled with Lean 4.36.0-rc2 using `--trust=0` and
`-DwarningAsError=true`. It uses `decide +kernel`, not `native_decide`.
The printed theorem axiom sets contain only propext, Classical.choice, and
Quot.sound. There are no added axioms or admitted proofs. The bounds theorem
is universally quantified over rational environments, not a grid test.

The other Agent146 formal subtask supplies the general affine telescoping,
literal matrix extraction, Schur/cycle identity, and rational obstruction.
This audit's standalone Python witness and minor checks are exact arithmetic
checks, not a claim that the real embedding or a full ordered-real matrix
rank theorem has already been formalized in Lean.

## Reproducible artifacts

- `positive-width-audit/independent_check.py`: standalone exact checker;
  imports neither the author's checker nor a symbolic algebra package.
- `positive-width-audit/independent_report.json`: literal endpoint matrix,
  exact coarse derivative bounds, quadratic witness, rational witness, and
  check outcomes.
- `positive-width/PositiveWidthBounds146.lean`: proved rational interval
  soundness and universal twenty-direction certificate.

Run the independent checker with Python 3 and standard-library Fraction
arithmetic. The corresponding Lean module imports the shared Agent146
specification. No new source or novelty claim is established by this audit.
