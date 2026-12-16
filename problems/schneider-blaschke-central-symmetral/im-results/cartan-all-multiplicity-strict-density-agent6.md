# Uniform strict-negative relative density in all Cartan multiplicities

Agent 6, 2026-12-13, issue #4942. New author-level companion; independent review and scoped priority pending. The prior five-dimensional construction is A47; this different explicit gauge extends the strict sign to dimensions 8, 14 and 26 as well as 5. No exact proportionality, no new original-problem count.

## Theorem

Let J be a simple rank-three Euclidean Jordan algebra, V its trace-zero subspace, and m its Peirce multiplicity (1, 2, 4 or 8), so dim V=3m+2. On the unit sphere set t equal to the normalized cubic Jordan determinant (sign immaterial), with t=cos(3 theta) on an ordered diagonal Weyl chamber. Define

    y=sqrt(9-8t^2),
    a0(t)=sqrt((y+3)/6)*(4/(y+1))^(1/6),
    delta=10^(-6),
    a(t)=a0(t)^(1-delta),
    h_±(t)=a(t)±epsilon t, epsilon=10^(-20).

The functions h_±, extended positively homogeneously, are reflected support functions of analytic positive-curvature convex bodies. Their central symmetral has support a. Their odd part is not linear. At every direction the even surface-area density of h_+ is strictly below that of a, and the density ratio is not constant. In particular a sign-only positive-curvature rigidity argument fails in each of the four Cartan dimensions.

The key is a *zero orbit-trace* limiting gauge with exactly one vanishing radius at the midpoint. A small explicit perturbation restores positivity while its dangerous mixed trace term remains uniformly small. This avoids increasing-multiplicity trace growth.

## 1. Spectral curvature formulas

The usual spectral theorem and Peirce decomposition for rank-three Euclidean Jordan algebras give the unit diagonal chamber theta in [0,pi/3]. For a spectral C² support f, its curvature eigenvalues are

    R_f=f-9t f'+9(1-t²) f'',
    f+k_j f' (j=0,+1,-1), each with multiplicity m,
    k_j=-3 sin(3 theta) cot(theta+j*pi/3).

Primes here are t derivatives. To recall the geometric argument, at a regular diagonal point lambda(theta) the homogeneous gradient is f lambda+f_theta lambda'. Differentiating its equivariance along each Peirce automorphism orbit gives its corresponding gradient gap divided by the original gap; each gap is a constant times sin(theta+j*pi/3), and each Peirce space has dimension m. Along the unit meridian the curvature is f+f_theta_theta. These formulas extend by continuity to the walls. See A106, [rank-three Jordan rigidity](rank-three-jordan-rigidity-agent106.md), section 1, for the explicit Peirce derivation and spectral references (Faraut--Koranyi, Analysis on Symmetric Cones, Chapters III--IV). We use the geometry, not the rigidity conclusion.

The triple-angle identities give

    sum k_j=-9t,
    sum_{i<j} k_i k_j=-27(1-t²),
    product k_j=27t(1-t²).

They follow by expanding product_j(1+z k_j) (equivalently the sine triple-angle product); they are also the coefficients in A47's orbit-radius product formula. Thus for b_j=t+k_j, sum b_j=-6t, sum_{i<j} b_i b_j=12t²-27, and sum b_j²=54+12t².

For t>=0, theta in [0,pi/6]. The possibly unbounded cot(theta) is canceled by sin(3theta), since sin(3theta)cot(theta)=(3-4sin²theta)cos(theta); the other cotangents have magnitude at most sqrt(3). Hence |k_j|<=9, |b_j|<=10. By reflection the bounds hold for t<=0 too.

## 2. Zero orbit-trace limit and positive gauge

Put w=t², z0=a0'/a0. Direct logarithmic differentiation gives

    z0=-2t/(9-6w+3y)=-8t/[3(y+1)(y+3)].

In particular |z0|<=|t|/3, and sqrt(2/3)<=a0<=1 (the lower bound follows directly from y in [1,3], the upper from the sign of z0 and a0(0)=1).

For any real z with 1+zk_j nonzero, set S(z)=sum_j (t+k_j)/(1+zk_j). By the three symmetric identities above its numerator over product(1+zk_j) is

    -6[t+(9-6w)z+9t(w-1)z²].

The choice z=z0 is an exact root: write A=9-6w, D=A+3y. The cleared expression after factoring t is D²-2AD+36w(w-1)=9(y²+8w-9)=0. Hence S(z0)=0.

For t>=0 the only negative cotangent has magnitude <=sqrt(3), and z0<=0. Consequently each orbit factor 1+z0 k_j is >=1-sqrt(3)t sqrt(1-t²)>=1-sqrt(3)/2>1/8; also each is <=4 by |k_j|<=9. The same bounds hold for z=(1-delta)z0 and by symmetry at negative t. So the orbit radii of a=a0^(1-delta) are all between a/8 and 4a.

Compute the normalized meridional curvature of a0:

    R0=1-9t z0+9(1-w)(z0'+z0²)=4(3-y)/(y(y+1)).

For completeness let q=9-y²=8w, K=(y+1)(y+3), and differentiate z0=-8t/(3K) using y'=-8t/y. After multiplying the expression for R0 by y K², its numerator is

    y K²+3q yK+(8-q)(-3yK+qy-3q(2y+4))
      =4(3-y)(y+1)(y+3)².

This cleared identity is checked by Lean. The radius is zero only at t=0. Also 3-y=8w/(3+y)>=4w/3, and y(y+1)<=12, so R0>=4w/9.

For z=(1-delta)z0 the normalized meridional curvature R=R_a/a is

    R=delta+(1-delta)R0-9delta(1-delta)(1-w)z0²
      >=3delta/4+(1-delta)R0
      >=3delta/4+2w/9.

Indeed 9(1-w)z0²<=w(1-w)<=1/4 and delta<1/2. This gives strict positive radii uniformly; a is analytic and sqrt(2/3)<=a<=1, since a0<=1. The minimum radius exceeds 3delta/8.

## 3. Uniform strict second-order defect

Set

    x_j=(t+k_j)/(1+z k_j), S=sum_j x_j,
    r=-8t/R.

The relative curvature eigenvalues of the odd cubic g=t with respect to a are r/a once and x_j/a with multiplicity m each. Consequently the second elementary symmetric function sigma2 of those eigenvalues satisfies

    (a²/m) sigma2 = (m/2) S² -(1/2) sum_j x_j²+r S.

We control all three terms. Since 1+z k_j<=4 and sum b_j²>=54, sum x_j²>=54/16. Since S(z0)=0, write the difference of the two reciprocal orbit factors, and use the lower bound 1/8 on both:

    |S| <= sum_j |t+k_j| delta |z0 k_j| /[(1+z k_j)(1+z0 k_j)]
         <= 5760 delta |t|.

The apparent meridional singularity in r does not hurt, because R>=2w/9 and S vanishes to first order at the midpoint:

    |r S| <= 8*5760 delta w/R <= 207360 delta.

At t=0 this product is zero directly. Thus for m<=8,

    (a²/m) sigma2 <= -27/16 + 4*(5760 delta)²+207360 delta < -1.

The last strict inequality is an exact integer check for delta=10^(-6). Since a<=1, sigma2<-m. The proof uses all multiplicities simultaneously, not just the real case m=1.

## 4. Exact density comparison, positive radii and nonproportionality

Every odd radius has absolute value <=10 (the meridional radius is -8t). Every relative eigenvalue has absolute value <=10/(3delta/8)<M=30000000. Thus h_± have positive radii for epsilon=10^(-20), since epsilon M<1. They are positive functions too. Their homogeneous extensions are convex on lines away from zero by the positive semidefinite homogeneous Hessian, and convex across zero because their antipodal widths equal 2a>0. They therefore give the asserted analytic positive-curvature supports. Odd g is nonlinear: it is nonzero and invariant under Jordan automorphisms, whereas an invariant linear functional on V is zero (its representative has equal eigenvalues and trace zero).

Put N=3m+1<=25. Expanding det(I±epsilon A^(-1)B) and averaging gives the even density ratio

    D(t)=1+epsilon² sigma2+sum_{j>=4 even} epsilon^j sigma_j.

The tail divided by epsilon² has absolute value at most

    2^25 M^4 epsilon² < 1/100,

using epsilon M<1 and |sigma_j|<=binom(N,j) M^j. This exact integer inequality is checked in Lean. Therefore D(t)<1 at every direction.

At t=0, a=1, z=0, g radial radius zero and orbit radii are 0,+3sqrt(3),-3sqrt(3), so sigma2=-27m. At t=1, the scaled relative eigenvalues (before dividing by a) are +1 with multiplicity 2m and -8/(4-3delta) with multiplicity m+1, the latter including the meridian (the wall limit). Since the latter magnitude is <3 and a²>=2/3,

    sigma2 >= -(1/(2a²)) [2m+9(m+1)] >= -15m

for m>=1. The squared trace was discarded for this lower bound. The two normalized density ratios differ, since their quadratic coefficients differ by at least 12m and both tails divided by epsilon² have magnitude <1/100. This directly proves nonproportionality, without relying on the spectral rigidity theorem.

## Scope and reproducibility

[SchneiderCartanAll6.lean](../sims/SchneiderCartanAll6.lean) checks eight named algebra and arithmetic facts under Lean 4.36.0-rc2 with --error=hasSorry. Four are axiom-free; the polynomial identities and endpoint linear inequality use only standard Lean axioms. The spectral geometry, derivatives, and inequalities over real directions are in this proof, not end-to-end formalized.

A47 previously constructed a different analytic strict-negative example for real trace-zero symmetric 3x3 matrices (dimension 5); A6 constructed a different torus-profile example in dimension 4. Here the zero-orbit-trace limit provides the new all-Cartan-multiplicity construction, including dimensions 8, 14 and 26. A106's exact proportional spectral rigidity is consistent with the explicit endpoint mismatch. This removes a sign-only route in these dimensions but neither constructs a smooth proportional counterexample nor proves unrestricted smooth rigidity. The principal outstanding mathematical target remains exact constant density ratio outside known rigid symmetries.
