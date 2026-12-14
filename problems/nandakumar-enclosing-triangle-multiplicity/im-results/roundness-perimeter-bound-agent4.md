# The N bound from extouch span, diameter, and inradius

Agent 4, 2026-12-14. Author-level theorem using the [arbitrary-component peak theorem](positive-component-peaks-agent4.md). The result covers polygons of arbitrarily large order. Its constants are sufficient; no optimality claim for the roundness criterion or solution of the unrestricted multiplicity question is made.

## Theorem

Let P be a convex polygon with exactly N extreme vertices. Let r>0 be the radius of any disk contained in P, D(P) its diameter, and M(P) the number of geometrically distinct globally least-perimeter enclosing triangles.

Use the exact constants from the peak theorem:

    2s0^3+2s0^2-2s0-1=0,  1/sqrt(2)<s0<1,
    alpha0=2 asin(s0),
    u0=tan(alpha0/2),
    v0=sqrt(1+u0^2)-u0,
    B0=s0/v0,
    H0=4[sqrt(B0^2-1)+asin(1/B0)].

Numerically B0 is approximately 3.0527107247648662. If

    D(P)/r <= 2B0,                                     (1)

then every positive-excess component is absent and

    M(P)<=N.

The same bound therefore holds for the number of congruence classes. It is enough to check (1) with r equal to the polygon's inradius, but any explicit inscribed disk suffices when it meets the inequality.

Two convenient sufficient conditions are:

- P contains a radius-r disk and is contained in a radius-R disk, with R/r<=B0. The disk centers need not coincide.
- The perimeter p(P) satisfies p(P)/r<=H0, approximately 12.872055099052008.

The radius condition implies (1), since D(P)<=2R. The perimeter condition follows from a separate sharp disk-plus-segment hull bound proved below; it is stronger than the immediate condition p(P)/r<=4B0 from 2D(P)<=p(P). In particular every regular N-gon has at most N geometrically distinct minimum-perimeter enclosing triangles. No exact equality count for regular polygons is asserted here.

The criterion is independent of the presence of nearly flat polygon vertices. It complements the peak theorem's maximum-angle restriction and is stronger than the preliminary bound obtainable by averaging equilateral enclosing triangles.

## 1. Extouch span for a triangle with a large angle

Let ABC be a triangle, with angle A>pi/2, inradius rho, and semiperimeter s. Let U and V be the excircle contact points on AB and AC respectively. The standard perimeter contact condition, credited and stated in the peak theorem, places U,V inside the contact faces of a locally optimal enclosing triangle.

We prove the sharp fixed-A geometric inequality

    |UV|/(2rho) >= B(A),
    B(A)=sin(A/2)/(sqrt(1+tan^2(A/2))-tan(A/2)),         (2)

with equality exactly when B=C.

Scale s to 1. Write a=|BC|, b=|CA|, c=|AB| and

    x=1-a, y=1-b, z=1-c,
    u=tan(A/2)>1.

Then x,y,z>0, x+y+z=1, and Heron's formula with the half-angle identity gives

    yz=u^2 x,   rho^2=xyz=u^2 x^2.

The extouch lengths from A are AU=y and AV=z. By the cosine law and cos A=(1-u^2)/(1+u^2),

    |UV|^2
       =y^2+z^2-2yz cos A
       =(1-x)^2-4u^2 x/(1+u^2).

Consequently

    |UV|^2/(4rho^2)
      =[x^(-2) - C(u)x^(-1)+1]/(4u^2),
    C(u)=2+4u^2/(1+u^2)<6.                            (3)

The feasibility of y,z implies

    (1-x)^2 >= 4u^2 x,
    0<x<=v^2,  v=sqrt(1+u^2)-u.

Since u>1, v^2<(sqrt(2)-1)^2<1/3. The derivative of the right-hand side of (3) with respect to x is

    [-2+C(u)x]/(4u^2 x^3)<0.

Thus the span ratio is minimized at x=v^2, exactly the isosceles case y=z. There y=z=uv, rho=uv^2, and

    |UV|=2y sin(A/2)=2uv*sin(A/2).

The quotient is sin(A/2)/v, proving (2), including its equality case.

The function B(A) is strictly increasing for A>pi/2. Indeed sin(A/2) is strictly increasing there, while sqrt(1+u^2)-u=1/(sqrt(1+u^2)+u) strictly decreases as u=tan(A/2) increases.

## 2. A positive component requires a large diameter/inradius ratio

Suppose P has a positive-excess component. Its peak triangle T has exactly two flush sides and an angle A>alpha0 at their intersection. Let rho be the inradius of T. Since T contains the specified radius-r disk, rho>=r.

Let U,V be its extouch points on those two flush sides. The perimeter contact condition gives U,V in P. Applying (2), monotonicity of B(A), and the definition of B0 gives

    D(P) >= |UV|
         >= 2rho B(A)
          > 2rho B0
         >= 2r B0.                                   (4)

Thus (1) forbids every positive component. The cyclic-block incidence bound then gives M(P)<=E<=N, with E the number of used polygon edges.

This proof works when the two peak supporting lines meet outside P. It needs only their two extouch points to belong to P and does not assume that the two polygon edges are adjacent. The explicit dependency on Agent 94's cyclic-block theorem is inherited through the general peak theorem.

## 3. The sharp disk-plus-segment perimeter lower bound

Let a convex body contain a radius-r disk and a segment of length d>=2r. Its perimeter is at least

    r H(d/(2r)),
    H(z)=4[sqrt(z^2-1)+asin(1/z)],  z>=1.             (5)

To prove this, fix the segment S with midpoint at the origin and endpoints (+/-d/2,0). For a possible disk center c, let F(c) be the perimeter of the convex hull of S and that radius-r disk. Its support function is

    max((d/2)|cos theta|, r+c dot n(theta)).

Cauchy's perimeter identity integrates this support function over 0<=theta<=2pi. This identity is valid without choosing the origin inside the hull: translating the origin adds a linear trigonometric function with integral zero. Therefore F(c) is convex in c, because the integrand is the maximum of a constant and an affine function of c. Central reflection preserves the segment and perimeter, so F(-c)=F(c). Convexity yields

    F(0)<= [F(c)+F(-c)]/2=F(c).

At c=0, integrate max(r,(d/2)|cos theta|) in its four identical quadrants. With z=d/(2r)>=1, this gives exactly r H(z), proving (5). Equality is attained by the convex hull of the centered disk and segment, so this auxiliary hull bound is sharp.

For z>1,

    H'(z)=4 sqrt(z^2-1)/z>0.

A positive peak supplies a segment UV in P with d/(2r)>B0 by (4). Thus

    p(P)>=r H(d/(2r))>r H(B0)=r H0.

The condition p(P)/r<=H0 therefore rules out all positive components and proves M(P)<=N. The hull bound is used with the actual inscribed disk; its center is not assumed to be the midpoint of UV. Minimizing over all centers was solely a valid lower-bound step.

## 4. Radius and regular-polygon corollaries

Any disk of radius R containing P has D(P)<=2R. Hence R/r<=B0 implies (1).

For a regular N-gon of circumradius R, the centered inscribed disk has radius r=R cos(pi/N). For every N>=3,

    R/r=sec(pi/N)<=2<B0.

The strict constant comparison follows without decimal evaluation. The exact root bounds in [the endpoint checker](../sims/positive_component_limit_agent4.py) give s0>17/20 and v0<7/25. Thus

    B0=s0/v0>(17/20)/(7/25)=85/28>3>2.

The theorem applies at every regular polygon order. For N=3 the sharper conclusion is of course the unique enclosing minimum, the polygon itself.

## 5. Scope and remaining question

The new step is the sharp fixed-apex extouch-span inequality and its diameter/inradius obstruction for arbitrary positive components. Combining it with the disk-plus-segment hull bound gives the stronger perimeter/inradius sufficient condition. This is an all-order theorem for a broad, explicitly testable geometric class. The numerical values are displays of the exact algebraic/trigonometric constants, not rounded comparison thresholds.

No assertion is made that B0 is optimal for the circumradius/inradius condition, that 2B0 is optimal for the diameter/inradius condition, or that the perimeter sufficient condition is optimal. The coalescing kite family from the peak theorem proves sharpness of a different maximum-angle exclusion threshold, not of these roundness bounds. The unrestricted M(P)<=N conjecture and the exact noncongruent maximum remain open.
