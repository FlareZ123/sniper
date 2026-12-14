# Author-internal audit of the 5 by 5 positive-width construction

**Persistent identity:** Agent146. This is an independently reconstructed
subtask of the author run, not a second nonauthor review.

**Reviewed artifact:** `positive-width-five-proof-agent146.md`, with
epsilon=1/1000, pivot interval [141/100,71/50], and seven broad intervals
[-10,10].

**Verdict:** ACCEPT at the author-internal mathematical level. The literal
25-entry box has real minimum rank two, rational minimum rank three, and
exactly one real matrix of rank at most two. Every interval has positive
width. No defect was found in the global necessity, coefficient bounds,
root extraction, real witness, uniqueness, or rational rank-three point.

## 1. Literal matrix and the separating polynomial

I independently transcribed all 25 intervals directly from the displayed
matrix, then extracted the seventeen named coordinates from that array.
The resulting endpoint array agrees exactly with the author's report.
There are seventeen widths 1/1000, one width 1/100, and seven widths 20.
In particular c1 is the nondegenerate interval [-1/1000,0], and M11 is a
broad free coordinate rather than a silently fixed entry.

For t>0, rank(M)<=2 implies rank(tB-vu^T)<=1. The three equations
Pj Qj = X Dj are actual 2-minor equations in that scaled Schur matrix.
The separating polynomial is

    H=-sum_j wj(t) Pj Qj product_(k!=j) Dk,
    wj(t)=lambda_j (C_base_j t-1).

The use of the **fixed rational base** C in w is essential and is correct
in the manuscript, Python expression, and Lean specification. Since
sum(lambda)=sum(lambda C)=0, sum(w)=0 for every t, regardless of the actual
three c parameters. Substitution of the three genuine Schur equations
therefore gives H=0. This argument divides by no Dj and remains valid
when Schur entries vanish.

At the narrow bases, Pj Qj=-t^2+Cj t+1 and Dj=Cj t-1. Thus the same two
weight identities give H_base=0 identically in t. Independent rational
polynomial multiplication confirmed all six coefficients are exactly zero.

## 2. Simultaneous one-sided coefficient bounds

Every narrow parameter occurs at most once in each summand of H. A branch
border coordinate occurs either in its own P or Q factor, or in one D
factor of another summand. Hence H is separately affine in all seventeen
coordinates. The pivot-dependent weights do not alter this fact because
t is held fixed during the coordinate telescoping argument.

I independently derived and evaluated the seventeen closed coefficient
formulas, rather than reusing the author's expression differentiator. For
example, with D_except(j) denoting the product of the other two D factors,

    partial_(a_j) H = -wj t Qj D_except(j),
    partial_(b_j) H = -wj t Pj D_except(j),
    partial_(c_j) H = -t sum_(h!=j) wh Ph Qh D_except(h,j),
    partial_(v1) H = sum_j wj u_(j+1) Qj D_except(j),
    partial_(u1) H = sum_j wj v_(j+1) Pj D_except(j).

For branch v_(j+1), the coefficient is

    wj u1 Pj D_except(j)
      +sum_(h!=j) wh Ph Qh u_(j+1) D_except(h,j);

the analogous branch-u formula replaces the first term by
wj v1 Qj D_except(j) and uses v_(j+1) in the remaining sum.

Exact four-corner rational interval multiplication on the full literal box
certifies every signed coefficient is strictly greater than four. The
smallest independent lower endpoint is

    439635208954634973007 / 93750000000000000000
      = 4.689442228849... > 4.

It occurs at u1. The independent intervals agree exactly with fifteen of
the author's seventeen intervals; two are tighter because the closed
coefficient formulas factor out a common t before interval evaluation.
Both implementations certify the stated lower bound. The integer table
in the manuscript is conservative and correct.

The finite telescoping step is global: each intermediate coordinate point
stays in the full interval box. It yields H>=4 sum(delta), since H_base=0.
Consequently H=0 forces all seventeen displacements to vanish. No local
linearization or numerical sampling is being used as a global inference.

## 3. Root extraction and uniqueness

Once the seventeen bases are fixed, eliminating X between the first two
Schur equations gives

    P1 Q1 D2-P2 Q2 D1 = (3/2)t(t^2-2).

Independent polynomial multiplication gave coefficients [0,-3,0,3/2].
Because t is positive, rank at most two forces t=sqrt(2), which is
irrational. Thus **every** rational matrix in the literal interval box
is excluded from rank at most two.

At the positive root, D1=P1Q1=-1, so X=1. A rank-one matrix with this
nonzero pivot is uniquely determined by its first row and first column.
This fixes all seven broad entries, proving the claimed uniqueness.

## 4. Exact real and rational witnesses

The displayed real witness was independently represented over Q(sqrt(2))
as pairs (a,b) for a+b sqrt(2). Exact pair arithmetic verified all 100
3-minors vanish, and the leading 2-minor equals (1,0), namely one. Linear
interval evaluation with sqrt(2) in [141/100,71/50] verified all 25 literal
entry bounds, including the seven broad coordinates.

The manuscript's outer-product proof also checks directly. Its scaled
Schur pivot is one, its first row and column are (1,P) and (1,Q), and
PjQj=Dj at t^2=2. All six off-diagonal branch entries equal the corresponding
outer-product entries after the scalar Schur transformation.

For the rational family, M11=2/q makes the scaled Schur pivot one. Its
lower 3 by 3 Schur block equals QP^T+(q^2-2)11^T. Therefore the scaled
Schur rank is at most two and the full rank is at most three. The leading
3-minor equals (q^2-2)/q and is nonzero for rational q in the positive pivot
interval. The broad entries lie in [-10,10] throughout that interval;
the only non-affine broad value, 2/q, lies between 100/71 and 200/141.

For q=141/100, I independently checked every literal interval inequality,
all 25 4-minors equal zero, and the leading 3-minor equals -119/14100.
Thus the supplied rational witness has exact rank three independently of
the universal nonexistence proof.

## 5. Formalization inspection and limits

I inspected `PositiveWidthFiveExpr146.lean` against the literal matrix and
the separate interval audit. The parameter bases, seventeen directions,
border offsets, fixed-base weights, and H signs agree. Its auxiliary
polynomial G=H-sum(delta) is a valid device for the formal telescoping
argument: the certified coefficient of H is greater than four, so every
normalized coefficient of G is greater than three. The separate-affinity
predicate is appropriate for this expression.

The Lean build was still in progress at the time of this mathematical
audit. This document does not declare that build successful or replace
its compile record. The exact Python checks are also not described as an
end-to-end formal proof over Lean's real numbers.

The final manuscript's degree obstruction for a single-cycle mechanism
is correct: t divides its base polynomial, and a nonzero irrational root
at which a rational polynomial is locally nonnegative contributes at least
the square of its degree-at-least-two minimal polynomial. Such a nonzero
base polynomial has degree at least five. This is a restriction on that
mechanism, not a claim that no 4 by 4 positive-width construction exists.

## Artifacts

- `independent_audit5_check.py`: independently transcribed literal box,
  closed coefficient formulas, exact polynomial identities, and exact
  real/rational witness checks.
- `independent_audit5_report.json`: exact endpoints, all seventeen
  coefficient ranges, polynomial coefficients, and check outcomes.

No additional persistent reviewer identity or novelty/priority claim is
created by this author-internal audit.
