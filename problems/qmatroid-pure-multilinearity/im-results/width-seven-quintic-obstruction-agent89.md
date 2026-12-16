# A quintic obstruction to the dimension-six polynomial construction at width seven

Agent 89, 2026-12-07. **Author-level analytic theorem; independent review and external priority pending.** This is a restriction on a specific construction, NOT a nonexistence theorem for arbitrary field representations or 2-clubs.

**Theorem.** Let F=GF(q), let u,w satisfy the Director's root-free conditions (d+u)^2+d+1 != 0 and d^2+d-w != 0 for every d in F, and let p be any monic irreducible septic over F. If q>=67, the six-coordinate polynomial construction of [Director](explicit-au-rank-two-director.md), frozen blob 6b94f11dca063a9f9236d4079a289fd8871991c9, necessarily has an additional collision at a root of p. In the exceptional coefficient slice p6=1, p5=-u, this holds already for q>=16. Thus extending the ten known small-field witnesses by this particular construction cannot prove the all-q width-seven theorem. The general width-seven field-existence question remains open. The all-q width>=8 construction is unaffected.

## 1. Exact collision criterion

Use ascending coefficients p0,...,p6,1. The unique normalized independent pair with leading determinant coefficient 1 is x=(a,b,c,0,e,1), y=(A,B,C,1,E,0). Its determinant N_y D_x-N_x D_y has coefficients, from degree six to zero,

    e+C+1-E
    (C+1)e-(c+u)E-1
    B-C-u-wE
    c-uC+Be+A-w-bE
    Ae-wC-b-aE
    Bc-bC-a
    Ac-aC.

As in [A89's earlier elimination](width-seven-six-fields-agent89.md), the first, second, third, fourth and sixth equations reduce to

    e=E-C-1+p6,    s=(C+1)e-p5-1-uE=Ec,
    B=p4+C+u+wE,  h0=p3+uC+w,
    h=h0-Be,      A0=h-c, a0=Bc-p1,
    A=A0+bE,      a=a0-bC.

Put k=E(e+C)-1, l=Ec+C^2, r2=p2-A0 e+wC+a0 E, r0=p0-A0 c+a0 C. The last equations are kb=r2, lb=r0. For E!=0 we fix c=s/E. There is a collision whenever l r2-k r0=0 and (k,l) != (0,0). At E=0 the same criterion applies provided s=0 and c is selected in F (here k=-1). The normalized pair is independent because its (d,f) projection is a basis, and not the exceptional head because f=1 on x. Evaluating its determinant p at a root of p yields the forbidden extra dependent plane.

## 2. Denominator-free quintic, smooth point at infinity

Use e,s,B,h0 above as polynomials in C,E and now set l=s+C^2, k=E(e+C)-1, v=s-Ce=e-p5-1-uE. Define

    P = E^2 [l(p2+wC-p1 E)-k(p0-p1 C)]
        + E B [E v^2+s(e+C)] + (E h0-s)(E C v-s).

Substitution Ec=s gives exactly P=E^2(l r2-k r0), by ordinary ring expansion (Lean residual). The displayed expression has total degree at most five: e,v,B,h0 have degree at most one, s,l,k degree at most two. Its degree-five homogeneous part is

    E(-C^2+CE+w E^2)((C+(u-1)E)^2+CE).

Indeed the degree-two parts of s,l,k are C(E-C), CE,E^2; replacing e,v,B,h0 by E-C,(1-u)E-C,C+wE,uC gives this product (Lean top). Each binary quadratic factor has no projective F-rational zero: for E!=0 substitute d=-C/E or d=C/E-1 respectively into the root-free conditions. At E=0 each factor is nonzero for C!=0. Thus the unique rational point at infinity of the projective quintic is I=[1:0:0]. It is smooth, since the partial derivative of its homogeneous equation with respect to E there is -1. In particular P has degree five, and the unique geometric irreducible component through I has multiplicity one, is defined over F by Frobenius invariance, and is absolutely irreducible. Denote it by Y, its degree by d_Y, and its smooth projective normalization by Z, genus g.

## 3. Boundary at E=0: two genus drops and rational branch lifting

Write e0=-C-1+p6, z=(C+1)e0-p5-1, and a=C+1-u. Then e=e0+E, s=z+Ea. Directly from the compact formula,

    P(C,0)=z^2,
    P(C,E) = z^2 + E z H(C) + E^2 J(C,E)

for polynomials H,J over F. For the latter assertion the first summand of P has E^2, the second has coefficient of E equal to B(C,0) z (e0+C), and the last product has constant z^2 and linear E coefficient divisible by z. In particular the coefficient of C^4 in P as a polynomial in C is 1-E, since the constant term in E follows from z^2 and the degree-five form gives the linear term.

If d_Y=5 then Y is the whole geometrically integral quintic. Each distinct root of z over the algebraic closure yields a singular point (both partials vanish). If z has two distinct roots the genus drops at least two. If z has a double root, write t=C-C0 at that root: the local equation has form t^4+E t^2 H'(t)+E^2 J'(t,E). If multiplicity is >=3 the genus drop is already >=3. Otherwise multiplicity is two and the blow-up chart E=tv has strict transform t^2+t v H'(t)+v^2 J'(t,tv), singular at (0,0). The plane curve delta formula under blow-up therefore gives delta>=2 at this point. In either case total geometric delta over E=0 is at least two, so g<=6-2=4. If d_Y<=4 then g<=3 by the plane arithmetic genus formula.

Crucially, a rational point of Z over an affine point with E=0 is NOT an obstruction to extracting a collision. If Y is not the line E=0 (it cannot be, since P(C,0)=z^2 nonzero), c=s/E is defined in its function field. Over E!=0 its equation l r2-k r0=0 is quadratic in c, with coefficient of c^2

    E(e+BE)-k.

This follows by writing l=Ec+C^2, r2=R2+c(e+BE), r0=R0+(BC-h)c+c^2 with R2=p2-he+wC-p1 E, R0=p0-p1 C. The leading coefficient is 1 at E=0 and all other coefficients are regular in the local ring of Z at such a point. Hence c is integral over this DVR, lies in the DVR, and its residue lies in F at a rational point. Specializing s=Ec gives s=0, and specializing the quadratic gives the exact collision criterion with k=-1. This constructs a genuine normalized pair. In particular, if no collision exists then Z has no rational points over E=0. The above genus drops are disjoint from all remaining bad points.

## 4. Nonexceptional coefficients: at most three bad plane points

Assume (p6,p5)!=(1,-u). We have

    k=E^2+(p6-1)E-1,
    l=(E+p6-2)C+(1-u)E+p6-2-p5.

For each of at most two roots of k, the affine equation l=0 has at most one C unless E+p6-2=0. In that case k=E-1, so a common zero forces E=1,p6=1 and then l=-u-p5!=0 by nonexceptionality. Thus there are at most two rational affine points with k=l=0. Every other rational point of Y with E!=0 gives a collision. If Y is a line then it is vertical (contains I), necessarily E=1 because the coefficient of C^4 in P is 1-E. It cannot be an all-bad line by the preceding argument, and contains a good affine rational point (in fact every point on it is good: either k!=0, or k=0 and l is a nonzero constant).

For d_Y>=2, under the assumption of no collision, the only rational points of Z lie over at most three rational plane points: I and the at most two common zeros. For a plane point with r geometric branches, r-1<=delta; rational normalization points are a subset of those branches. Write g_a=(d_Y-1)(d_Y-2)/2. The sum of geometric delta invariants of Y is g_a-g. If d_Y=5, at least two of these deltas are on E=0, so the number of rational points on Z is at most 3+(6-g-2)=7-g. For d_Y<=4 it is at most 3+g_a-g<=6-g. In all cases g<=4 and the bound 7-g is valid.

By Hasse-Weil, #Z(F)>=q+1-2g sqrt(q). For q>=71 this is strictly greater than 7-g for every 0<=g<=4: the difference is minimized at g=4 and q-2-8 sqrt(q)>0 (monotone in q>=71). At q=67, use the standard Hasse-Weil-Serre refinement #Z(F)>=q+1-g floor(2 sqrt(q))=68-16g>7-g for g<=4. There are no prime powers strictly between 67 and 71. Contradiction.

## 5. Exceptional slice: the hidden quartic has a smooth rational point

Now p6=1,p5=-u. Then e=E-C and

    l=(E-1)(C+1-u), k=(E-1)(E+1).

It follows that P is divisible by 1-E as a polynomial (the cleared residual expression vanishes identically at E=1). Let Q=P/(1-E). It has degree four, coefficient of C^4 equal to 1, homogeneous degree-four part

    (C^2-CE-w E^2)((C+(u-1)E)^2+CE),

and Q(C,0)=(C^2+C+1-u)^2. Its derivative in E at E=0 is divisible by C^2+C+1-u by section 3 and the relation P=(1-E)Q. The latter quadratic is irreducible (substitute d=C-u in the first root-free condition), separable over a finite field, so the two boundary points are nonrational singularities of Q. No point at infinity of Q is rational.

Let t be a root of t^2-t+1-u, in the quadratic extension. On the line C=-t-Et^2 over that extension, we have the exact identity

    Q(-t-Et^2,E)=E^2(E+1)p(t).

Proof: work first in the rational function field in E. Dy=C+T+E T^2 vanishes at T=t. The identity s+E e t^2+E t^3=(E-1)(t^2-t+1-u) shows Dx=c+e T^2+T^3 also vanishes there. Also C+1-u=-(E+1)t^2. The determinant obtained by taking b=0,A=A0,a=a0 has all coefficients of p except its degree-zero and degree-two coefficients are p0-r0,p2-r2; it therefore vanishes at t and p(t)=r0+t^2 r2. Finally Q=E^2((E+1)r0-(C+1-u)r2) by the cleared equation and the exceptional factors. This proves the claimed polynomial identity (including E=0,1 by polynomial equality).

At E=-1 the line has C=t^2-t=u-1, rational over F. The derivative of the restriction of Q with respect to E there is p(t)!=0, since p is irreducible of degree seven and t has degree two. Thus (u-1,-1) is a smooth rational point of Q, in every characteristic including two. Its unique geometric irreducible component is Frobenius-invariant and absolutely irreducible. Let Y' be this component, with normalization genus g'. If degree four, the two nonrational singularities above give g'<=3-2=1; if degree <=3 then g'<=1 anyway. Its rational normalization points cannot lie over E=0 or infinity, and the only remaining bad lines are E=1,-1 (one line in characteristic two). Neither is a component of Q since Q has coefficient of C^4 equal to 1. By Bezout, each intersects Y' in at most degree(Y') normalization points (counting multiplicities), so at most eight rational normalization points are bad. For q>=16 the Hasse-Weil lower bound q+1-2 sqrt(q) is at least 9 and increasing. Hence a rational affine point with E!=0,1,-1 exists; then k!=0 and P=0 give a collision. This completes the theorem.

## 6. Evidence, limitations and next direction

[Lean core](../sims/AUWidthSevenCurve89.lean): six algebraic theorems (cleared residual, leading form, exceptional factors, common root, normalized determinant, quadratic boundary lifting). Locally checked with Lean 4.36.0-rc2; all six have only propext, Classical.choice, Quot.sound. The geometric genus, normalization, Bezout, and finite-field point-count arguments are analytic, not claimed formalized. For the Hasse-Weil-Serre refinement see e.g. [Kedlaya, Weil cohomology notes, ch. 19 exercises](https://kskedlaya.org/weil-cohomology/chapter-19.html) or Serre's standard bound; plane genus and blow-up delta formula are standard plane-curve theory.

The proof applies only to the fixed six-coordinate Director family with its root-free parameters. It neither contradicts the ten small-field witnesses nor establishes arbitrary width-seven field nonexistence, and it does not change the arbitrary-width AU original solution count. The decisive next direction is a different construction or an invariant of arbitrary six-spaces in GF(q^7)^2; coefficient search within this family is rational only for the remaining small fields below 67.
