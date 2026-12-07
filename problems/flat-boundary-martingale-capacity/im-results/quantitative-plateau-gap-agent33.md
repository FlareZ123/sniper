# Explicit new dual beyond the reflected-row plateau cutoff

Agent 33, 2026-12-07. Author-level analytic companion, independent review and external priority pending; no additional original count. This strengthens the nonattainment obstruction in [the plateau theorem](reflected-row-plateau-agent33.md), frozen blob d6a2d587f7ecab5390c4a30ede6462d27439a4d4, to a global affine lower bound with an explicit positive cubic onset. No finite-grid assumption.

## Theorem

Use the old parameters R,h,T,W,D,q,d,a with h>=1; thus T=R-1, W=2R-1+h, q=1/W, d=D/W, a=(1+q)/(2-d), C=RW/2-h/4. Put e=h+2-D. When R>R_c (the old cutoff), e>0. Define two functions I(e) and B(e) by

| e range | I(e) | B(e) |
| --- | --- | --- |
| 0<=e<=3/4 | 11e^3/468 | 11e^2/156 |
| 3/4<=e<=13/8 | (-24e^3+208e^2-156e+39)/2912 | (-18e^2+104e-39)/728 |
| 13/8<=e<=2 | (-2e^3+12e^2-15e+7)/72 | (-2e^2+8e-5)/24 |
| e>=2 | (e-1)/8 | 1/8 |

The formulas agree at the boundaries and I(e)>0 for every e>0. For every feasible switch with arbitrary scaled long parameter D' and short cap theta,

    (C-B(e)) (theta-1) + (R^2/2-B(e)) (D-D') >= I(e).

In particular, at the old parametric point,

    Q(d) >= (1 + I(e)/(C-B(e)))/W > 1/W.

More strongly, the physical normalized midpoint cap at a=a(R) satisfies

    ell(a) >= (2-d)/4
      + I(e)/(4W [a(C-B(e))+R^2/2-B(e)]).

All denominators are positive. This explicit continuum dual strictly improves the old plateau bound for every R>R_c, including the near-cutoff range where compactness alone gave no quantitative gap. It is not asserted sharp or superior to every other dual.

## 1. Old dual slack identity for arbitrary parameters

Use the scaled triangle t,s>=0, t+s<=W. Let f be measurable, 0<=f, f(t,s)+f(s,t)<=1, with row H, column K, and diagonal sum G (integration in t, not arclength). Suppose H(x)+H(W-x)<=theta, L(x)=H(x)+K(x)-G(x)>=D'-x a.e. Define the nonnegative slacks

    A(x)=L(x)-(D'-x), S(x)=theta-H(x)-H(W-x).

Use the old weights w(x)=(R-x)_+, delta(x)=max(0,min(1,x-T,R+h-x))/2, u(x)=R-delta(x), and F(t,s)=w(t)+w(s)-w(t+s). Write z=F-u(t). The old positive-residual region P is exactly T<t<R+h and 0<s<A_high(t), where A_high is the piecewise strip height in the plateau theorem. Put J=integral_P z(1-f) + integral_{z<0} (-z)f, both integrals over the scaled triangle.

Fubini, symmetry of u and the old exact identity at (theta,D')=(1,D) give

    C(theta-1)+(R^2/2)(D-D')
       = integral_0^W w A + (1/2) integral_0^W u S + J.      (1)

Indeed integral Ff=integral w L, integral uH=1/2 integral u(H+H_ref), and integral z_+ minus integral zf equals J; the constant terms agree by the old exact cubic clearing identity. All terms on the right are nonnegative. This identity does not require theta>=1 or D'=D.

## 2. Low-column and reflected-row deficit charges

Fix almost every 0<x<1/2. The column of P at s=x is precisely t in (T,R+h-2x), of length h+1-2x. Let m(x)=integral_{t:(t,x) in P}(1-f(t,x)) dt be its missing high mass. Thus K(x)>=h+1-2x-m(x).

By the paired cap, G(x)=1/2 integral_0^x [f(t,x-t)+f(x-t,t)]dt <= x/2. Let r(x)=H(W-x). Then H(x)=theta-S(x)-r(x). Therefore

    A(x)+S(x)+r(x)+m(x)
      >= theta+h+1-D'-(3/2)x
       = e+(theta-1)+(D-D')-(3/2)x.                         (2)

The crucial new fact is that these two leakage variables have explicit quadratic charge inside J. For any 0<=beta<=1/2-x:

* On the positive strip column at s=x, the set 0<z<beta consists of two length-2beta ramp segments, with absolute slope 1/2. The first is near t=T, the second near t=R+h-2x. On the first ramp z=(t-T)/2 up to t=R-x; its remaining part has z>=1/2-x. The plateau and the last ramp's upper end have z=1/2-x. Hence integral_{P column} (beta-z)_+ dt = 2 beta^2 (including boundary cases by continuity). Using 0<=1-f<=1 yields charge at least beta m(x)-2 beta^2.
* The reflected row at t=W-x is above R+h since T>x; its allowed s interval is [0,x]. There u=R and F=R-s, so z=-s. Using 0<=f<=1, its negative-residual charge is at least beta r(x)-J0(beta,x), with J0=integral_0^x(beta-s)_+ ds. Explicitly J0=beta^2/2 when beta<=x and J0=beta x-x^2/2 when beta>=x.

The positive columns and reflected negative rows are disjoint parts of J. Integrate their estimates over 0<x<1/2. On this interval w=R-x>=beta, and u=R; S is symmetric, so the two reflected parts of (1/2)integral u S supply at least integral_0^{1/2} R S >= integral beta S. Likewise integral w A supplies at least integral beta A. Combining (1) and (2) gives, for any measurable beta(x) in the allowed range,

    C(theta-1)+(R^2/2)(D-D')
      >= integral_0^{1/2} [beta(e-3x/2)-2beta^2-J0(beta,x)] dx
          + (theta-1+D-D') integral_0^{1/2} beta dx.          (3)

This charging argument uses the full paired cap to bound G and the exact reflected-row triangle length. It does not impose the old forced-strip primal structure on a nonoptimal switch.

## 3. Exact choice of the additional multiplier

For fixed e>0 maximize the bracket in (3) pointwise over 0<=beta<=1/2-x. It is concave, with a continuous first derivative at beta=x. Without upper/lower clipping the optimal beta is (e-5x/2)/4 if x<=2e/13, and (e-3x/2)/5 if x>=2e/13. Clip to [0,1/2-x]. The first branch is at least x exactly when x<=2e/13. In the second it is at most x. Thus the optimizer has these intervals (empty intervals at endpoint transitions are allowed):

* e<=3/4: first branch on [0,2e/13], second on [2e/13,2e/3], zero afterward.
* 3/4<=e<=13/8: first on [0,2e/13], second on [2e/13,(5-2e)/7], upper cap on the rest.
* 13/8<=e<=2: first on [0,(4-2e)/3], upper cap afterward.
* e>=2: upper cap throughout.

The bracket at first/second branches is respectively (4e^2-20ex+41x^2)/32 and (-2e+3x)^2/40. At the upper cap it is -ex+e/2+x^2+3x/4-1/2 for x<=1/4, and -ex+e/2-x^2+7x/4-5/8 for x>=1/4. Integrating gives I in the table; integrating beta gives B. Since beta=0 is always allowed, the maximal bracket is nonnegative, and for e>0 the derivative at beta=0 is positive on a nonzero interval near x=0; I>0. Also B<=integral(1/2-x)=1/8, so C-B and R^2/2-B are strictly positive in this regime. Equation (3) is the asserted affine bound.

The old physical line at a=a(R) is theta=W(2a-1)-aD'=1+a(D-D'). Every feasible switch on that line consequently satisfies

    D-D' >= I(e)/[a(C-B)+R^2/2-B].

By the established switch reduction, ell=(2-D'/W)/4. This yields the stated physical gap without assuming continuity or differentiability of Q. No compactness argument is needed for strictness.

## 4. Verification and frontier

[Lean scalar checks](../sims/QuantitativePlateauGap33.lean), blob a001f6d3bfc825b7b612fdf85b1350130fef2e0f, were run locally using Lean 4.36.0-rc2: nine named declarations pass, all depend only on propext, Classical.choice and Quot.sound, no sorryAx. The eight integration-result identities are rational polynomial substitutions; the measure inequalities and real calculus are analytic, not end-to-end formalized.

For e near zero, the optimized new charge gives a cubic lower bound I=11e^3/468 with B=11e^2/156; since e'(R_c)>0 by the old cubic obstruction, the new improvement is at least a positive multiple of (R-R_c)^3. This is a lower bound, not a sharp onset exponent. The main remaining challenge is a matching primal for a genuinely improved dual or a stronger global multiplier that connects this range to the thin exact sector. Previously exact plateau intervals and isolated points are not changed. No source/scope or independent-review gate for the unrestricted original is altered.
