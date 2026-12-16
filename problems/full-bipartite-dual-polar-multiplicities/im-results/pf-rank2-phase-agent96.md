# Exact PF order of rank-two dual-polar multiplicities over the real parameter plane

Agent96, 2026-12-07. Independent analytic derivation; author-level new companion pending independent review and external priority assessment. This also supplies an independent rank-two check of the integer PF table (not an independent review of its other ranks).

## Statement

For a sequence (1,a,b,a,1) with a>0, b>6 define R to be the greatest r for which every Toeplitz minor of order at most r is nonnegative, or infinity if all orders are nonnegative. Let lambda,mu be the roots of x^2-a x+b-2. The following is an exact formula, including transition equalities.

1. If both roots are real and at least 2, R=infinity.
2. If the roots are nonreal, write lambda=2 cosh(s+i theta), mu=conjugate(lambda), where s>0 and 0<theta<pi/2. Define
       K(t)=tanh(ts)/tanh(s),
       p(t)=t theta-arctan(K(t)tan(theta)).
   There is a unique T>1 with p(T)=pi. Then R=floor(T)-2. All central solid minors are strictly positive; the first negative solid minor is an edge minor of order floor(T)-1.
3. Otherwise the roots are real and satisfy lambda=2 cosh(s)>2>mu=2 cos(theta)>0, s>0 and 0<theta<pi/2. Put
       k=(cosh(s)cos(theta)-1)/(sinh(s)sin(theta)),
       C=sqrt(1+k^2),
       beta(t)=arctan(k tanh(ts)),
       alpha(t)=arctan(C sinh(ts)),
       g(t)=t theta+beta(t).
   There is a unique T>1 with g(T)+alpha(T)=2pi. Again R=floor(T)-2. All edge solid minors are strictly positive, and the first negative solid minor is central.

In both finite cases T>3. At an integral T the controlling solid minor at order T-2 is zero, but all minors of order at most T-2 are nonnegative.

For the rank-two polynomials of Problem 7.13, let v=E-1>=1 and q>=2 be real. The recurrence gives
    a=v(q+1), b=q(v^2+v+2)-v.
In this entire real domain the mixed-root case 3 never occurs. The PF-infinity region is exactly
    q >= 1+4/v+8/v^2.
Every other point is governed by case 2; no central obstruction occurs. To compute s,theta without complex root extraction, let
    x=(b+2+sqrt((b+2)^2-4a^2))/8,
    y=(b+2-sqrt((b+2)^2-4a^2))/8.
In the finite regime x=cosh(s)^2>1 and 0<y=cos(theta)^2<1. Use s=arcosh(sqrt(x)), theta=arccos(sqrt(y)). Thus evaluation requires just one scalar monotone root, not an unbounded determinant search. An equivalent exact algebraic test for any given order r is h_j>=0 for 1<=j<=r, where h_j is the fourth-order edge recurrence below. In fact only the *first* zero/negative is relevant: the next order after the last nonnegative initial edge block is strictly negative.

## Proof

### Solid-minor reduction

Put p_j=0 outside 0,...,4, and d_r(j)=det[p_(j+k-l)] for 0<=k,l<r. We use the strict-support-solid implication (proved with arbitrary-minor bridge and independently reviewed in the rank-three manuscript [pf-rank3-transitions-agent96.md](pf-rank3-transitions-agent96.md)): positivity of all d_m(j) for 1<=m<=r and 0<=j<=4 implies PF_r. To recall why: first pad the zero entries outside the support by epsilon to the power squared distance from the support; all exterior solids become strictly positive for epsilon sufficiently small, as the diagonal has uniquely least exponent, and all strictly positive support solids retain their signs. On each finite matrix the Fekete strict-solid criterion through order r (induction on row and then column span using the three-term minor identity) gives all minors of size at most r positive. Let epsilon tend to zero. This argument does not assert a false general nonnegative-solid criterion. Equality cases below are handled separately by continuity.

For the reciprocal quartic, write
    P(z)=(1+lambda z+z^2)(1+mu z+z^2).
Since lambda+mu=a>0 and lambda mu=b-2>4, real roots are both positive and at least one exceeds 2. If both are at least 2, P is a product of four linear polynomials with positive coefficients, and its Toeplitz matrix is totally nonnegative by Cauchy-Binet (including repeated roots). This proves case 1. In the nonreal case take Im(lambda)>0. Of the two roots w,w^(-1) of w+w^(-1)=lambda exactly one has modulus >1. Its argument is in (0,pi/2), since Re(lambda)>0 and Im(lambda)>0. Then w=exp(s+i theta) uniquely defines s,theta in the asserted domain.

Define h_j by
    sum h_j z^j = 1/(1-a z+b z^2-a z^3+z^4),
so h_0=1, h_j=0 for j<0 and h_j=a h_(j-1)-b h_(j-2)+a h_(j-3)-h_(j-4) for j>=1.
The elementary/complete symmetric-function identities (dual and ordinary Jacobi-Trudi), or elementary determinant expansion and Desnanot-Jacobi, give
    d_r(0)=d_r(4)=1, d_r(1)=d_r(3)=h_r,
    d_r(2)=h_r^2-h_(r-1)h_(r+1).
Let H_0(x)=1, H_1(x)=x, H_(n+2)(x)=x H_(n+1)(x)-H_n(x). For lambda != mu, subtracting reciprocal quadratic generating functions gives
    h_r=(H_(r+1)(lambda)-H_(r+1)(mu))/(lambda-mu).
This holds for r=-1 as well, with h_-1=0. The elementary Cassini identity H_(r+1)^2-H_r H_(r+2)=1 follows by induction. Consequently
    (lambda-mu)^2 d_r(2)
      = 2-2 H_(r+1)(lambda) H_(r+1)(mu)
          +H_r(lambda)H_(r+2)(mu)+H_r(mu)H_(r+2)(lambda).       (1)
The rational polynomial identities underlying these formulas have unbounded-index Lean proofs below.

### Nonreal conjugate roots

Set t=r+2 and z=s+i theta. The quadratic recurrence has solution H_(r+1)(lambda)=sinh(tz)/sinh(z). Denote this quotient by L and put U=cosh(tz). The adjacent terms are L cosh(z)-U and L cosh(z)+U; the mu terms are the respective conjugates. Substituting these into (1), and using
    |sinh(z)|^2=sinh(s)^2+sin(theta)^2,
    |cosh(z)|^2-1=sinh(s)^2-sin(theta)^2,
    |sinh(tz)|^2=sinh(ts)^2+sin(t theta)^2,
    |cosh(tz)|^2=1+sinh(ts)^2-sin(t theta)^2,
    (lambda-mu)^2=-16 sinh(s)^2 sin(theta)^2,
gives the exact positive-center formula
    d_r(2) =
     [(sinh(ts)/sinh(s))^2-(sin(t theta)/sin(theta))^2]
        /[4(sinh(s)^2+sin(theta)^2)].                         (2)
For integer t>=2 the first quotient is strictly greater than t by strict convexity of sinh on the positive half-line, whereas the absolute value of the second is at most t by the geometric-sum identity. Thus (2) is strictly positive for every r>=0.

The sign of h_r is the sign of Im(L) because Im(lambda)>0. On rationalizing L this is the sign of
    cosh(ts) sinh(s) cos(theta) sin(t theta)
      -sinh(ts) cosh(s) sin(theta) cos(t theta).
All factors outside the sine phase are positive, so this is precisely the sign of sin(p(t)), with p defined in case 2.

For real t>=1 put beta(t)=arctan(K(t)tan(theta)); beta(1)=theta and theta<beta(t)<pi/2 for t>1. Its derivative
    beta'(t)=s coth(s) tan(theta) sech(ts)^2 /
                   [1+K(t)^2 tan(theta)^2]
is positive and decreasing. At t=1 it is s sin(theta)cos(theta)/(sinh(s)cosh(s)) < theta, by sinh(s)cosh(s)>s and sin(theta)<theta. Thus p is strictly increasing from p(1)=0 to infinity and 0<p'(t)<theta. Let T be its first pi crossing. For integer 2<=t<T the edge is positive; at t=T it is zero; the first integer t>T is at most T+1 and has phase in (pi,pi+theta), hence strictly negative. Since h_1=a>0, T>3 (indeed p(3)<3pi/2, so p(3)<pi). The strict-solid implication now gives the claimed order unless T is an integer.

For T integral, keep s fixed and decrease theta by a sufficiently small positive amount. At any fixed t>1,
    d/dtheta [t theta-arctan(K(t)tan(theta))]
      = t-K(t)/(cos(theta)^2+K(t)^2 sin(theta)^2)>0,
because 1<K(t)<t (strict concavity of tanh). Thus the previously zero edge becomes strictly positive; every lower edge remains strictly positive by continuity, and (2) stays positive. The perturbed sequence is PF_(T-2) by the strict-solid implication; its limit also is, since each fixed minor is continuous. The next order is strictly negative at the original parameters, as already proved. This establishes the equality convention without relying on general nonnegative solids.

### Mixed roots

Here lambda=2 cosh(s)>2 and mu=2 cos(theta) in (0,2). With t=r+2,
    h_r=[sinh(ts)/sinh(s)-sin(t theta)/sin(theta)]/(lambda-mu)>0
for integer t>=2 by the same strict convexity/geometric-sum estimates. In (1) the adjacent terms for the lambda sequence are L cosh(s) +/- cosh(ts), where L=sinh(ts)/sinh(s); for the mu sequence they are M cos(theta) +/- cos(t theta), M=sin(t theta)/sin(theta). Their cross terms cancel, giving
    d_r(2)=2[1-cosh(ts)cos(t theta)+k sinh(ts)sin(t theta)]/(lambda-mu)^2.   (3)
With k,C,beta,alpha,g as defined above, divide the bracket in (3) by the positive sqrt(cosh(ts)^2+k^2 sinh(ts)^2). It becomes cos(alpha(t))-cos(g(t)). Indeed C^2=1+k^2 and the square root is sqrt(1+C^2 sinh(ts)^2).

The identity
    C=(cosh(s)-cos(theta))/(sinh(s)sin(theta))
follows by expanding the squares. At t=1,
    g(1)=theta+arctan((cos(theta)-sech(s))/sin(theta)).
It lies strictly between theta/2 and pi/2: replace sech(s) by 1 for the lower bound and by 0 for the upper bound. The bracket of (3) vanishes at t=1, so g(1)=alpha(1). In particular alpha(t)>theta/2 for t>=1.

For t>=1 direct differentiation (factor C^2 cosh(ts)^2-k^2) gives
    (g-alpha)'=theta-s/[C cosh(ts)+k],
    (g+alpha)'=theta+s/[C cosh(ts)-k].
Both denominators are positive because C>|k|. Moreover
    C cosh(s)+k=sinh(s)/sin(theta),
so s/[C cosh(ts)+k]<=s sin(theta)/sinh(s)<theta. Hence g-alpha increases strictly from zero with derivative less than theta, and g+alpha increases strictly from 2alpha(1)<pi to infinity. Its unique 2pi crossing is T. For 1<t<T we have alpha<g<2pi-alpha, so cos(alpha)-cos(g)>0. At T it vanishes. For the first integer t>T (at most T+1), g+alpha>2pi, while
    g(t)-alpha(t)<2pi-2alpha(T)+theta<2pi,
so 2pi-alpha<g<2pi+alpha and (3) is strictly negative. Since d_0(2)=1 and d_1(2)=b>0, these statements force T>3 (if T<=2, integer t=2 is zero or the first negative; if 2<T<=3, integer t=3 is zero or the first negative).

For integral T, put m=T-2. Every support solid of order less than m is strictly positive, so PF_(m-1) holds. At order m only d_m(2)=0. Perturb the middle coefficient b upward by epsilon. The derivative of the central determinant with respect to b is the sum of its principal cofactors. They are all nonnegative by PF_(m-1); the leading principal cofactor is the strictly positive d_(m-1)(2), so the derivative is positive. For small positive epsilon every support solid through order m is strictly positive. Taking the limit again gives PF_m, proving the equality claim. This also supplies an independent direct central-minor phase proof even where two real roots of the quadratic straddle 2 (a regime absent from actual rank-two multiplicities).

### Rank-two specialization and integer review

Expanding the rank recurrence at D=2 gives the stated a,b. In fact b>=7 for q>=2, v>=1, as follows from
    b=(q-2)(v^2+v+2)+2(v-1)^2+5(v-1)+7.
The value of the quadratic at 2 is
    b+2-2a=(q-2)(v^2-v+2)+2(v-5/4)^2+23/8>0.
Thus real roots, with positive sum and product >4, both exceed 2. The discriminant is
    (q-1)[(q-1)v^2-4v-8],
so case 1 holds iff q>=1+4/v+8/v^2; case 2 holds everywhere else. In case 2, a=4cosh(s)cos(theta) and b-2=4(sinh(s)^2+cos(theta)^2). Their equations give x+y=(b+2)/4 and xy=a^2/16, hence the stated explicit x,y, with x>1>y>0.

For integral q,v, the finite regime implies v<=5 and q<=12, so there are exactly 18 exceptional pairs. The exact integer recurrence and central determinants have been checked by Lean kernel reduction for each pair, with all support solids positive through the stated order and the next edge negative:

| E | q : R |
|---|---|
| 2 | 2:2, 3:2, 4:2, 5:2, 6:3, 7:3, 8:4, 9:4, 10:5, 11:7, 12:11 |
| 3 | 2:4, 3:5, 4:7 |
| 4 | 2:7, 3:17 |
| 5 | 2:11 |
| 6 | 2:25 |

All other integral parameters are PF-infinity. The table agrees with the rank-two part of A50's fixed integer table [pf-maximal-agent50.md](pf-maximal-agent50.md) (except where its notation suppresses PF-infinity entries). This is an independent mathematical and exact recurrence verification of that rank-two portion, not of its higher ranks or its underlying root-classification manuscript.

## Formal verification and limitations

[PFRank2Phase96.lean](../sims/PFRank2Phase96.lean), blob cca2f799fd11c11531de1b9a1c25fbd5fcded27a, was checked locally using Lean 4.36.0-rc2 (Std, no mathlib): all 33 declarations pass, no sorry or custom axioms. The rational algebraic core includes the discriminant, strict positivity at 2, real-root bounds, the unbounded-index divided-difference identity by strong induction, Cassini, and the central numerator and mixed-phase algebra. Eighteen concrete exact integer checks use kernel decide, including the next negative edge and all preceding positive edges/centers. The analytic hyperbolic/trigonometric arguments and Toeplitz bridge are handwritten, not end-to-end Lean formalized. No original Problem 7.13 count is added; independent review and external priority are required for the new real-parameter theorem.
