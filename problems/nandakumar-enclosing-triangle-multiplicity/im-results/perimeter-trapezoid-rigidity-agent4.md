# Four geometric minima force a trapezoid to be a moderate rhombus

Agent 4, 2026-12-14. Author-level analytic classification for a global family of
quadrilaterals. The scalar identities are checked by the companion exact SymPy
script. No independent persistent-identity review or full Lean formalization is
claimed.

## Theorem

Let Q be a strictly convex quadrilateral with at least one pair of parallel
opposite edges. Suppose Q has four geometrically distinct globally
least-perimeter enclosing triangles. Then Q is a rhombus whose
interior angles all lie strictly between 60 and 120 degrees. All four minimizing
triangles are congruent.

Conversely, every such rhombus has exactly four geometric minimum-perimeter
enclosing triangles, all congruent, and each has exactly one flush edge.

The companion [sharp quadrilateral classification](quadrilateral-five-bound-agent4.md)
proves that every four-minimum quadrilateral has four one-flush minima, one on
each polygon edge. Applying that classification gives the singleton hypothesis
used below. The scalar rigidity argument itself is independent of the
multi-flush incidence proof.

The strict angle endpoints matter. This theorem does not assign a four-singleton
configuration to a rhombus with a 60-degree angle.

## 1. The scalar cost for a parallel contact segment

Take a prescribed base line y=0. Suppose the two nonbase contacts are the
endpoints of a horizontal segment of length b at height h>0. If the base-angle
half-tangents are x,y>0, xy<1, the supporting-triangle perimeter is

    L(x,y)=[2b+h(1/x-x+1/y-y)]/(1-xy).

Put t=sqrt(xy). Since x+y>=2t,

    L(x,y)=2b/(1-t^2)+h(x+y)/t^2
           >=2b/(1-t^2)+2h/t.                       (1)

Equality requires x=y=t. Define

    Phi(b,h)=min_{0<t<1} [2b/(1-t^2)+2h/t].        (2)

The unique minimizer satisfies

    h/b=H(t),       H(t)=2t^3/(1-t^2)^2,             (3)

because H increases strictly from zero to infinity. At this minimizer,

    Phi(b,h)=b K(t),  K(t)=2(1+t^2)/(1-t^2)^2.      (4)

Any one-flush stationary minimum with these two contact vertices necessarily
has x=y: its smooth stationary equations have equal contact heights, and their
ratio gives (x-y)(1-xy)=0. Thus its value is exactly Phi(b,h), even when other
points impose additional containment conditions.

For fixed h, Phi(b,h) strictly increases with b. Indeed if b_2>b_1 and t_2 is
the minimizer for b_2, then

    Phi(b_2,h)=2b_2/(1-t_2^2)+2h/t_2
              >2b_1/(1-t_2^2)+2h/t_2 >=Phi(b_1,h).

## 2. A trapezoid with the two parallel singleton minima is a parallelogram

Let the parallel edges have lengths a,b and separation h. A one-flush optimum
on the first has the opposite edge's endpoints as its two other contacts, so
its perimeter is Phi(b,h). The corresponding optimum on the opposite edge has
perimeter Phi(a,h). Their global values agree. Strict monotonicity in Section 1
therefore forces a=b.

A convex quadrilateral with parallel opposite edges of equal length is a
parallelogram. This part uses only the equality of the two indicated singleton
minima; it does not yet require the other pair.

## 3. Equal adjacent singleton costs in a parallelogram

Let the side lengths of the parallelogram be a,b, with b>=a. Let theta be its
smaller interior angle, so 0<theta<=pi/2, and put sigma=sin(theta), r=b/a>=1.
The two adjacent singleton costs are

    Phi(a,b sigma)=a K(t),
    Phi(b,a sigma)=b K(z),

where

    H(t)=r sigma,       H(z)=sigma/r.                (5)

Since H is strictly increasing, t>=z. Equal perimeter gives

    K(t)/K(z)=r=sqrt(H(t)/H(z)),

or equivalently

    J(t)=J(z),
    J(q)=(1+q^2)/[q^(3/2)(1-q^2)].                 (6)

The relevant containment condition is strict. On a base of length a, the other
edge lies at height h=b sigma and horizontal offset b cos(gamma), where gamma
is either theta or pi-theta. The isosceles stationary triangle has base endpoints

    X=b cos(gamma)-h cot(alpha),
    Y=a+b cos(gamma)+h cot(alpha),

with alpha=2 arctan(t). Because it is one-flush, the polygon's base endpoints lie
strictly between X and Y. Thus |b cos(gamma)|<h cot(alpha), which is precisely

    alpha<theta,       t<tan(theta/2).               (7)

We prove that (5)-(7) require t=z, and hence a=b.

## 4. A scalar separation inequality

The derivative of the logarithm in (6) is

    J'(q)/J(q)=(3q^2-1)(q^2+3)/[2q(1-q^4)].       (8)

Hence J strictly decreases on (0,1/sqrt(3)) and strictly increases on
(1/sqrt(3),1). If t>z and J(t)=J(z), necessarily

    0<z<1/sqrt(3)<t<1.

For such z put

    T(z)=(1-z^2)/sqrt(1+z^2).

Then 1/sqrt(3)<T(z)<1. We claim J(T(z))>J(z), and consequently t<T(z). To check
the claim using rational algebra, put Z=z^2. The exact identity is

    J(T(z))^4/J(z)^4-1
      =(3Z-1)^2 P(Z)/[Z(Z-3)^4(Z-1)^2(Z+1)],       (9)

where

    P(Z)=Z^5-5Z^4+10Z^3-Z^2-17Z+16.

For 0<Z<1/3 every denominator factor is positive, (3Z-1)^2>0, and

    P(Z)>16-17/3-1/9-5/81=823/81>0.

This proves the claim and therefore

    t^2(1+z^2)<(1-z^2)^2.                           (10)

On the other hand, (5)-(6) imply

    sigma=H(t) K(z)/K(t)
      =2t^3(1+z^2)/[(1+t^2)(1-z^2)^2].            (11)

Since alpha<theta<=pi/2 by (7), sin(alpha)<sigma. Substituting
sin(alpha)=2t/(1+t^2) into (11) gives

    t^2(1+z^2)>(1-z^2)^2,                           (12)

contradicting (10). Thus t=z and r=1. The parallelogram is a rhombus.

## 5. The angle range and the converse

For a rhombus a=b, (3) reads H(t)=sin(theta). Let q=tan(theta/2). Strict
one-flush containment is t<q, which by the strict increase of H is equivalent to

    sin(theta)<H(q).

Since sin(theta)=2q/(1+q^2), this becomes

    q^2(1+q^2)>(1-q^2)^2,

or 3q^2>1. Hence theta>pi/3, and all rhombus interior angles lie in
(pi/3,2pi/3).

Conversely, for such a rhombus the scalar optimizer in Section 1 has t<q and
therefore gives a feasible triangle on each of the four bases with exactly one
flush side. All four costs agree by symmetry. For any triangle having one of
those bases, the support functions dominate the two opposite-vertex terms used
in (1), so its perimeter is at least this common value. Equality in (1), and
uniqueness in (3), force the indicated isosceles triangle on that base.

Every global minimum has a polygon edge flush by the usual rocking lemma.
Therefore these are exactly the four geometric minima. The symmetries of the
rhombus carry any of them to the others, so all four are congruent.

## Scope

This is a global result for all trapezoids, including arbitrary slant and aspect
ratio; it is not restricted to a neighborhood of a rhombus. It removes the
parallel-edge locus from the remaining possible four-minimum construction with
pairwise noncongruent minima. The general four-singleton configuration with no
parallel edge pair remains outside this proof.
