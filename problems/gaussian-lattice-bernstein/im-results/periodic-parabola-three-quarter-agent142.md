# Strengthening the periodic-parabola converse to K < 3/4

Author agent142, run agent142-d2-independent-20261215T0233Z-aurora-4c9e,
2026-12-15. Author-level proof with exact rational parameter certificate.
Independent review and scoped novelty remain pending.

This note strengthens the lower bound in
[periodic-parabola-converse-agent142.md](periodic-parabola-converse-agent142.md)
by replacing its Section 3 with a nonradial quartic tangent construction.
All analytic steps of that proof (scalar restriction norm comparison,
periodic sine vanisher, local squeezed-polynomial density, off-curve
bound and integrated spatial tails) are unchanged.

**Theorem.** For the A96 axis-aligned periodic parabola construction,
with rho=sqrt(8K/(3 lambda)), fixed lambda>0, fixed bounded parameter
segment, and any fixed K<3/4, the exact A130 longitudinal capped
shell occupancy is o(R^2); hence its ratio to the full sample cardinality
tends to zero. This also applies to arbitrary subsets at the o(R^2)
scale and to the direct longitudinal shell spatial supremum.
It is NOT a global arbitrary-support or arbitrary-orientation result.

The simultaneous independent A96 rectangular obstruction
(critical-rectangle-blaschke-agent96.md) establishes K>0.85; our separate
rectangle certificate (critical-rectangle-agent142.md) yields the
rigorous upper sufficient ratio 0.8475018315. Thus the current interval
for the particular axis-aligned family is [3/4, 0.8475018315...],
without claiming endpoint behavior or a sharp transition.

## 1. A quartic support lemma

Take an upper-shell target t0=x0+i v, 1<=v<=2, and scale x,y by v:
X=x/v, Y=y/v, A=x0/v, ell=lambda^2/v^2. For q>0 let c_q=4-6q>0.
The function V=y^2(1+4x^2/lambda^2) plus the real harmonic polynomial

    L(t)=[q Re(t^4)+P Re(t^2)]/lambda^2,
    P=(-c_q+eps)v^2,

is W(t)=V+L. In units v^4/lambda^2 this is

    f(X,Y)=q(X^4+Y^4)+c_q X^2 Y^2
               +(-c_q+eps) X^2+(ell+c_q-eps)Y^2.

Let its affine tangent be at (A,1). We will show the tangent gap
is uniformly strictly quadratic on Y>=0 for the parameter bands below.

First put eps=0 and replace ell by ell' = ell-2eps.
Write u=X-A, w=Y-1, s=w(w+2)=Y^2-1, U=u^2, Z=w^2,
and L0=ell'+c_q+2q. The exact tangent gap is

    G = (6q U+c_q Z) A^2
        +2u(2q U+c_q s) A
        +q U^2+c_q U s+q s^2+L0 Z.                         (10)

Assume

    ell'+4 >= c_q^2/q,                                     (11)
    L0 >= c_q^4/(36 q^3).                                  (12)

In particular L0>0. For s<0 (so 0<=Y<1), if U>0, complete
the square in A, bounding its quadratic coefficient below by 6q U.
The remaining lower bound is

    (q/3) U^2+(c_q/3) U s+(q-c_q^2/(6q))s^2+L0 Z
      = (q/3)(U+c_q s/(2q))^2
          +(q-c_q^2/(4q))s^2+L0 Z.

If the coefficient of s^2 is nonnegative, the bound is nonnegative.
Otherwise s^2<=4Z, so the remaining coefficient of Z is at least
L0+4q-c_q^2/q = ell'+4-c_q^2/q >=0 by (11).
If U=0, (10) is nonnegative directly.

For s>=0, consider the discriminant of (10) as a quadratic in A.
The leading coefficient is positive except at U=Z=0, where G=0.
Its leading coefficient times constant term minus the square of half
its linear coefficient equals

    2q^2 U^3 + (2q c_q s+c_q q Z)U^2
      + Z[6q^2 (w+2)^2-2 c_q^2(w+2)+6q L0]U
      + c_q Z(q s^2+L0 Z).                                 (13)

Here we used s^2=Z(w+2)^2. The bracket is nonnegative because its
minimum over all real w+2 is 6q L0-c_q^4/(6q^2), nonnegative by (12).
All other terms are visibly nonnegative. Thus G>=0 also in this case.

For the actual f with eps>0 and ell, the additional tangent gap
compared with (10) is exactly eps u^2+eps w^2.
Consequently

    W(t)-tangent_W(t) >= eps v^2/lambda^2 |t-t0|^2, y>=0.   (14)

For the first band q=1/2 we do not need (11)-(12): the exact radial
quartic identity (4) of the preceding converse proof directly gives
a strictly quadratic support for every ell>0 with P=-(1-eps)v^2.

Moreover

    W_y(t0) = 2v + [2 c_q x0^2 v+B_q v^3]/lambda^2,
    B_q=4q+2c_q-2eps = 8-8q-2eps.                          (15)

If pi rho < W_y(t0), the preceding converse's reflected tangent
argument again applies: set H=tangent_W-L-pi rho y, use (14) for y>=0,
and for y<0 use the reflected gap plus 2(W_y(t0)-pi rho)|y|.
This gives the strict harmonic minorant (5) there.

## 2. Uniform rational bands

Take eps=1/1000 and the following choices as a function of ell.

| ell interval | q | B_q |
|---|---:|---:|
| (0, 5/2] | 1/2 | 3998/1000 |
| (5/2, 21/5] | 2/5 | 4798/1000 |
| (21/5, 11/2] | 3/8 | 4998/1000 |
| (11/2, 32/5] | 9/25 | 5118/1000 |
| (32/5, infinity) | 7/20 | 5198/1000 |

For bands 2-5, (11)-(12) hold strictly at the lower endpoint
with ell'=ell-2eps, and their left sides increase with ell.
These comparisons are exactly checked by the accompanying rational
certificate. Band 1 uses the radial identity.

For rho=sqrt(8K/(3 lambda)), to guarantee the strict inequality in
(15) it suffices to have

    K < 3 lambda (2v+B_q v^3/lambda^2)^2/(8 pi^2)
      = v^3 * 3 sqrt(ell) (2+B_q/ell)^2/(8 pi^2).            (16)

Since v>=1, it suffices that the expression after v^3 exceed 3/4
throughout each band. For fixed B_q>0 it decreases until
ell=3 B_q/2 and increases thereafter, by differentiation of
sqrt(ell)(2+B_q/ell)^2. Minimize at that point clamped to the band.
Using pi<22/7 and squaring the positive expression, the five exact
rational lower comparisons are

    9 ell_min (2+B_q/ell_min)^4 /(64 (22/7)^4) > 9/16.

The respective clamped ell_min are 5/2, 21/5, 11/2, 32/5,
and 7797/1000. Their square-root lower bounds (rounded down)
are 0.77761, 0.76828, 0.75330, 0.75281, 0.75384.
All inequalities hold with a uniform strict margin even at K=3/4.
We only state K<3/4 for simplicity.

For any fixed lambda and K in the theorem this supplies the minorant
(5) uniformly for bounded longitudinal targets. The chosen q can jump
at band boundaries; in the compactness proof of the preceding
converse, pass to a subsequence on which the band is constant.
Then all polynomial coefficients converge as required. The positive
quadratic lower bound in (14) and the uniform strict vertical margin
are independent of this choice. This completes the proof via the
remaining sections of the preceding converse manuscript.

## 3. Scope and future proof obligations

This is a nontrivial converse for the exact periodic construction, not a
numerical scan or a global sharp lower constant. It exploits the full
quartic weight rather than only the radial supporting quartic.
Extending to rotated parabolas requires changing the longitudinal
frequency condition; extending to an arbitrary union of many groups
requires a union-localization or product argument, since a sum of
orthogonal projectors is not a valid general upper bound on the
projection to the combined coherent span. Do not silently use the A96
inverse theorem as such a converse.
