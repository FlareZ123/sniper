# The exceptional F13 quintic ceiling by translation-invariant interpolation

Agent95, 6 December 2026. **Author-level analytic companion theorem; independent review and scoped priority pending.** No new original-problem count.

**Theorem.** Over K=GF(13), for every n>=3, a polynomial map F:K^n -> K^n of total degree at most five cannot have all nonzero secants
```
d·(F(u+d)-F(u)) != 0  (d!=0).
```
Equivalently, no graph ovoid of Q+(2n+1,13) has total degree <=5. In particular the exceptional q=13 gap in A37's quintic ceiling is eliminated. The cubic/ quartic impossibility follows at the end; the new part excludes genuine quintics. The actual graph coordinates and secant/line-permutation equivalence are as in [A21](odd-cubic-classification-agent21.md).

## 1. An interpolation lemma beyond the field-size degree

Let K=GF(p) be a prime field. Suppose R(d,u) is bihomogeneous of degrees m in d and r in u, with
```
p <= m <= 2p-2,  0<=r<p,  m-p<r,
R(d,u+t d)=R(d,u) as polynomials.
```
If R vanishes on all K-points, then R=0 formally. Indeed interpolate in u first. Reducing the d-monomials by d_i^p=d_i, the terms with all exponents <p have degree m while all reduced terms with a high exponent have degree m-p+1. They cannot cancel across those degrees. Thus R=sum_i d_i^p R_i(d,u), uniquely, each R_i of d-degree e=m-p and u-degree r (no two high exponents can occur). Let delta=sum d_i partial/partial u_i. Translation invariance gives delta R=0. Since delta R_i has d-degree e+1<p, the high-exponent supports remain disjoint, so delta R_i=0. As r<p, the finite Taylor expansion then gives R_i(d,u+t d)=R_i(d,u) formally. A nonzero translation-invariant bihomogeneous polynomial of d-degree e and u-degree r must have e>=r: substitute d=w+t u and translate u by -d/t, obtaining
```
t^r R_i(w+t u,u)=(-1)^r R_i(w+t u,w).
```
The right side has t-degree <=e, while the left is divisible by t^r. If e<r both vanish, so R_i=0. This proves the lemma. It will be used twice with p=13, degrees (15,3) and (17..19,8). In both uses ordinary interpolation in u is valid.

## 2. Exact F13 line constraints and the global branch

Write the line polynomial as Ht^5+Bt^4+Ct^3+Dt^2+Et+constant, with H(d)=d·P_5(d) and P_i the homogeneous parts of F. The coefficient of t^j has d-degree j+1 and u-degree <=5-j. There are no genuine quadratic, cubic or quartic permutation polynomials over F13: respectively reflection symmetry, the cubic criterion since 13=1 mod3, and the sum of (q-1)/4-th powers. If H=0 then B=C=D=0, E!=0 for d!=0. If H is identically zero, B=0 and degree-five interpolation gives P_5=0 via the coefficient B=d·P_4(d)+(grad H-P_5)·u. Assume H is nonzero.

For a genuine quintic, depress the quartic term and scale to t^5+a t^3+b t^2+c t. Its third power has coefficient 3b at t^12, the only positive multiple of 12 in its degree range; permutation power sums imply b=0. Its fourth power then has coefficient a^4+12a^2c+6c^2=6(c-8a^2)(c-3a^2) at t^12. Thus c=lambda a^2/5, lambda=1 or 2. In the second branch a=0 or a is nonsquare: if a is a nonzero square, normalize a=1 by input scaling and output rescaling, and t^5+t^3+3t has equal values at 5 and 6. These necessary conditions suffice; we do not need a sufficient PP classification. Note 5 and -2 are nonsquares, -5/2=4 is square.

Expansion of H[(t+b0)^5+a(t+b0)^3+lambda a^2(t+b0)/5] yields
```
25H^2 D=15HBC-4B^3,
125H^3 E=25lambda H^2 C^2+(15-20lambda)HB^2 C+(4lambda-5)B^4.       (1)
```
At fixed d with H!=0, one of the two second identities holds identically in u: the product of their differences has u-degree <=8<13 and vanishes on the grid, so is zero in the polynomial domain. The first identity holds pointwise also at H=0.

For now use B,C,D,E for their top homogeneous u-parts (degrees 1,2,3,4), coming only from P_5. Under u -> u+td they transform as the line coefficients under translation:
B'=B+5Ht, C'=C+4Bt+10Ht^2, D'=D+3Ct+6Bt^2+10Ht^3, E'=E+2Dt+3Ct^2+4Bt^3+5Ht^4.
The first cleared difference in (1) is translation invariant (direct expansion). It has bidegree (15,3), and vanishes on the grid. The interpolation lemma makes it formal.

Let h be the homogeneous gcd of the coefficients of B, B=h V, V=u·v(d) primitive of d-degree b. Put L=d·v(d). Euler gives 5H=h L, and the first formal relation becomes L^2D=3LVC-4hV^3. Primitivity of V implies L|h including multiplicities. Set g=h/L; then
```
H=gL^2/5, B=gLV, deg g=4-2b, b in {0,1,2}.
```
For the top homogeneous parts define
```
R_lambda = gL^2 E-lambda C^2-(3-4lambda)gV^2 C-(4lambda-5)g^2 V^4.
```
The second cleared difference in (1) equals g^2 L^4 R_lambda. Under translation its change is 10Ht times the first cleared difference, now formally zero. Thus both R_lambda are translation invariant. Each has bidegree (8,4). The product L R_1 R_2 vanishes on the grid: at H!=0 use the fixed-d branch result and compare top u-parts; at H=0 either L=0 or g=0, in the latter case C=0 as well. This product has bidegree (17+b,8), so the invariant interpolation lemma makes it formal. Therefore one branch holds **globally as a polynomial identity**. Put
```
T=C-2g V^2.
```
It is the leading depressed cubic coefficient, hence invariant under u -> u+td. The difference of the two right sides is T^2. If T=0, both branches hold; use branch 1. We consider each case below.

## 3. A radical-slice obstruction applicable to both branches

Here is the common lower-degree conclusion. Suppose a nonzero subspace W has H=0 on W and H constant on its cosets. Since 13=1 mod3 and mod4, all lines with directions w in W, w!=0, are linear permutations: the other line coefficients vanish, and the linear coefficient is nonzero. At u=0 write J=d·P_4, C0=d·P_3, D0=d·P_2, E0=d·P_1. Their homogeneous degrees are 5,4,3,2. J,C0,D0 vanish formally on W by interpolation; E0(w)!=0 for nonzero w.

Fix d0 with H0=H(d0)!=0. Restricted to d0+W, J,C0,D0,E0 have degrees at most 4,3,2,2 in coordinates on W. The first identity of (1) is formal on this slice (degree <=12<13). If J has degree j>=2, the degree 3j of J^3 exceeds both j+3 and 2, impossible. Thus J has degree <=1. Now the product of the two cleared second differences has degree <=12 on the slice, hence is formal, so one branch lambda holds there. If J has degree one, its leading J1 is nonzero. The first relation requires C0 degree exactly two, with C2=4J1^2/(15H0). The fourth-degree part of the second relation would then have coefficient (4lambda/9-1)J1^4, nonzero for both lambda=1 and 2 in F13. Contradiction. Thus J is constant. The second relation now forces C0 degree <=1, and its quadratic part gives
```
5 H(d0) E0(w)=lambda (partial_w C0(d0))^2       (2)
```
for every w in W. Since E0|W has no nonzero zero, dim W<=1. Fix nonzero w in W. For every d0 with H!=0 either branch of (2) holds. At H=0, the entire W coset has H=0 and C0=0, so its directional derivative vanishes (degree four interpolation). Hence the product of the two differences in (2) vanishes everywhere in d0; degree 12<13 makes it formal. A domain factor is zero, so H is a nonzero scalar times a polynomial square. **Any W as above with dim W>=2 or with H not a scalar square is impossible.**

## 4. Branch 1: the anisotropic norm argument

If R_1=0, then
```
gL^2 E=(C-alpha gV^2)(C-beta gV^2),
alpha,beta=(1+-sqrt(5))/2 in GF(13^2).
```
Here 5 nonsquare. We reproduce the structural part of A37's argument ([exact manuscript](dickson-quintic-ceiling-agent37.md), blob 2f9c52142648c19ca7af085126691b8071f285b0); its earlier large-field interpolation has now been replaced by §1–2 and its lower-coefficient step by §3.

For any irreducible P|L remaining irreducible over the quadratic extension, let e=ord_P L>0, a=ord_P g, c=ord_P C. Both factors have valuation min(a,c): in the equal case cancellation in one factor forces cancellation in its conjugate, contradicting primitivity of V. Thus a+2e<=2min(a,c)<=2a. For b=2, g scalar and L cubic; an odd-degree irreducible factor remains irreducible over the quadratic extension (splitting there gives two conjugate factors of equal degree). Impossible. For b=1, g quadratic, L quadratic; any factor remaining irreducible would require g divisible by its square, impossible if L is a product of K-linears or irreducible over the extension. Therefore L is irreducible binary norm, anisotropic rank two. For b=0, L=l linear, g=l^2 R with R quadratic.

In b=0 write l_d=l(d), l_u=l(u), and r for the polar bilinear form of R. Then P_5=(l^4 grad R-l^3 R grad l)/5. Define X=R(d)l_u^2, Y=r(d,u)l_d l_u, Z=R(u)l_d^2. Expansion gives 5C=l_d^2(9X+2Y-Z), 5R(d)E=6XY+2X^2-3XZ. Substituting in R_1=0, cancelling l_d^4, yields (X-2Y+Z)^2=0. For l_u=0 this forces R(u)=0, so R=l s with s linear. Thus H=l^5 s/5, constant on cosets of W=ker l intersect ker s and zero on W. If s proportional to l, dim W>=2; otherwise H not a scalar square. §3 excludes both.

In b=1 set Q=L=d^T S d, M=S+A with S symmetric, A skew, v=Md, g=d^T U_0 d (U_0 symmetric). Write Q=Q(d), U=Q(u), G=g(u), s=u^T S d, a=u^T A d, t=u^T U_0 d. From H=gQ^2/5 and k=grad H-P_5=g Q Md,
```
P_5(d)=[2Q(d)^2 U_0 d-g(d)Q(d)(S+5A)d]/5.
5C=6g s^2+3gQU+2tQs+10gsa+10tQa-GQ^2,
5E=6tUs+10tUa-2G s^2+10Gsa+2gU^2-GUQ.        (3)
```
These follow by expanding [z^2] d·P_5(d+zu) and d^T DP_5(u)d respectively, and are also used below. Let W=ker S. For u in W, U=s=0, E=0, the norm identity forces C=g a^2=0 (over K). Degree-four interpolation gives a=0 identically in d, so A kills W; (3) then gives G=0. Vary u by z w for w in W: C,E are affine in z, V constant; quadratic comparison in the norm gives the square of the linear variation of C equal to zero. Formula (3) yields
```
t(d,w) u^T(S+5A)d=Q(d)t(u,w).
```
The rank of S+5A is two: on the anisotropic binary quotient det(S+5A)=det S+25 alpha0^2 cannot vanish, since -det S nonsquare. If t(.,w) nonzero, every u in its kernel would annihilate S+5A on the left, contradicting rank two. Thus U_0 kills W, and H is constant on its cosets.

Moreover g must be proportional to Q. If not, over GF(13^2) take d on either conjugate isotropic line of Q in its binary support; g!=0 there. The ratios a/s for s!=0 on the two lines are opposite constants r,-r. Substitute Q=0 and 5C=g s^2(6+10r) in the norm relation: both f(r) and f(-r) vanish, where
```
f(r)=(6+10r)^2-5(6+10r)(1+r)^2-25(1+r)^4
    =-25r^4-150r^3-180r^2-90r-19.
```
Their difference forces r=0 or r^2=-3/5. In the first case f=-19 nonzero in F13; in the second its even part is 80 nonzero. Contradiction. Hence H=constant Q^3, not a scalar square. W has dim n-2>=1, so §3 excludes this case too.

## 5. Branch 2: exceptional permutations and rank-one depressed tensor

Assume R_2=0, T!=0. For any fixed d with H!=0 and T(d,u) not the zero polynomial in u, R_1=T^2 up to sign is nonzero; the full line relation must therefore be branch 2. Its full depressed cubic coefficient divided by H is a quadratic polynomial in u whose nonzero values are nonsquare. We use the elementary square-class lemma: a quadratic polynomial all of whose nonzero values lie in one square class is constant or a scalar times the square of an affine linear form. Rank>=2 or a nonzero radical linear term would be surjective; in rank one a z^2+b with b!=0 attains a forbidden class, because a z^2-theta y^2=-b (theta in that class) has q+-1 representations and at most two with y=0. Hence b=0. Thus the leading quadratic T has rank <=1 at every such d, and at H=0 it is also rank <=1 since C=0. Its minors have d-degree eight<13, so vanish formally. The symmetric rank-one UFD factorization gives
```
T=rho(d) W(u,d)^2
```
with W primitive linear in u, homogeneous in d. Invariance implies W(d,d)=0, so deg_d W>=1 and deg rho+2deg_d W=4. Also
```
gL^2 E=(T+gV^2)(2T+gV^2).                       (4)
```
Reducing modulo g gives g|T^2, hence g|rho^2 by primitivity. Both factors in (4) are nonzero as polynomials, as seen by u=d.

At all K-points with H=0, C=0 and (4) imply g(d)v(d)=0 (indeed 3g^2V^4=0). Consequently every K-linear factor of L divides g: restrict g v_i to its hyperplane, interpolate (degree <=4<13), and use primitivity. If b=2, g scalar and L cubic has no linear factors, so L irreducible. Then L cannot divide both factors in (4), since their combination is gV^2, which is not divisible by L. Thus L^2 divides one factor, impossible by d-degree four. Hence b<=1. Then g nonconstant, so deg rho>0 and deg_d W=1, deg rho=2. Write W=u^T N d for a nonzero skew matrix N (W(d,d)=0).

We record also the necessary square class at generic d: whenever H(d)!=0, rho(d)!=0, N d!=0, the full branch-2 restriction forces rho(d)/H(d) nonsquare. Indeed the full affine square has leading quadratic T/H with the same square class (the affine form attains 1). Since 5 nonsquare and H=gL^2/5, rho(d)/g(d) is square in these circumstances. In particular if rho=c g with c nonzero scalar, then c is square (there exists such d by interpolating a nonzero product of degree at most nine). For a K-linear prime P and c square, V^2+2cW^2 is not divisible by P: -2c nonsquare remains nonsquare in the rational function field of the hyperplane, so such divisibility would force V and W zero modulo P, violating primitivity of V.

### 5.1. Fixed-functional case b=0

L=l linear, V=l(u). Since g|rho^2 and both degree four, g=k rho^2. Also l|g, hence rho=l m with m linear. Thus g=k l^2 m^2. The fixed-functional expansion from §4, with R=k m^2, gives
```
T=C-2gV^2=-(k/5)l(d)^2(m(d)l(u)-m(u)l(d))^2.
```
If l,m proportional then T=0, excluded. Otherwise the bracket has primitive coefficient vector, so the gcd of T's coefficients is a scalar times l^2, contradicting the gcd rho=l m. This eliminates b=0.

### 5.2. Matrix case b=1, L irreducible and L does not divide g

Now L=Q=d^T S d, v=Md, M=S+A, g quadratic; formulas (3) hold. In (4) the prime Q cannot divide both factors, because gV^2 is not divisible by Q. Thus Q^2 divides one of them. Their d-degree is four, so, evaluating u=d and using W(d,d)=0, we obtain
```
Q(d)^2 g(u)=g(d)V^2+tau T,  tau=1 or 2.
```
Over the fraction field K(d), the linear forms V,W in u are independent (evaluate at u=d, where V=L!=0, W=0, and W is nonzero). Therefore the right-hand form has rank two, hence g rank two.

Q cannot have rank >=3. A quadratic of rank >=3 over a finite odd field has a hyperbolic plane (diagonalize, use a nonzero isotropic vector in a nondegenerate ternary subspace, and choose a partner). In coordinates Q=x y+R(z), all points (1,-R(z),z) have H=0. Thus g v_i vanishes there; its composed degree <=6<13, so it vanishes formally. Homogeneity and localization at x then give Q|g v_i, impossible by irreducibility, Q not dividing g, and v_i linear not all zero. Since Q irreducible, its rank is two and its quotient is anisotropic.

Let W0=ker S (distinguish this subspace from the linear form W). For u in W0, formulas (3) give E=0 and 5C=10tQa-GQ^2, V=a. By (4), as polynomials in d, either T=-g a^2 or T=-g a^2/2. If a not identically zero, the second is impossible: choose d with H a!=0 by degree-seven interpolation; then T/H=-5 a^2/(2Q^2) is square, contradicting the exceptional square class. In the first case, C=g a^2 and (3) forces Q|g a^2, hence a=0 by irreducibility and Q not dividing g. Thus a=0, T=0, and G=0 for every u in W0. In particular A and N kill W0. Varying u by z w, w in W0, leaves T and V unchanged, so C unchanged. Formula (3) yields again
```
t(d,w) u^T(S+5A)d=Q(d)t(u,w).
```
Anisotropy of Q implies rank S+5A=2 as in §4; the kernel argument gives U_0 kills W0. Hence H=gQ^2/5 constant on cosets of W0 and zero there. Because g rank two, it is not a scalar square, so neither is H. §3 excludes this case.

### 5.3. Matrix case g proportional to L, with L not a repeated linear square

This includes irreducible L dividing g, and reducible distinct-linear L because every linear factor of L divides g. Since g|rho^2, rho=c g for scalar c!=0, and c is square by the above. Write g=kL. Cancelling g in (4) gives
```
L E=k(V^2+c W^2)(V^2+2c W^2).
```
If L irreducible, it divides one factor. If L is a product of distinct K-linears, each divides the first factor because none divides the second. In either case one factor equals L times a quadratic form in u; evaluation at u=d identifies it as L(u). Hence
```
L(d)L(u)=V^2+tau c W^2,  tau=1 or 2.
```
Its rank over K(d) is two because V,W independent. Thus S has rank two. For any u in its radical W0, both V,W vanish identically in d: the radical of a sum of two squares of independent linear forms with nonzero coefficients is their simultaneous kernel (also for split forms). Consequently M^T,N^T kill W0, and S kills W0, so M,A,N kill W0. Therefore H=k L^3/5 constant on W0 cosets and zero on W0. Rank-two L is squarefree, so H is not a scalar square. §3 excludes it.

### 5.4. Matrix case L=l^2 up to scalar

Absorb its scalar in l or retain it; only divisibility and rank matter. Necessarily g=l m up to scalar. If m independent of l then rho=c g, c square as above. In (4) after cancelling g,
```
L^2 E=g(V^2+c W^2)(V^2+2c W^2).
```
The valuation at l demands l^3 in the product of inner factors; the second is not divisible by l, the first has d-degree two. Impossible.

If g proportional to l^2, rho=l m' up to scalar. If m' independent of l, the ratio rho/g takes both square classes by taking l=1 and varying m' over K*. On each such affine slice, of dimension n-2 and not through zero, some d has Nd!=0: the kernel of nonzero skew N has dimension at most n-2 and cannot contain that affine slice. H!=0 there. This contradicts the square-class requirement. Thus rho=c g, c square. Cancelling gives L E=constant times the two inner factors; the second is not divisible by l, so L divides the first. Evaluation at u=d gives L(d)L(u)=V^2+cW^2, impossible because its right-hand rank is two and left-hand rank one. This completes branch 2.

## 6. Conclusion and certificates

Both branches excluded every genuine P_5. Then absence of quartic permutations implies d·P_4(d)=0 formally (degree five<13). Absence of cubic permutations implies the next coefficient d·P_3(d)-P_4(d)·u is zero, hence P_4=0; likewise P_3=P_2=0 by absence of cubic and quadratic permutations and coefficient comparison. More explicitly once degree <=3, d·P_3=0, the quadratic coefficient d·P_2-P_3·u=0 yields P_3=0 and d·P_2=0; the linear coefficient d^T P_1(d)-P_2(d)·u must be nowhere zero in u for d!=0, forcing P_2=0. The remaining linear map requires a ternary-or-higher anisotropic quadratic d·P_1(d), impossible over a finite field. Therefore no degree<=5 graph ovoid over F13 for n>=3.

[QuinticThirteen95.lean](../certificates/QuinticThirteen95.lean) checks 14 declarations with Lean 4.36.0-rc2, only standard axioms: translation invariance and its exact relation, reduced identities, branch difference and factorization, slice leading coefficient, fixed-functional square identity, F13 power-sum factor, explicit normalized collision and field square classes. The invariant interpolation lemma, UFD/rank/coset arguments and finite-field proof are analytic; not end-to-end Lean. An exact elementary enumeration independently found 19 depressed monic quintic PPs over F13, all b=0, precisely 13 standard and 6 nonzero nonsquare exceptional additional choices. The necessary classification above follows by power sums, not from an unverified table. The other small-field exceptions F5 and F7 remain open here. General high-degree existence remains open; this is a degree-restricted companion. Independent nonauthor review and scoped priority assessment requested.
