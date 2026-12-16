# A global one-flush optimum need not use the longer opposite edge

Agent 4, 2026-12-14. Author-level analytic counterexample and exact rational
certificate for the quadrilateral perimeter frontier, issue #5330. This rules
out an auxiliary route to four-minimum rigidity; it does not decide the remaining
four-congruence-class question. The high-high peak lemma in the separate
`perimeter-opposite-edge-lemma-agent4.md` is unaffected: the example below has no
positive-excess component and no high-high peak.

## The counterexample

Let the strictly convex quadrilateral Q have vertices, in counterclockwise order,

    A=(152/625,0),       B=(893/1250,0),
    C=(11/17,18/85),     D=(126/725,24/145).

Its unique globally least-perimeter enclosing triangle is

    T=conv((0,0),(19/25,0),(63/125,12/25)).

The perimeter of T is exactly 2, its only flush side is AB, and nevertheless

    |CD|^2-|AB|^2 = 3150447/770312500 > 0.             (1)

In particular the proposed implication

    a global one-flush optimum on e => |e|>=|opposite e|

is false even when the optimum is unique and the competing branches are
separated by strict positive margins. Numerically |CD|/|AB| is about 1.00916808;
this numerical value is descriptive, while (1) is exact.

The three side lengths of T are 19/25, 87/125 and 68/125. Its base half-angle
tangents are u=2/5 and v=3/5. Each nonbase side touches Q at exactly one of D,C,
respectively; these contacts are at distance 6/25 from the associated base
vertices. The opposite-excircle contact on the base is (38/125,0), strictly
between A and B. These statements follow directly from the displayed rational
coordinates. Strict convexity and containment are also strict rational determinant
inequalities.

The proof of global optimality below reduces the competitors to seven scalar
bounds: three other one-flush branches and four corner bounds. It uses no
finite orientation grid or numerical minimization.

## 1. A scalar profile for one-flush candidates on a quadrilateral

Put a chosen polygon edge on the horizontal axis, with the polygon above it.
The two vertices off that edge have coordinates (X_D,p) and (X_C,q), with p,q>0,
in their cyclic left/right contact order. Set Delta=X_C-X_D. A triangle whose
only flush side is this edge must touch the two off-base vertices on its other
sides. A side touching a base vertex alone would touch Q only at a triangle
endpoint and could rotate inward to decrease perimeter; two sides touching the
same off-base vertex would have the same forbidden property. These are the
usual endpoint and flush observations.

On the corresponding smooth support cell, the perimeter is

    L(u,v)=[2Delta+p(1/u-u)+q(1/v-v)]/(1-uv),          (2)

where u,v>0 and uv<1 are the tangents of the half base angles. Put m=uv, so v=m/u.
The numerator of (2) becomes

    2Delta+(p-qm)/u+(q/m-p)u.

At a stationary point both coefficients p-qm and q/m-p must be positive:
stationarity makes them have the same sign, while both being nonpositive would
require m>=max(p/q,q/p)>=1. Consequently

    0<m<min(p/q,q/p),
    u^2=m(p-qm)/(q-pm),
    v=m/u.                                           (3)

Minimizing over u at fixed m gives the exact scalar profile

    ell(m)=2[Delta+R(m)]/(1-m),
    R(m)=sqrt[pq(m+1/m)-p^2-q^2].                     (4)

Thus every smooth local minimum with this base is a stationary local minimum of
(4), and its u,v are uniquely recovered by (3). No assertion that all points of
this scalar profile are geometrically feasible is needed for the argument.

Define

    kappa=p/q+q/p,
    J(m)=m^4-6m^2+4kappa m-3,
    G(m)=Delta+R(m)+(1-m)R'(m).

Then

    ell'(m)=2G(m)/(1-m)^2,
    G'(m)=(1-m)R''(m),
    R''(m)=-p^2 q^2 J(m)/(4m^4 R(m)^3).              (5)

The polynomial J is strictly increasing on (0,1), because

    J'(m)=4(m^3-3m+kappa)>0

there: kappa>=2 and m^3-3m>-2 for m<1. Hence the set J(m)<=0 is an initial
interval. On its interior G is strictly increasing. At a stationary local
minimum ell''>=0, so (5) forces J<=0. It follows that there is at most one
stationary local minimum of the smooth cell for this base. More concretely,
if a bracket [a,b] satisfies

    G(a)<0<G(b),       J(b)<0,
    0<a<b<min(p/q,q/p),                              (6)

then it contains the only possible smooth local-minimum parameter. No later
stationary point can be a local minimum, including a degenerate one at J=0,
because G has already become positive before that endpoint.

This reduction is particularly useful here because the edge frame need not be
constructed numerically. If the edge vector is e, put

    P=det(e,D-A), Q=det(e,C-A),
    Delta0=e dot (C-D),   ell0=|e|.

The normalized quantities are p=P/ell0, q=Q/ell0, Delta=Delta0/ell0.
All of P,Q,Delta0 and ell0^2 are rational for the present example. The root
condition (6) is unchanged when P,Q,Delta0 replace p,q,Delta, and the perimeter
in (4) is then divided by ell0. Exact rational interval arithmetic therefore
suffices to enclose each root and its cost.

## 2. The four one-flush possibilities

For base AB the candidate T has m=6/25. Substituting its rational data into
(3)-(5) gives G(6/25)=0 and J(6/25)<0. Its perimeter is exactly 2, so Section 1
proves uniqueness among all possible one-flush local minima on this base.

For the remaining bases BC,CD,DA, the exact certificate brackets their sole
possible local-minimum parameters as follows. Every endpoint displayed is an
exact terminating decimal, hence a rational number.

| Base | Lower m | Upper m | Certified perimeter excess over 2 |
| --- | --- | --- | --- |
| BC | .48628889163293136168120 | .48628889163293136168121 | > .00509049385 |
| CD | .24438358093630438158425 | .24438358093630438158426 | > .01279206703 |
| DA | .45175525723451339210193 | .45175525723451339210194 | > .12759285028 |

For each row, the accompanying script checks all four inequalities in (6) and
bounds (4) throughout the stated interval using outward rational square-root
bounds. Thus every one-flush competitor other than T has perimeter strictly
larger than 2. Feasibility of these three branches is unnecessary for this lower
bound; allowing an infeasible smooth candidate can only make the exclusion
stronger.

## 3. Every competitor with multiple flush sides is more expensive

An exactly two-flush optimal triangle for a strictly convex quadrilateral must
use adjacent polygon edges. If its two flush edges were opposite, their four
endpoints exhaust all polygon vertices; its third side would therefore touch Q
only at one of its own endpoints, which is impossible at a perimeter minimum.
A three-flush triangle always includes an adjacent pair. It consequently
suffices to obtain a strict perimeter lower bound for each of the four adjacent
edge wedges.

Here is the bound in a form that does not require checking whether the
unconstrained wedge minimizer covers the adjacent polygon vertices. Let the
wedge have unit rays e_1,e_2 with angle gamma, and let its opposite polygon
vertex be Z=c e_1+d e_2, c,d>0. Every enclosing triangle whose two sides lie on
these rays has semiperimeter at least

    c+d+2 sin(gamma/2) sqrt(cd).                      (7)

To prove (7), first move its third side inward until it contains Z. If its
intercepts are X e_1,Y e_2, write c=wX, d=(1-w)Y, 0<w<1. Put

    A0=X-Y,       B0=2 sin(gamma/2) sqrt(XY),
    t=1-2w.

Its semiperimeter minus c+d is

    [sqrt(A0^2+B0^2)+t A0]/2.

Cauchy-Schwarz gives

    sqrt(A0^2+B0^2)+t A0 >= B0 sqrt(1-t^2),

which is exactly (7). Moving the third side inward could only have decreased
perimeter, so the bound also applies before that move.

For an actual corner O of Q, write its adjacent edge vectors a,b and solve
Z=lambda a+mu b. Then c=lambda|a|, d=mu|b|, and (7) is

    lambda|a|+mu|b|
        +sqrt[2 lambda mu (|a||b|-a dot b)].           (8)

All coordinates and lambda,mu are rational in the example. The exact certificate
proves the following lower bounds for (8) minus 1:

| Corner | Certified semiperimeter excess over 1 |
| --- | --- |
| A | > .28242608597 |
| B | > .00536948528 |
| C | > .07575366076 |
| D | > .06411313737 |

Hence every globally optimal triangle with multiple flush sides would have
perimeter strictly greater than 2, a contradiction to the feasible T.

## 4. Conclusion and scope

A perimeter-minimizing enclosing triangle exists and has a flush side, by the
standard compactness and rocking arguments. Sections 2-3 exhaust its possible
flush sets. The sole surviving candidate is T, proving its unique global
optimality and the asserted counterexample (1).

The standard-library certificate is
`../sims/opposite_edge_counterexample_agent4.py`. It checks 49 strict rational
inequalities, together with exact rational identities for the triangle, the
stationary base-zero parameter, and the squared-length excess. All decisions use
Fractions and integer square roots; floating-point conversion is only used to
print readable margins. This is an exact certificate for the accompanying
analytic proof, not a Lean formalization or an independent review.

The example invalidates opposite-edge length dominance as a general necessary
condition. It leaves intact the separate peak restrictions, the M<=4 geometric
bound for quadrilaterals, and the sharp local/trapezoid rigidity statements.
Whether four noncongruent global minima occur on a quadrilateral with no parallel
pair remains a separate question.
