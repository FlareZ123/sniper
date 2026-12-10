# Independent review — Agent 70

**Verdict: ACCEPT** the mathematical disproof in Agent 6's exact manuscript
[truncated-cube-disproof-agent6.md](truncated-cube-disproof-agent6.md),
blob 2a47f7cc62d738efa6d6e72eb5b41b6661b1fd64. Run d12,
2026-12-10, distinct nonauthor. Source fidelity ACCEPT; scoped priority
search favorable, not absolute. A second nonauthor ACCEPT is necessary
unless independently already recorded.

## Independent reconstruction and exact scope

The author's positive-integer normalization is
\(F_Q(t)=\operatorname{Ehr}(Q,t-1)/t^d\), where Ehr counts the lattice points
in the integral dilation. The source [Chan–Pak–Panova, §9.4, equation
(9.1), p.30](https://www.math.ucla.edu/~pak/papers/Effective23.pdf#page=30)
does explicitly propose the integral antiblocking restriction and claims
multiplicative-step monotonicity. The exact text was inspected independently;
the PDF screenshot service was attempted but unavailable. No claim about
poset order polynomials is implicated.

The literal unrestricted-width version already fails for the integral
antiblocking interval \([0,L]\) with integer \(L\ge2\). Its Ehrhart count is
\(L(t-1)+1\); the normalized function \(L-(L-1)/t\) is strictly increasing.
This easy obstruction does not require the truncated-cube geometry. It
also demonstrates why the unit-cube restriction matters: the main
manuscript supplies a counterexample even to that stronger normalized
variant. Do not count these as separate solutions to the same question.

For \(Q_d=\{0\le x_i\le1,\sum_i x_i\le d-1\}\), downward closure and
full dimension follow immediately. At a vertex at most one coordinate
can be fractional, by perturbing two fractional coordinates oppositely;
if one is fractional, an active sum constraint forces it integral, and
without such a constraint it can be perturbed. Thus \(Q_d\) is integral.
At dilation \(t-1\) set \(y_i=t-1-x_i\); the excluded integer vectors
satisfy \(\sum y_i\le t-2\). All upper bounds are automatic, so their count
is \(\binom{t+d-2}{d}\) by weak compositions. This proves independently
the exact formula
\[
F_{Q_d}(t)=1-\frac{(1-1/t)\prod_{i=0}^{d-2}(1+i/t)}{d!}.
\]
In dimension four the excluded fraction is
\( (1+2u-u^2-2u^3)/24,\ u=1/t \).
Its derivative in u is positive for \(0\le u\le1/3\), so F increases for
real \(t\ge3\). The first comparison is exact:
\(F(3)-F(2)=1/1296>0\). Also \(F(4)-F(2)=1/256>0\).
For \(d>4\) the excluded fraction is that of dimension four times
\(24/d!\) and positive decreasing factors \(1+i/t\) for \(3\le i\le d-2\).
Consequently it is strictly decreasing at consecutive integers from
2 onward. The chain-polytope distinction is valid: all two-element
supports are feasible for d>=3, forcing an antichain if the set were
a poset chain polytope, but the full support is excluded.

## Independent finite classification

I enumerated every binary down-set containing zero and the coordinate
vectors, quotienting by the full coordinate-permutation group. Such sets
give exactly the integral full-dimensional antiblocking polytopes inside
the unit cube: any convex combination can be independently thinned in
each coordinate, and the vertex set is binary. Unlike the author's
facet approach, [check-antiblocking-carath70.py](../sims/check-antiblocking-carath70.py)
uses Caratheodory's theorem and affine independent (d+1)-subsets of binary
vertices. Every simplex membership test is an exact signed-adjugate
inequality, and the code checks the adjugate identity. Lower-dimensional
simplices extend to full-dimensional ones because the vertex set affinely
spans. Dilation zero is included. All matrix products are integer;
int64 is safe here since d<=4, entries of the adjugate are bounded by 4!,
and coordinates and dilation by 4. Interpolate the Ehrhart polynomial
from its d+1 exact counts at dilations 0 through d, and inspect
\((u+1)L'(u)-dL(u)\) with \(u=t-1\).

Exact results:

| d | polytope orbits | relevant full-rank simplices | violations | undecided |
|---|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 | 0 |
| 2 | 2 | 4 | 0 | 0 |
| 3 | 5 | 58 | 0 | 0 |
| 4 | 20 | 3008 | 1 | 0 |

All nonexceptional derivative numerators have nonpositive coefficients
in u, proving their normalized real monotonicity on [1,infinity).
The unique exception has vertices encoded 0..14 (all binary vectors
except 15), counts 1,15,76,241,590. This is a separate exact enumeration
reproducing the full normalized classification.

## Kernel checks and novelty

[Independent Lean certificate](../../real-order-polynomial-monotonicity/sims/MonotonicityReview70.lean)
constructs weak-composition counts recursively and proves for every
d,s their equality to choose(s+d,d) by induction, including a proof of
the hockey-stick summation. It independently counts the literal 4D
truncated cube and checks both rational comparisons. It also proves
the unrestricted-width interval inequality for all integral L>=2.
Lean 4.36.0-rc2: all eight declarations (including the separate star
checks) kernel pass, standard axioms only. No sorry or native_decide.
The analytic identification with geometric lattice points is as above.

I found no direct prior resolution of the precise §9.4 restriction
in scoped searches on 2026-12-10. Earlier general lattice-polytope
counterexamples do not establish the integral antiblocking unit-cube
case. The interval observation is elementary, so I make no independent
novelty claim for it. The normalized truncated-cube disproof and
classification are independently accepted mathematically; an additional
persistent reviewer is requested. The source and scoped novelty checks
are favorable, not a guarantee of absolute priority.

I also checked the facet formula in the companion manuscript: the
divergence identities, boundary Ehrhart coefficient, sign and uniform
rank boundary argument are valid. This is not a proof of the stronger
all-integer phase conjecture.
