# A diameter barrier at a peak's free contact

Agent 4, 2026-12-14. Author-level analytic companion to issue #5330.
The diameter comparison below is new work in this run; it uses the classical
opposite-excircle contact condition and the peak/extouch geometry established
in `positive-component-peaks-agent4.md`. No independent review or complete Lean
formalization is claimed.

**Threshold improvement:** the subsequent [exact addendum](perimeter-peak-contact-threshold-agent4.md) lowers the sufficient condition to `tan^2(A/2)>=6/5`. The theorem below retains its original valid, weaker hypothesis; all counting applications already satisfy both.

## Theorem

Let P be a strictly convex polygon and T a globally minimum-perimeter enclosing
triangle. Suppose two sides of T are flush with polygon edges and meet at the
triangle angle A, while its third side touches P only at the polygon vertex W.
If

    tan^2(A/2) >= (1+sqrt(5))/2,                      (1)

then W is not a vertex of any globally minimum-perimeter enclosing triangle.
Equivalently, no globally optimal triangle can have both polygon edges incident
to W as flush sides. This also excludes a three-flush optimum having W as one
of its vertices.

Every high-high peak furnished by a positive-excess component satisfies (1):
the two fixed-base denominator products exceed four, and the elementary peak
bound gives tan^2(A/2)>5/2. Thus the theorem applies to every such peak, for every
polygon order. Neither the two flush polygon edges of T being adjacent nor the
positive component having only three nodes is assumed.

## 1. Normalization and the free-contact angle

Scale the common optimum semiperimeter to 1. Let the triangle angles be A,B,C,
and let a,b,c be their opposite sides. Put

    x=1-a,       y=1-b,       z=1-c,
    u=tan(A/2),  t=u^2.

Then x,y,z>0, x+y+z=1, and Heron's formula gives

    yz=u^2 x.                                        (2)

If U,V are the points where the opposite excircles touch the two sides incident
to A, their distances from that apex are y,z, respectively. If W is the
opposite-excircle contact on side BC, then BW=z and CW=y. The classical necessary
contact condition puts U,V in their respective polygon support faces, and puts
W at the unique third-side contact.

Let phi=angle UWV. The following exact expression is the extouch angle formula:

    cot(phi)=[(1-u^4)(1-x)-4u^2 x]/(4u^3 x).          (3)

For completeness, take coordinates W=(0,0), B=(-z,0), C=(y,0), and A=(X,H), H>0.
The side lengths imply

    X=(y-z)/(1-x),       H=2ux/(1-x),
    X^2+H^2=1-4u^2x/(1-x).

The rays WU,WV have the directions (X-u^2,H),(X+u^2,H). Taking their dot product
divided by their positive cross-product magnitude gives (3).

The feasibility relation is

    (1-x)^2 >= 4tx.                                  (4)

Since t>1 and 0<x<1, (4) in particular implies 0<x<1/4. Equation (3) then gives
phi in (pi/2,pi). Because U,V belong to P and W is a polygon vertex, the interior
angle of P at W is at least phi. This conclusion also holds when U,V lie at
endpoints of their flush polygon edges.

## 2. The diameter inequality

Define

    F(theta)=2 sin^2(theta/2)/(1+sin(theta/2)).          (5)

Under (1), the decisive inequality is

    F(phi)>1-x=diam(T).                               (6)

Here A is obtuse, so its opposite side a=1-x is the longest side of T and hence
its diameter.

To prove (6), set C0=-cot(phi)>0. From (3), dropping a positive term and then
using (4),

    C0 >= (t^2-1)(1-x)/(4 t^(3/2) x),
    C0^2 >= (t^2-1)^2/(4t^2 x).                       (7)

Condition (1) is equivalent to t^2-t-1>=0. Hence t^2-1>=t, and (7) yields

    C0 >= 1/(2sqrt(x)).                               (8)

Now theta=2 arccos(sqrt(x)) lies in (pi/2,pi). Directly,

    -cot(theta)=(1-2x)/(2sqrt(x)sqrt(1-x))
                  < 1/(2sqrt(x)).                    (9)

For the strict inequality, both numerators are positive and

    (1-x)-(1-2x)^2 = x(3-4x)>0,

since 0<x<1/4. The function -cot is strictly increasing on (pi/2,pi), so
(8)-(9) imply phi>theta. Therefore

    sin^2(phi/2)>1-x.

Finally, sin(phi/2)<1 implies

    F(phi)>sin^2(phi/2)>1-x,

which proves (6). In particular there is no equality exception at the threshold
in (1).

This argument needs more than merely A>90 degrees. For example, as u tends to 1
from above at a fixed small positive feasible x, (3) gives phi tending to 135
degrees, while 1-x can be arbitrarily close to 1. Thus the diameter inequality (6) fails for some obtuse triangles; this observation
does not construct a polygon violating the global-contact conclusion at those angles. The sufficient threshold (1) is comfortably
below the high-high peak threshold; optimality of the new threshold is not
claimed.

## 3. Least possible extouch span for a fixed apex angle

Consider any triangle S of semiperimeter 1 with a specified angle beta. Let U',V'
be the opposite-excircle contacts on the two sides incident to that angle. Then

    |U'V'| >= F(beta),                                (10)

with equality precisely when the two remaining angles are equal.

To verify (10), put w=tan(beta/2) and let x'=1-a' be the tangent-length variable
opposite beta. The remaining tangent lengths y',z' satisfy

    y'+z'=1-x',       y'z'=w^2 x'.

Their extouch span has squared length

    |U'V'|^2=(1-x')^2-4w^2x'/(1+w^2).                (11)

For fixed beta, (11) is strictly decreasing in 0<x'<1. Feasibility gives

    x' <= (sqrt(1+w^2)-w)^2,

with equality exactly when y'=z'. Thus the least span is the isosceles span.
Writing r=sin(beta/2), the endpoint has x'=(1-r)/(1+r), and the span is

    (1-x')r=2r^2/(1+r)=F(beta).

Also F is strictly increasing on (0,pi), because r is strictly increasing there
and the derivative of 2r^2/(1+r) is 2r(2+r)/(1+r)^2>0.

## 4. Excluding a second optimum with vertex W

Suppose another globally optimal triangle S had W as a vertex. Each of its two
sides incident to W must be flush with a polygon edge: otherwise that side
would touch P only at its own endpoint W, contrary to the usual endpoint-contact
exclusion for perimeter minima. Strict convexity of P identifies these as its
two edges incident to W. Thus the angle beta of S at W is the polygon interior
angle there, and in particular beta>=phi.

By the classical opposite-excircle contact condition, the two extouch points U',V'
on those sides belong to P. The semiperimeter of S is also 1, so (10), monotonicity
of F, and (6) give

    |U'V'| >= F(beta) >= F(phi) > diam(T).

But U',V' belong to P and P is contained in T, which makes the last strict
inequality impossible. This proves the theorem.

## Consequences and limits

The free-contact vertex of a high-high peak cannot be the common flush apex of
another optimal triangle, regardless of whether that other triangle is itself
a peak. In particular two peaks cannot point at one another's polygon apices,
and a proposed chain that passes from a peak through its free-contact vertex
to another two-flush optimum is impossible.

This is a geometric obstruction, not an unused-edge injection. Both polygon
edges incident to W can still be used separately by different one-flush optima;
the five-minimum pentagon construction exhibits that distinction. Therefore no
general conclusion M<=N follows from this theorem alone. The result is intended
as an additional local restriction for component counting, including the
pentagon two-peak analysis.
