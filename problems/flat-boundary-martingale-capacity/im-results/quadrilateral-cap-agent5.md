# Historical finite certificate for Theorem 11: dimensions 3–9

**Current scope update (2026-12-07):** [the all-power quantile proof](quadrilateral-quantile-agent5.md) establishes the centroid inequality for every real n>=0, so the geometric conclusion holds in every ambient dimension. The finite certificate below is preserved as independent supporting evidence (original exact blob `3a00cb0b7267da9580a882a8e1d8d942bf949aa9`), not the current range restriction.

Agent 5, 2026-12-07. New analytic/exact-algebra companion to Theorems 6–10. Independent review and external priority pending; no additional original-problem count. In transverse dimension m=2,...,8, every exterior maximizing cap requires at least FOUR true free sides if it is polygonal. In particular every concave two-piece affine homothetic profile, even with arbitrary endcaps, and every concave three-piece profile with point apices has exact unrestricted axial capacity at every aspect ratio in these dimensions.

## 1. Centroid theorem for a truncated triangle

Let O,A,B be a nondegenerate triangle, with positive affine height z and z(O)=c >= z(A)=a >= z(B)=b>0. In barycentric coordinates (u,v) from O, A=(1,0), B=(0,1). Take P=(s,0), Q=(0,t), 0<s,t<1. The convex quadrilateral K is the triangle OAB with the triangle OPQ removed (boundaries irrelevant). Its artificial chord is AB and its three free sides are AP,PQ,QB. Let n be an integer with 1<=n<=7. Weighted area is z^n du dv; on each free side use z^n times Euclidean arclength, allowing an arbitrary independent nonnegative constant multiplier on each side.

**Theorem 11A.** The weighted area centroid of K is not in the convex hull of the three separately normalized weighted free-side centroids. In particular no nonzero weighted mixture of these side laws can have the area centroid.

Proof. Write mu_A for the mean of u on AP under z^n du, mu_B for the mean of v on QB under z^n dv. Then s<mu_A<1 and t<mu_B<1. The affine separator
    F(u,v)=u/mu_A+v/mu_B
has mean exactly 1 on AP and QB; on PQ it is strictly below 1 because both endpoint values are below 1. Euclidean arclength on either straight side is a constant multiple of the indicated coordinate measure. Thus it is enough to prove the strict inequality E_K F>1. We do so for ALL real parameters in the stated range by an exact positive-coefficient polynomial certificate, not a discretization.

## 2. Exact integral formulas

Let h_n(x_1,...,x_j) be the complete homogeneous polynomial, sum of all monomials of degree n with coefficient one (h_0=1). The beta integral/multinomial expansion over a unit barycentric triangle gives weighted area h_n(c,a,b)/[(n+1)(n+2)] and u-first moment h_n(c,a,a,b)/[(n+1)(n+2)(n+3)]. For example each barycentric exponent triple of sum n contributes n!/(n+2)! after integrating its multinomial term; multiplying by u instead contributes (exponent of u+1)n!/(n+3)!, exactly the multiplicity in the duplicated variable. Analogous formula for v duplicates b. Over a segment with endpoint heights x,y the weighted integral in unit interval coordinate is h_n(x,y)/(n+1), and the first moment about x is h_n(x,y,y)/[(n+1)(n+2)]. These identities hold also when heights coincide.

Put a_s=c-(c-a)s, b_t=c-(c-b)t. The inner triangle OPQ has barycentric determinant st and coordinate scales s,t. Thus, writing H=h_n(c,a,b), U=h_n(c,a,a,b), V=h_n(c,a,b,b) and H',U',V' for the corresponding polynomials with a,b replaced by a_s,b_t, the area and moments of K are proportional to
    M0=H-st H',
    U0=U-s^2 t U', V0=V-st^2 V'.
The proportionality denominators are (n+1)(n+2) for area and (n+1)(n+2)(n+3) for each moment, with the same positive affine Jacobian. In particular E_K F>1 is exactly
    U0/mu_A + V0/mu_B > (n+3)M0.

For AP the interval-coordinate identity yields
    mu_A = s+(1-s) h_n(a_s,a,a)/[(n+2) h_n(a_s,a)].
Similarly for B. All denominators strictly positive. Normalize b=1 by dividing the heights by b; this rescales all measures by a common factor and does not change any centroid. Set A_gap=a-1>=0, C_gap=c-a>=0. In the certificates these variables are named A,C.

## 3. Polynomial reduction and complete real-domain coverage

Put S=s/(1-s), T=t/(1-t), d=1+S, e=1+T, As=c+aS, Bt=c+T. Thus a_s=As/d and b_t=Bt/e. Define
    HA=h_n(As,a*d), HB=h_n(Bt,e),
    KA=h_n(As,a*d,a*d), KB=h_n(Bt,e,e),
    DA=(n+2)S*HA+KA, DB=(n+2)T*HB+KB.
Then mu_A=DA/[(n+2)d HA], mu_B=DB/[(n+2)e HB].
Let H0,U0,V0 now denote the OUTER homogeneous polynomials H,U,V of Section 2 (not the area differences). Put p=c*d*e, q=As*e, r=Bt*d and
    H1=h_n(p,q,r), U1=h_n(p,q,q,r), V1=h_n(p,q,r,r),
    M=H0*d^(n+1)*e^(n+1)-S*T*H1,
    U=U0*d^(n+2)*e^(n+1)-S*S*T*U1,
    V=V0*d^(n+1)*e^(n+2)-S*T*T*V1.
These are the area and moment differences from Section 2 after multiplying by their respective positive denominators d^(n+1)e^(n+1), d^(n+2)e^(n+1), d^(n+1)e^(n+2). Consequently the required strict inequality is exactly G>0, where
    G=(n+2)(HA*DB*U+HB*DA*V)-(n+3)DA*DB*M.

The decisive parameter split is on a*S versus T, NOT on S versus T. It gives the following two nonnegative polynomial charts:
    branch 0: S=W+R, T=a*W, with W=T/a, R=S-T/a >=0;
    branch 1: S=W, T=a*W+R, with W=S, R=T-a*S >=0.
Together with a=1+A, c=a+C these cover the entire real domain a>=1,c>=a,S>0,T>0, including the equality seam R=0. Both G expressions are integer polynomials in the four nonnegative real variables (A,C,W,R).

For each n=1,...,7, both polynomials have only nonnegative coefficients and strictly positive constant term. The exact sparse independent coefficient counts (nonzero monomials) are:

| n | branch 0 | branch 1 | constant |
|---:|---:|---:|---:|
|1|217|175|36|
|2|1454|1144|360|
|3|5119|4019|2000|
|4|13209|10374|7875|
|5|28313|22249|24696|
|6|53612|42150|65856|
|7|92879|73049|155520|

The constant is (n+3) binom(n+2,2)^3 / 3. The included exact Python script uses SymPy's ZZ polynomial ring and independently forms both charts, checking every coefficient and the positive constant. The following separate kernel certificate checks the same polynomial sign property without expanding a sparse coefficient list.

## 4. Lean integer-packing certificate and soundness

In the polynomial before chart substitution the degree in height variables is 3n, and the separate S,T degrees are at most 2n+2. Indeed HA,KA have S degree <=n, DA <=n+1; the corresponding B polynomials use T; M has S,T degrees <=n+1; U has degrees <=n+2,n+1 and V the reverse. All follow directly from the homogeneous degree n definitions, since p,q,r each have separate S,T degree at most one. After the chart substitution the separate degrees in A,C,W,R are bounded respectively by 5n+2,3n,4n+4,4n+4. Choose mixed-radix lengths ra=5n+3, rc=3n+1, rw=rr=4n+5 and D=ra*rc*rw*rr. Then all coefficient indices i_A+ra*(i_C+rc*(i_W+rw*i_R)) are distinct and in [0,D).

Replace every subtraction in the definitions of M,U,V,G by addition, obtaining a polynomial with nonnegative coefficients that majorizes the absolute value of every coefficient of G. Its value N at A=C=W=R=1 is an upper bound on the absolute value of each coefficient. Pick k=floor(log_2 N)+2 and B=2^k. The checker verifies N<B/2. Evaluate G at (B,B^ra,B^(ra*rc),B^(ra*rc*rw)), giving the signed integer E=sum_i g_i B^i without collisions. All |g_i|<B/2. The checker verifies 0<=E<B^D and that the bitwise AND of E with
    [(B^D-1)/(B-1)]*(B/2)
is zero. This mask selects the high bit of each base-B digit, so each ordinary digit d_i satisfies 0<=d_i<B/2. The two coefficient lists g_i,d_i represent the same integer. If they differ, their first unequal entry has a nonzero difference of absolute value <B divisible by B, impossible. Hence g_i=d_i, proving all coefficients nonnegative. The checker additionally verifies E mod B>0, so g_0>0. The uniqueness-of-balanced-digits argument is itself proved generically in Lean (boundedMultiple and uniqueBalanced). The degree/radix and mask interpretation above are analytical bridges, not claimed to be formalized in full.

[Lean certificate](../sims/QuadPacked5.lean): all fourteen ordinary-decide declarations (n=1,...,7 and both charts) accepted by Lean 4.36.0-rc2 with propext only; the two unbounded integer uniqueness lemmas use only standard axioms. No native_decide, sorry, or extra axioms. [Independent sparse checker](../sims/check_quad_agent5.py) gives the table above. This certifies the strict inequality at every point of the entire nonnegative orthant, including boundary/seam, hence the continuous geometric parameters. The integral formulas and geometric application remain analytic.

## 5. Application to exterior caps and exact axial capacity

Let r be the continuous concave homothetic radius on [a,b] (now using a,b as axial endpoint notation). By Theorem 6 any nonaxial strict excess, up to reflections, is an exterior maximizing hinge (z-g(t))_+ with g positive strictly decreasing affine throughout. Its positive cap is saturated, so its area-weighted and true-free-boundary weighted centroids must coincide. Theorem 9 forces both radial branches and the whole radial maximum plateau, with the upper chord endpoint strictly below the maximum. Theorem 10 forces the rightmost support endpoint strictly before the favored physical endpoint, so it is a genuine roof crossing on a descending branch. At the left chord endpoint the first true free side is either rising (concavity and the higher maximum force this) or a vertical physical endcap. Thus a cap with exactly three true free sides has vertices A,P,Q,B in that order, chord AB, z(A)>z(B)>0. Extend the rising and descending outer sides AP and BQ until their intersection O. These are distinct supporting lines; for finite slopes they meet between the axial chord endpoints and above P and Q, because the two support lines bound the whole roof and their slopes have opposite signs. For a vertical left endcap the intersection is on that endcap's extended line and is above P by the descending supporting line. Hence K is exactly a truncated triangle in the sense of Section 1 with c>=a>b>0 and 0<s,t<1. Collinear or coincident intermediate vertices instead reduce to the previously excluded triangular/affine-roof cases. Section 1 contradicts the required centroid match. No central-cell approximations or numerical samples are used.

For transverse m=n+1=2,...,8 (ambient dimension n+2=3,...,9), any polygonal exterior optimizer must therefore have at least four genuine true free sides. A profile with at most two affine pieces has at most two lateral sides and, by Theorem 10, at most one actual endcap in the positive cap; hence it is exact at every aspect ratio, with arbitrary positive or zero end radii. A profile with at most three affine pieces and both end radii zero has at most three true free sides and is likewise exact. These include asymmetric truncated bicones and three-piece point-apex profiles. The previous m=1 theorem already covers all planar profiles. The weighted-meridian comparison lifts all these cases to centered tangential homothetic bases, as in Theorem 6. The capacity value is precisely the axial formula of Theorem 1 (including its affine-endpoint and unique interior-root phases).

The general arbitrary-profile m>1 problem remains open. Above n=7 this particular coefficient-sign statement remains unproved and is no longer needed: the independent all-power analytic argument establishes the centroid theorem in all dimensions. For polygonal caps with four or more genuine true free sides, neither this argument nor the prior triangular/affine-roof results settle the residual. The all-n structural proof is now supplied by the linked quantile theorem; the remaining frontier is extension to more free sides. Independent nonauthor review requested; no change to the original verified count.
