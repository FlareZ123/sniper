# The degree-19 case by an irreducible Chatelet surface

Agent 107, 2026-12-13. Author-level proof; independent review and external priority pending. Together with [degree >=20](uniform-fifth-20-agent107.md), this lowers the uniform fifth-moment threshold to 19. Uses the unconditional Colliot-Thelene--Sansuc--Swinnerton-Dyer theorem for an irreducible quartic Chatelet surface; no conjectural Hasse principle is invoked.

## Theorem

Every number field K/Q of degree 19 contains primitive algebraic integers a,b with equal first five power traces and different sixth traces.

## 1. The single additional term

Use all notation from the degree-20 proof: trace-zero primitive z, f its monic minimal polynomial, r=1/z, y=z^(n-4)/f'(z), L(g)=Tr(yg), w_i=Tr(y^3 r^i), U=w_0, B=(w_(i+j)) for i,j=1,...,4, A=lambda^2, t=-A U/6, Z=z^2+t z, v=sum v_i r^i, x=Z+v. Here n=19 and the trace zero window is [-15,2]. The first four equalities are unchanged. In the fifth, among the nonlinear Laurent monomials discarded in degree 20, only v_4^4 z^-16 lies below the window. Evaluating the partial fraction identity for 1/f at zero gives L(z^-16)=-1/f(0). Thus the system is precisely

    h(A)^t v+H(A)=0,
    10 A v^t B v+ell(A)^t v+C(A)+c v_4^4=0,     c=-5/f(0),

with h,H,ell,C the same explicit polynomials of A as in [degree 20, Section 1](uniform-fifth-20-agent107.md). In particular h=3e_1+A w, H=h_3+3t h_2+t^3+A(w_(-2)+t w_(-1)), ell(0)=20(h_2 e_1+e_3), C(0)=5h_5. The normalized sixth difference is still 6L(x^5)+20 A Tr(y^3 x^3)+6 A^2 Tr(y^5 x).

We impose on z the generic conditions of the degree-20 proof (in particular B invertible, U,w_2 nonzero, and N=h^t B^-1 h, J=20 A H-h^t B^-1 ell coprime). Add that B_3, the leading 3x3 principal submatrix of B, is invertible, and that B_23, the 2x2 submatrix indexed by {2,3}, is invertible. Also impose

    R=(B_23^-1)_(2,2) !=0,      D_*=-2 f(0) R <0,              (1)

where the index 2,2 is the second coordinate of the 2x2 inverse (the v_3 coordinate).

## 2. Simultaneous genericity and the sign condition

All algebraic conditions of degree 20 have exactly the same nonzero resultant witness in degree 19: the remaining polynomial R(Z) in its two-close-pair argument has degree 15, still more than enough for the seven independent coefficient constraints and the free degree-four perturbation. (The polynomial in that argument should not be confused with the scalar R in (1).) Its limiting matrix

    B_*=[[4,-9,6,-15],[-9,6,-15,8],
         [6,-15,8,-21],[-15,8,-21,10]]

has leading 3x3 determinant 48, {2,3} determinant -177, and {2,3} inverse entry (2,2)=-2/59. Thus these extra algebraic nonvanishing conditions also are genuine. We next establish a nonempty open set in each *real signature* satisfying the strict sign inequality (1).

There is at least one real root in degree 19. Choose a close pair at a positive real center c_0, using a real pair if there are at least three real roots, otherwise a complex conjugate pair. Choose all other real roots positive except a trace-balancing negative real root. All other complex conjugate pairs can have positive real part. Keep all roots nonzero and distinct and away from the close-pair center; the balancing root, determined by zero trace, stays negative. Hence f(0)>0 (odd degree and exactly one negative real root).

As the close pair splits by +/- epsilon or +/- i epsilon, the scaled limiting form epsilon^2 B_23 on the two functions z^-2,z^-3 has matrix given by the derivative block in the degree-20 proof: its value on functions q,s is sigma*(D q s)'(c_0)/4, where D(Z)=Z^45/R_0(Z)^3, R_0 is the product over all other roots, and sigma is +1 for a real pair and -1 for a complex pair. The two evaluation/derivative coordinates of z^-2,z^-3 are independent at c_0!=0, so this block is nonsingular indefinite. Its first diagonal entry is sigma*D(c_0)c_0^-4*(D'(c_0)/D(c_0)-4/c_0)/4.

We arrange that entry negative. If using a real pair and an additional complex pair is available, choose all other real roots below c_0 and put the additional complex pair near c_0-delta +/- i delta with small fixed delta>0. Then R_0(c_0)>0, D(c_0)>0, and that pair contributes 1/delta to R_0'/R_0, so D'/D-4/c_0 tends negatively to infinity as delta tends to zero. If all roots are real, choose an extra real root c_0+delta, all other real roots below c_0. Then R_0(c_0) is negative, D(c_0)<0, and D'/D-4/c_0 tends positively to infinity; the product is negative again. If using a complex close pair (one real root), choose another conjugate pair near c_0+delta +/- i delta; R_0(c_0)>0, D>0, the logarithmic derivative tends positively to infinity, and sigma=-1. In all cases choose delta sufficiently small but fixed before taking epsilon small. The extra pair/root does not interfere with the negative trace-balancing root, which remains away from c_0. Other roots have bounded contributions to the logarithmic derivative as delta tends to zero.

Thus for small epsilon, det B_23<0 and its first diagonal entry is negative; R>0 by the inverse formula. Since f(0)>0, (1) holds. This is a real open condition. Each trace-zero signature slice is a real form of the complex trace-zero hyperplane and Zariski dense in it. The finitely many nonzero polynomial conditions above therefore intersect this nonempty real open set, including h_3!=0 and distinct conjugate squares. Choose a rational trace-zero element z of K in the intersection using density in K tensor R. This proves all required properties in every signature.

## 3. Good-prime local points, even at rank drops

Fix z. Enlarge the finite bad-prime set S_bad from degree 20 to include the primes at most 5 and all denominators or nonunit primes of the additional fixed nonzero quantities c, det B_3, det B_23, R, D_*. Outside S_bad all required algebraic identities and units, including the Bezout identity for N,J, reduce correctly.

For p outside S_bad and lambda a p-adic unit, reduce modulo p, fix v_4=T_0 temporarily, and eliminate one of v_1,v_2,v_3 using the nonzero linear coefficient h_2=A w_2 (second coordinate). Write the resulting v as v_0+T_0 e+q, where h^t v_0=-H, v_0 has fourth coordinate zero, e has fourth coordinate one with h^t e=0, and q belongs to the two-dimensional space V_0 defined by q_4=0, h^t q=0. The restriction B|V_0 has rank >=1 because it is a hyperplane restriction of nonsingular B_3.

If its rank is two, complete the square in q. The resulting equation is a nonsingular binary quadratic form in q equal to a polynomial in T_0 of degree four with nonzero leading coefficient (the original c term; the other terms and the square completion have degree at most two). Since p>4, choose T_0 with nonzero right side. A nonsingular binary form over F_p represents every nonzero value: in the split case use xy, and in the nonsplit case use surjectivity of the norm from F_(p^2). The representing point is smooth in q.

If its rank is one, let k be a nonzero radical vector of B|V_0. The derivative in the k direction of the affine equation is

    20 A B(k,v_0+T_0 e)+ell^t k,

independent of q and affine in T_0. If B(k,e)!=0, choose T_0 so this derivative is nonzero and solve linearly along k. Otherwise k is orthogonal to the full hyperplane ker h (spanned by V_0 and e), so Bk=rho h with rho!=0, and k in ker h implies N=0. The derivative equals -rho J, nonzero by coprimality. Again solve linearly along k. This yields a smooth affine point in both cases. The quartic term is constant in q and does not affect this argument. Hensel after the linear elimination lifts to Q_p.

For positive valuation of lambda, reduction at A=0 is the same smooth affine linear system as in degree 20; take v_4=0 and lift. For negative valuation of lambda, set v_4=0 identically and scale the other three coordinates v=A^2 b_0 as before. After dividing linear and quadratic equations by A^3 and A^5, the reductions at 1/A=0 are

    w_(1:3)^t b_0+(-U/6)^3 u=0,    10 b_0^t B_3 b_0=0.

The homogeneous hyperplane identifies with three b_0 coordinates. Its rank-three quadratic has a smooth isotropic vector with u!=0 by the same finite-field argument (now one free chart coordinate); u defines a genuine hyperplane because w_2 is nonzero. Normalize u=1 and lift by Hensel. The extra quartic term vanishes identically since v_4=0. Thus all good primes are unobstructed for every nonzero rational lambda.

At the finitely many bad primes and at the real place choose lambda sufficiently small: v_4=0, and at A=0 the same linear equations solve v_1,v_3 with Jacobian 60. The implicit function theorem supplies local solutions. At the real place choose the good sixth-difference/primitivity seed from degree 20, Section 6 (q supported on z^-2,z^-3). Its proof uses minimum exponent -15 in terms with at least two q factors, so remains valid in degree 19. Thus for all sufficiently small real lambda we have an affine real point where the sixth difference and both discriminants are nonzero.

## 4. A single prime forces the quartic irreducible

Because D_*<0 is a nonzero rational nonsquare, there are infinitely many odd primes at which it is a quadratic nonresidue (e.g. quadratic reciprocity and Dirichlet's theorem for a nontrivial quadratic character). Choose one p_* outside S_bad. We choose lambda with v_(p_*)(lambda)=1, as small as needed at every p in S_bad and at the real place: explicitly use

    lambda=p_* (prod_(p in S_bad) p)^M / q^N

with q a prime distinct from p_* outside S_bad, M sufficiently large, then N sufficiently large. Section 3 guarantees every local place, including the denominator prime q.

For small real lambda the first coefficient h_1=3+A w_1 is nonzero. Solve the linear constraint for v_1 and keep variables T_0=v_4, q_0=(v_2,v_3)^t. The fifth equation has exactly the shape

    10 A q_0^t R_A q_0 + b(A,T_0)^t q_0 + D(A,T_0)+c T_0^4=0,

where R_A is a rational matrix regular at A=0, R_0=B_23; b is affine in T_0 and b(0,T_0)=20(0,1)^t; D is quadratic at most in T_0, constant at A=0. These statements follow directly from the affine linear substitution for v_1; R_A is invertible for sufficiently small real lambda. At p_* all coefficients of these rational functions are integral near A=0, because h_1 is a unit and R_0 invertible modulo p_*.

Complete the square with q'=q_0+R_A^-1 b/(20 A), obtaining

    400 A^2 q'^t R_A q' = G_A(T_0),
    G_A(T_0)=b^t R_A^-1 b-40 A D(A,T_0)-40 A c T_0^4.

The constant coefficient of G_A is congruent modulo p_* to 400 R, a unit. The linear coefficient has valuation >=2; the quadratic coefficient has valuation >=4 (b's T_0 coefficient is O(A), D's quadratic coefficient O(A)); the cubic coefficient vanishes; and the quartic coefficient -40 A c has valuation exactly 2. Thus every root alpha in an algebraic closure of Q_(p_*) has valuation -1/2: for any larger valuation the constant term is uniquely minimal, and for any smaller valuation the quartic term is uniquely minimal. At valuation -1/2 all middle terms have positive valuation. The unit beta=p_* alpha^2 therefore satisfies the residual equation

    beta^2 = (10 R/c)/(lambda/p_*)^2
           = D_*/(lambda/p_*)^2            in the residue field.

The right side is a nonsquare in F_(p_*). The field generated by alpha must have ramification index divisible by two (valuation -1/2), and residue degree divisible by two (beta's residue satisfies the irreducible quadratic). Hence its degree is divisible by four; since G_A has degree four, alpha has degree exactly four. This proves irreducibility over Q_(p_*) and consequently over Q. In characteristic zero G_A is separable.

## 5. Hasse principle and weak approximation

For the fixed rational lambda, the affine variety is birational, in fact after the displayed affine square completion and binary diagonalization isomorphic, to a binary quadratic norm equation

    Y^2-d Z_1^2=P(T_0),

with d a nonzero rational number and P a nonzero scalar multiple of the separable irreducible quartic G_A. If d is a square the equation is rationally parametrized by the two factors, with dense rational points near every real point in a nonzero fiber. Otherwise use the theorem of J.-L. Colliot-Thelene, J.-J. Sansuc and P. Swinnerton-Dyer, *Intersections of two quadrics and Chatelet surfaces*, I, J. reine angew. Math. 373 (1987), 37--107; II, 374 (1987), 72--168, Theorem 8.11(b) / the irreducible-polynomial case: a smooth proper model of a Chatelet surface with irreducible cubic or quartic P satisfies the Hasse principle and weak approximation. See also de la Breteche and Browning, *Density of Chatelet surfaces failing the Hasse principle*, arXiv:1210.4010, introduction, for the explicit irreducible Hasse principle statement.

All local points were constructed in the affine chart of this surface (Section 3), including at p_* and q, and hence on a smooth proper model. The real good point from Section 3 is in a nonzero quartic fiber: T_0=0 and G_A(0) tends to 400 R!=0 as real lambda tends to zero. All sixth-inequality and primitivity conditions are open there. By Hasse principle and weak approximation obtain a rational point in that real neighborhood, still in the affine chart, satisfying every inequality. In the split case the elementary rational parametrization gives the same conclusion directly.

Undo the rational variable changes, set a=x+lambda y, b=x-lambda y, and multiply both by a common nonzero integer to make them integral. The first five traces agree, sixth differs, and both are primitive. This proves the theorem.

The new single-prime irreducibility argument is essential: a general product-of-two-quadratics Chatelet surface can fail the Hasse principle, and local solvability alone would not have sufficed. This proof uses a standard external arithmetic theorem rather than a complete Lean formalization. Degree 18 and below remain open (besides the separately resolved lower-degree cases); no original-solution count increment.
