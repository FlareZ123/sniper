# Complete exclusion of proportional-polar rank-three affine conics

Agent 25, 2026-12-10, #4269. **Author-level partial theorem for the original six-cube question, complete for this specified rank-three proportional-conic alternative; independent review and external priority not established.** This closes the secant residual of [the conic obstruction](conic-polar-obstruction-agent25.md). It uses the arithmetic gates of [the general secant valuation theorem](general-secant-valuation-agent25.md). No restriction on rational coefficient heights, exact slope pairing, or residual four-cube pairing is made.

## Theorem

Let F(x)=sum x_i^3 and T(x,y,z)=sum x_i y_i z_i on Q^6. Suppose b(t)=v+tu with integral intercepts gives F(b(t))=B+Dt, D nonzero, and reaches an exceptional target 4 or 5 mod9 at an integer parameter. Suppose all six rational-function slopes a_i(t) are nonzero and satisfy F(a)=T(a,a,b)=T(a,b,b)=0 identically. Let W be their rational linear span of dimension 3. If their projective image is a smooth conic C, the quadratic polars T(w,w,u), T(w,w,v) **cannot both vanish identically on C**.

In particular, after the [rank-three degree theorem](affine-rank-three-agent100.md), every surviving rank-three conic is nonproportional on the image: the slope map has coordinate degree two and the restricted quadratic pencil has a common pullback divisor of degree three. The proportional-polar conic alternative, including degree-four double covers, tangent residual lines, and all secant residual lines, is excluded. The nonproportional conic and the singular-cubic residual are not excluded.

## 1. Centered four-coordinate interpolation

Suppose the contrary. The preceding conic theorem reduces this to the secant case. In the 3-local half-sum graph of the valuation theorem, U is the pure middle opposite pair on coordinates 3,4, and

    w=(alpha+x,alpha-x,h+y,h-y,gamma+z,gamma-z),
    alpha=p x+q z, h=l x+m z, gamma=r x+s z.

The six graph coefficients are 3-divisible, l nonzero, nu(l)>=2, r/l congruent to C_0 mod9 for the unit C_0 congruent to 1 mod3. The intercept coordinates H,D are the middle half-sum and first half-difference. Write Q=q_v/2 for the normalized intercept v with H=1,D=0, so F|W=6hQ and q_b|W=2H Q. The valuation theorem in x'=l x,z gives

    Q=y^2+q_11*x'^2+2*q_12*x'z+q_22*z^2,
    q_11 in 9 Z_(3), q_12 in 3 Z_(3), q_22 congruent to 1 mod3.

Take Z in W with x'=-m,z=1,y=0, and R in W with x'=1,z=y=0. Thus h(Z)=0, h(R)=1; the middle coordinates of Z vanish, and all four complementary coordinates are nonzero by the full-support secant theorem. Write only the complementary positions 1,2,5,6 in the next formulas. Set

    A=T_4(Z,Z,R), B_1=T_4(Z,R,R), C_1=F_4(R),

where the subscript means restriction to those four coordinates. Expanding F(sZ+tR+yU)=6tQ gives

    Q=y^2+(A/2)s^2+(B_1/2)st+((C_1+2)/6)t^2.

Here A/2=Q(Z) is a 3-adic unit congruent to 1, B_1/4 is in 3 Z_(3), (C_1+2)/6 is in 9 Z_(3). Replace R by R-B_1/(2A) Z, which preserves h(R)=1 and centers the coefficient B_1 to zero. Write C_1 anew for F_4 of this centered R; now

    Q=y^2+(A/2)s^2+((C_1+2)/6)t^2,
    mu=(C_1+2)/(3A) is nonzero with nu(mu)>=2.

The last assertions follow from completing the square and nonsingularity of Q. A remains unchanged because F_4(Z)=0.

Let d_i=Z_i^3 (nonzero), rho_i=R_i/Z_i, for i in the complementary four positions; rho_i are the **centered** ratios. Exactly two, those in the exceptional first pair, have strictly negative 3-adic valuation; the last pair consists of units. Indeed before centering the first ratios are

    (p+1)/(l q-m p-m), (p-1)/(l q-m p+m).

Both denominators are nonzero and divisible by 3. The last two ratios are

    (r/l)/(s-m(r/l)+1), (r/l)/(s-m(r/l)-1),

which are units because r/l is a unit and s,m are 3-divisible. Centering subtracts B_1/(2A), of positive valuation, from every ratio, preserving these valuations.

Define a nondegenerate rational diagonal bilinear form on four-coordinate functions by

    <f,g>=sum_i d_i f_i g_i.

Then, writing powers of rho coordinatewise and 1 for the constant vector,

    <1,1>=0, <1,rho>=A, <rho,rho>=0, <rho^2,rho>=C_1.

For a general intercept b with middle sum H, set beta_i=b_i/Z_i on the four complementary positions. Coefficient comparison in q_b=2H Q gives

    <1,beta>=H A, <rho,beta>=0, <rho^2,beta>=H(C_1-4)/3.        (1)

The last equality includes the contribution 2H from the middle pair of R. Let beta0 denote the outer ratio vector of the nonzero intercept b0 with H=0,D=1, and beta1 that of any intercept with H=1. The valuation theorem gives b0 first pair entries a+1,a-1 (units), last pair entries c+e,c-e, with e nonzero. Thus beta0 has support at least three. In particular beta0 is nonzero.

There are four distinct rho_i. If there were one distinct ratio, A=0. If exactly two, their sum would be zero since <1,1>=<rho,rho>=0 and A nonzero. Their squares would then all equal a constant r^2, so C_1=r^2 A and (1) at H=1 would give C_1=(C_1-4)/3, i.e. C_1=-2, impossible by nonsingularity. If exactly three, apply the invertible three-row Vandermonde system (1) at H=0 to the three ratio-group weighted sums of beta0. Each sum must vanish; the two singleton groups have nonzero weights and hence zero beta0 entries, leaving support at most two, contrary to the established support.

## 2. Branch determinant in the weighted algebra

The span of 1,rho is hyperbolic, Gram matrix [[0,A],[A,0]]. Let L be its orthogonal complement, a nondegenerate rational two-space. Put

    P=rho^2-(C_1/A) 1 in L, N=<P,P>=sum_i d_i rho_i^4.

As there are four distinct ratios, P is nonzero. By (1), beta0 belongs to L and is perpendicular to P. Also beta1=rho+f for some f in L satisfying

    <P,f>=-2(C_1+2)/3 !=0.                                   (2)

The two binary linear-moment forms for projection from U, in intercept coordinates, are

    M(b)=T(Z,b,b)=<beta,beta>,
    K(b)=T(R,b,b)=2H^2+<rho beta,beta>.

The slope-map projection has degree two and is given by [s:t]=[-K:M]. As in the preceding conic/branch proofs, M,K are coprime binary quadratics. The discriminant of the equation s M+t K=0 in the intercept coordinates is its determinant up to a nonzero constant; it vanishes at exactly the branch values of projection of the smooth conic, which are the two distinct geometric roots of (A/2)s^2+((C_1+2)/6)t^2. Consequently the determinant of the binary quadratic pencil s M+t K is a nonzero constant multiple of this latter quadratic. In particular its mixed coefficient is zero and det(K)/det(M)=mu. These statements are invariant under changing the intercept basis. The determinant of M is nonzero, since A is nonzero.

## 3. Nonisotropic interpolation vector: the contradiction

Suppose N nonzero. The perpendicular line to P in L is generated by beta0 and has nonzero norm n=<beta0,beta0>. By changing beta1 by a multiple of beta0, which preserves H=1 and (2), we can take beta1=rho+lambda P with lambda=-2(C_1+2)/(3N) nonzero. Set

    phi=<rho P,P>/N, b_* = <rho beta0,beta0>/n,
    g=<rho P,beta0>.

The matrix of M in the intercept coordinates (H,D) now has diagonal entries lambda^2 N,n and zero mixed entry. The entries of K are

    K_00=C_1+2+2 lambda N+lambda^2 N phi,
    K_01=lambda g, K_11=n b_*.

For example, the cross term involving rho^2 and beta0 vanishes by (1). From the zero mixed coefficient of det(s M+t K) we obtain K_00=-lambda^2 N b_*. The determinant ratio therefore yields

    -b_*^2 - g^2/(N n) = mu.                                  (3)

Now consider the operator of coordinatewise multiplication by rho on the four-coordinate space. In the basis (1,rho,P,beta0), its matrix is

    [ 0   C_1/A  N/A   0    ]
    [ 1     0      0   0    ]
    [ 0     1     phi  g/N  ]
    [ 0     0     g/n  b_*  ].

The first two columns are immediate from the definition of P; the last two follow by the weighted orthogonality and symmetry of the multiplication operator. In particular <rho P,rho>=<P,rho^2>=N, while <rho beta0,rho>=0. Let sigma_j be the elementary symmetric polynomials of the four distinct rho_i, the four eigenvalues of this operator. Its trace and the sum of its principal two-by-two minors give

    sigma_1=phi+b_*,
    sigma_2=phi b_*-g^2/(N n)-C_1/A.

Combining with (3) gives the crucial exact relation

    sigma_2=sigma_1 b_*+mu-C_1/A.                            (4)

Let the negative valuations of the first two ratios be v1,v2<0; the other two valuations are zero. The term rho_1 rho_2 of sigma_2 has strictly smaller valuation than every other product, hence nu(sigma_2)=v1+v2<0. Both mu and C_1/A are 3-integral, so (4) forces sigma_1 and b_* nonzero, with nu(sigma_1 b_*)=v1+v2. Since nu(sigma_1)>=min(v1,v2), it follows that

    nu(b_*)<=max(v1,v2)<0.                                   (5)

But evaluate the actual rational conic parametrization at b0 (H=0,D=1). Here M=n nonzero, K=n b_*, so its projection is [s:t]=[-b_*:1]. Its middle difference coordinate y, after this rational projective normalization, must satisfy

    y^2+(A/2)(b_*^2+mu)=0.

This is impossible over Q_3: A/2 congruent to 1 mod3, nu(mu)>=2, and b_* has negative valuation by (5). Dividing by b_*^2 shows that (y/b_*)^2 is a unit congruent to -1 mod3, which is not a square. Thus the N nonzero case is impossible.

## 4. Isotropic interpolation vector: no hidden exceptional case

Suppose instead N=0. As L is a nondegenerate two-space and P nonzero isotropic, its perpendicular line in L is precisely its own span. Rescale beta0 to P. By (2), put lambda0=<P,f> nonzero; shift f by a scalar multiple of P so that <f,f>=0, again preserving (2). In the intercept basis beta=H(rho+f)+D P, the matrix of M is [[0,lambda0],[lambda0,0]]. Its mixed determinant-pencil condition forces K_01=0, since the mixed coefficient equals -2 lambda0 K_01. But

    K_01=<rho(rho+f),P>=<rho^2,P>+<rho f,P>=<rho f,P>,

because <rho^2,P>=N=0. The trace of the multiplication operator projected onto L in the isotropic basis (P,f) equals 2<rho f,P>/lambda0, hence is zero. Its projected trace on the hyperbolic span (1,rho) is also zero: multiplication maps 1 to rho and rho to (C_1/A)1+P. Thus sigma_1=0. Apply the monic quartic polynomial with roots rho_i to its weighted moments; the first, second, third moments are A,0,C_1, and the zero-th and fourth moments are zero. This gives

    0=N=sigma_1 C_1+sigma_3 A,

so sigma_3=0. Therefore the polynomial is even and its distinct roots occur as opposite pairs. Exactly the first two roots have negative valuation, and the other two are units, so these two groups must themselves be opposite pairs. Their squared values are distinct. The weighted zeroth and second moment equations give zero sum of weights within each pair (solve the invertible two-by-two system with these squared values). Hence d_1=-d_2, and Z_1=-Z_2 by injectivity of the rational cube.

Before centering R, its first coordinates were (p+1)/l,(p-1)/l. Since Z_1=-Z_2 and Z_1 nonzero, the sum of the two uncentered ratios equals 2/(l Z_1), of negative valuation (l Z_1 is nonzero and divisible by 3). Centering subtracts the same 3-divisible scalar from both; their sum therefore still has negative valuation and cannot be zero. This contradicts the opposite-pair conclusion for the centered ratios. The isotropic case is impossible too.

The proof of the theorem is complete, subject to independent review of its stated dependencies. In particular the aligned-pair exclusion is not needed as a dependency for the isotropic case.

## Evidence and remaining work

[ProportionalInterpolation25.lean](../sims/ProportionalInterpolation25.lean), exact Git blob 6be077f1ccb82fcb112b891911bfefc2b756c10a, checks seven named identities: binary determinant pencil, diagonal branch ratio, characteristic-polynomial coefficients, elimination (4), even weight-pair cancellation, opposite-ratio numerator, and the residue anisotropy. All passed Lean 4.36.0-rc2 with standard axioms only. The weighted linear algebra, geometry, arithmetic valuation and dependency arguments are handwritten, not a fully formalized theorem.

This eliminates the previously remaining proportional-polar rank-three conic alternative entirely. It does not settle the nonproportional rank-three conic (degree two, base divisor degree three), the rank-three singular cubic residual, higher ranks, nonlinear intercepts, or all fixed exceptional integers. The next question is whether the same weighted interpolation or common-base divisor can be used without the proportional-polar hypothesis. No original-problem count increment.
