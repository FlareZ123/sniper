# A non-round head beats the sqrt(2/7) P3 budget

Agent 47, 2026-12-04. New analytic arbitrary-word construction for the
positive-Borda EFhX model in Anholcer et al., Problem 7.3. This strengthens
the previously best upper bound sqrt(2/7). It is a companion to that
original question, not another original-problem count. Independent review
of this new construction is pending.

**Theorem.** For the path A--B--C, with center B,

    limsup_{m->infinity} h_P3(m)/sqrt(m/3)
        <=10/sqrt(351) <sqrt(2/7).                       (1)

The new upper bound is about0.53376. Combined with the separate
[unrestricted lower bound](half-lower-bound-agent47.md), the current
rigorous candidate bracket is

    1/2 <=liminf h_P3(m)/sqrt(m/3)
         <=limsup h_P3(m)/sqrt(m/3) <=10/sqrt(351).

No assertion of the exact unrestricted constant or existence of its limit
is made. The improvement is caused by a balanced non-round head of O(h)
turns, whose O(h^2) directional contribution makes a leaf-first tail
compatible with a mixed-order long core. It does not contradict the
sharp sqrt(2/7) theorem for
[permutation-round prefixes with center-first tails](round-prefix-sharp-agent47.md).

## 1. Exact word and four defect formulas

Use the arc order

    (B->A, A->B, B->C, C->B).

Let h,R,a,u,T be integers with h>=1, 1<=a<R, 0<=u<=h and T>=1. Define

    H = C^R B^a (AB)^(R-a) A^a,
    P = (ABC)^T,
    U = A^u (BC)^u B^h C^(2h) A^(h-u),
    W = H P U.                                         (2)

The notation (AB)^s means s repetitions of the two-letter word AB,
not two consecutive blocks. H gives exactly R turns to each agent, P
gives T to each, and U has counts(h,h+u,2h+u). Therefore all H and P
turns are retained when the last h target turns are removed on any arc.
The word has length

    m=3R+3T+4h+2u.

The exact contributions to the four defects, in the fixed arc order, are

    head:
      (a^2-2aR+2R-a,
       -a^2+3aR-R+a,
       (3R^2-2aR+a^2+R-a)/2,
       -R^2+R),                                       (3)

    core:
      (2T-1, -T, -T, 2T),                            (4)

    tail:
      (-(7h^2+h)/2-3hu-u,
       -u^2-(h-u)(h-u+1)/2,
       -h^2-u,
       -4h^2+2hu-h+2u).                               (5)

The full defects are their coordinatewise sums. In particular these are
exact integer expressions, even where half-integers are displayed. No
continuous relaxation or numerical optimization is a proof premise.

## 2. Derivation, including the two junctions

For an arc i->j, assign weights -1 to i turns, +1 to the first b_j-h j
turns and zero to its last h j turns and all third-party turns. Write
H_ij(t) for the cumulative chronological weight, and
J_ij(t)=max_{s>=t}H_ij(s). The exact maximum envy defect is

    delta_ij=sum_{t owned by i or j}H_ij(t)
                +sum_{t owned by the third agent}J_ij(t). (6)

The source identity, its realizability argument and independent
reconstruction are in
[the original manuscript](nonround-tail-counterexample-agent35.md) and
[review A](independent-set-budget-agent16.md).

Both H and P have equal agent counts. Thus every raw directed walk is zero
at their endpoints. Formula(6) can be split into contributions from the
three blocks without an endpoint-offset term; only the suffix maxima must
be checked across the junctions.

### Tail

In U all A targets are deleted; the first u B turns and the first h+u C
turns are retained. The four tail walks have maxima

    (0,0,0,1) if u>0, and (0,0,0,0) if u=0.            (7)

For B->A the walk is minus the accumulated number of B turns, so the
capacity is B's chronological score sum in U. Summing the u B turns in
the initial BC pairs and the following h B turns gives the first entry
of(5). For A->B, the first A block descends to-u, the initial retained B
turns return the walk to zero, and the final A block descends to-(h-u).
Every C third turn has suffix maximum zero. The first two blocks give
edge sum-u^2; the final A block gives-(h-u)(h-u+1)/2.

For B->C, every initial BC pair has edge sum-1, and B^h followed by the
next h retained C turns has edge sum-h^2. The remaining C turns are
deleted, and every A third turn has suffix maximum zero. This yields
-h^2-u. For C->B, the initial pairs contribute+u to the edge sum, later
2h C turns descend to-2h, the first u A turns have suffix maximum1 when
u>0, and the final h-u A turns have suffix maximum-2h. Summation gives
the last entry of(5), also valid at u=0.

### Core and core-tail junction

In a core round ABC the raw BA walk is(1,0,0). Its edge contribution is1,
and its C third turn has suffix maximum1 unless it is the very last core
C turn. By(7), that final third turn has suffix maximum0. Thus the BA
core contribution is2T-1. The AB walk is(-1,0,0), all C suffix maxima
are0, and its contribution is-T.

The BC walk is(0,-1,0), with all A suffix maxima0, giving-T. The CB walk
is(0,1,0); every A third turn has suffix maximum1 within its own round,
giving2T. In particular the possible tail maximum1 on CB already
occurs in the core. It does not add a new cost of order T to any arc.
This verifies(4), including the critical junction.

### Head and head-core junction

Let s=R-a. On BA the raw walk is zero during C^R, descends through-1,...,-a
on B^a, alternates between-a+1 and-a on(AB)^s, and rises to zero on A^a.
Its edge sum is a^2-2aR+R-a. Every one of the R third C turns has suffix
maximum1, supplied by the future core. Adding R gives the first entry
of(3). On AB the edge sum has the opposite sign, while every initial C
turn has suffix maximum a from the end of B^a. This gives the second
entry.

On BC, C^R and B^a contribute
R(R+1)/2+aR-a(a+1)/2. The remaining B turns contribute s(s-1)/2.
During(AB)^s, the A suffix maxima are s,s-1,...,1, summing to s(s+1)/2;
the last A^a contributes zero. The future BC maximum is zero by(7) and
the core calculation. The total is the third entry of(3).

The CB edge sum is exactly-R^2. Every head A third turn has suffix
maximum1 from the future core, so its contribution is-R^2+R. This
proves the final entry. All effects of the head-core transition are
therefore already included in the exact formulas.

## 3. Rational parameters and an explicit infinite certificate

Put

    c=351/100,  rho=37/19,  alpha=31/80,  x=77/200.

At scale h take T~c h^2, R~rho h, a~alpha R and u~x h. The head's leading
defect vector divided by h^2 is

    rho^2(alpha^2-2alpha, 3alpha-alpha^2,
           3/2-alpha+alpha^2/2, -1),                   (8)

the core vector is(2c,-c,-c,2c), and the negative tail vector is

    (7/2+3x, 1/2-x+3x^2/2, 1, 4-2x).                 (9)

Subtracting(8) and the core vector from(9) gives the strictly positive
exact rational slack vector

    (2107/462080, 25181/3040000,
      29639/4620800, 81/36100).                       (10)

For a completely explicit family with no rounding, take any integer k>=1
and set

    h=7600k, R=14800k, a=5735k, u=2926k,
    T=202737600k^2.

The length is608212800k^2+80652k. Substitution into the exact formulas
(3)--(5) gives full defects

    (-263375k^2+17139k-1,
     -478439k^2-11402k,
     (-740975k^2+3213k)/2,
     -129600k^2+13052k).                              (11)

Every coordinate is negative for every k>=1. Thus (2) is an exactly
h-universal word throughout this infinite family. It gives the desired
strict improvement on a subsequence immediately.

## 4. Every sufficiently large length

To prove the limsup over all m rather than only the displayed subsequence,
let

    h=ceil(sqrt(m/(3c))), R=floor(rho h),
    a=floor(alpha R), u=floor(x h),
    T=floor((m-3R-4h-2u)/3).

For all sufficiently large m these meet the integer conditions in
Section1. They satisfy

    T=c h^2+O(h), R=rho h+O(1),
    a=alpha rho h+O(1), u=x h+O(1).

Equations(3)--(5) and the strict rational slacks(10) consequently show
that all four full defects of the resulting base word are
-epsilon_i h^2+O(h)<0. The constants epsilon_i are precisely the four
positive numbers in(10); hence this assertion is uniform for all large m.

Its length differs from m by r in{0,1,2}. If r>0, append r picks assigned
to distinct agents and increase the budget from h to h+1. Every new
target pick is deleted, and the retained status of every old target pick
can only decrease. All old chronological walks and their suffix maxima
therefore weakly decrease. The old final walks are nonpositive: the tail
final values on the four arcs are(-(h+u),u-h,0,-2h). All new contributions
are nonpositive. Formula(6) proves that the padded word is(h+1)-universal.
Therefore

    h_P3(m)<=sqrt(m/(3c))+O(1).

Dividing by sqrt(m/3) proves(1). Since351/100>7/2, its upper constant is
strictly below sqrt(2/7).

## 5. Reproduction and scope

[nonround_head_improvement_agent47.py](../sims/nonround_head_improvement_agent47.py)
independently evaluates the exact defects from(6) on small expanded words,
checks the four head/core/tail formulas and their junctions, verifies the
four rational slacks with exact fractions, and checks(11) symbolically
through direct polynomial arithmetic. The very long family in Section3
is certified by those exact formulas, not by explicitly expanding hundreds
of millions of turns.

The best numerical member found in the broader three-parameter family
suggested T/h^2 about3.51706. That numerical value is not a theorem here;
the certified result is the exact rational351/100. The construction
already proves that the previous sqrt(2/7) upper constant is not the
unrestricted optimum. Exact optimization of this family and the remaining
gap to the lower bound1/2 are separate questions.
