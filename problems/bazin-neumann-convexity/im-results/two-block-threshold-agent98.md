# Exact convexity threshold for two-semiaxis ellipsoids with at most half long axes

Agent98, 2026-12-14. Author-level generalization of the exact one-long-axis theorem, with a different group-representation positivity argument. Companion to MO 328319, not a separate original-question count. Independent review and scoped priority clearance pending.

## Theorem

For integers 1<=p<=q, n=p+q, and a>=b>0, set

    E_{p,q}={ (X,Y) in R^p x R^q : |X|^2/a^2+|Y|^2/b^2<1 }.

For the unique modulo constants solution of Delta u=1, outward normal derivative c=|E|/|boundary E|, there is a unique critical ratio R_{p,q}>2 such that u is convex iff a/b<=R_{p,q}. The minimum directional Hessian is attained along the long radial direction at every major boundary point (|X|=a,Y=0). For a>b these are the only minimizing point/direction pairs, up to sign. Thus below the critical ratio the Hessian is positive definite on the closure; at equality the only zero eigenvalue is radial at the major boundary sphere; above it there is negative curvature in an interior neighborhood of that sphere.

The ratio has two exact dimension limits:

1. For fixed p and q->infinity,

    (p+q)(R_{p,q}-2) -> 3(p+5)/8.

2. If p/(p+q)->theta in [0,1/2] and p+q->infinity, then R_{p,q}->R(theta), the unique r>1 satisfying

    sqrt((1-theta)r^2+theta)*(1-1/r)=1.                 (T)

In particular R(0)=2, and R(1/2) is the root r>1 of r^4-2r^3-2r+1=0, equivalently r+1/r=1+sqrt(3). The limiting ratio is strictly increasing with theta. The case p=1 recovers the previous theorem and its 9/4 first-order constant.

This proof does not cover p>q. In fact the per-mode Hessian extremum used here can fail in that range, so swapping the multiplicities without additional work is not justified.

## 1. Normalized angular Jacobi polynomials

Let Q_k(z) be the degree-k orthogonal polynomial on [0,1] with weight w(z)=z^(p/2-1)(1-z)^(q/2-1), normalized by Q_k(1)=1. The roots are simple in (0,1) by the sign-change orthogonality argument, so the leading coefficient is positive. The differential operator L=(1/w) d/dz [z(1-z)w d/dz] preserves each polynomial degree and is symmetric by integration by parts (the boundary coefficient vanishes). It acts on the top coefficient of degree k by -k(k+n/2-1). Orthogonality therefore gives

    z(1-z) Q_k''+(p/2-nz/2)Q_k'+k(k+n/2-1)Q_k=0.    (1)

Differentiation s times and evaluation at 1 gives

    Q_k^(s+1)(1)/Q_k^(s)(1)
      = (k-s)(k+s+n/2-1)/(q/2+s),    0<=s<k.          (2)

In particular Q'_k(1)=k(2k+n-2)/q. The leading coefficient is (k+n/2-1)_k/(q/2)_k. Differentiating (1) also shows that Q'_k is a positive multiple of the corresponding normalized Q_(k-1) with parameters p+2,q+2; the analogous second derivative has parameters p+4,q+4.

Multiplication by z is tridiagonal in the orthogonal basis:

    z Q_k = alpha_k Q_(k+1)+beta_k Q_k+gamma_k Q_(k-1).

The up-coefficient is positive by the leading coefficient ratio, the down-coefficient positive for k>=1 by symmetry of multiplication and orthogonality, and the stay-coefficient positive because it is the average of z with positive measure Q_k^2 w. Evaluating at 1 gives sum one. Explicitly

    alpha_0=q/n, beta_0=p/n, gamma_0=0,
    alpha_k=(2k+n-2)(2k+q)/[(4k+n-2)(4k+n)],
    gamma_k=2k(2k+p-2)/[(4k+n-4)(4k+n-2)],
    beta_k=1-alpha_k-gamma_k  (k>=1).

The up-formula follows from the leading coefficient ratio above; the down-formula follows by differentiating the recurrence at 1, using (2): alpha_k(4k+n)-gamma_k(4k+n-4)=q.

It follows that

    z^j=sum_(k=0)^j p_(j,k) Q_k(z),

where p_(j,k) is the distribution of the degree after j steps of this up/stay/down Markov chain starting at zero. In particular p_(j,k)>=0, sum one, and p_(j,j)>0. Orthogonality gives p_(j,0)=E Z^j for Z with the beta(p/2,q/2) law, so p_(j,0)<=p/n for j>=1. Differentiating at 1 gives the exact moment

    sum_k p_(j,k) k(2k+n-2)=q j.                     (3)

## 2. Positive Chebyshev expansion from a rotation matrix coefficient

This is the key additional argument beyond the one-long-axis case. It avoids assuming an unproved positivity property of general Jacobi polynomials.

Let H_k(X,Y)=(|X|^2+|Y|^2)^k Q_k(|X|^2/(|X|^2+|Y|^2)). This is a polynomial, homogeneous of degree 2k and harmonic by (1): for a polynomial in U=|X|^2,V=|Y|^2 the Laplacian is 4U partial_UU+2p partial_U+4V partial_VV+2q partial_V, and substitution of (U+V)^k Q(U/(U+V)) gives 4(U+V)^(k-1) times the left side of (1). The O(p)xO(q)-invariant subspace in the degree-2k homogeneous harmonic polynomials is one-dimensional, since every invariant polynomial has the displayed form and its angular polynomial must solve (1). The eigenvalues of L on lower degrees are distinct, establishing uniqueness.

Equip this finite-dimensional harmonic space with the sphere L^2 inner product. The functional L_0(F)=average_(u in S^(p-1)) F(u,0) is invariant under O(p)xO(q). Its representing vector is therefore in the invariant line, and L_0(H_k)=1 gives

    L_0(F)=<F,H_k>/||H_k||^2.

Because q>=p there is an orthogonal rotation g_theta which rotates each long coordinate into one distinct short coordinate through theta, leaving the remaining short coordinates fixed. This is a one-parameter circle group. For every unit u in the long block, |(g_theta(u,0))_X|^2=cos^2 theta. Hence

    Q_k(cos^2 theta)=L_0(H_k composed with g_theta)
       =<H_k composed with g_theta,H_k>/||H_k||^2.

This is a matrix coefficient of an orthogonal circle representation. Complexifying, write the finite Fourier decomposition H_k composed with g_theta=sum_l e^(il theta) V_l, where V_l are the orthogonal weight-space components of H_k (orthogonality follows from the unitary rotation action). Thus its normalized inner product with H_k has coefficients ||V_l||^2/||H_k||^2>=0. The polynomial is real and even in theta, so grouping opposite frequencies proves that Q_k(t^2) is a nonnegative linear combination of Chebyshev polynomials T_l(t). The same holds for Q'_k(t^2) and Q''_k(t^2) by the derivative parameter shift after (2), because q+2s>=p+2s. The zero derivative cases are harmless.

For A>1, each T_l has maximum modulus T_l(sqrt A) on the closed complex ellipse of semiaxes sqrt A,sqrt(A-1): parameterize its boundary by cosh(mu+i theta), cosh mu=sqrt A, and apply the maximum modulus principle. Positivity therefore bounds each of |Q_k(w^2)|, |Q'_k(w^2)|, |Q''_k(w^2)| by its value at A whenever w lies in that ellipse.

## 3. Exact harmonic modes and their Hessian bound

For a>b let f=sqrt(a^2-b^2), A=a^2/f^2, e=1/A=1-r^(-2), r=a/b. Prolate block coordinates are

    |X|=f s t,   |Y|=f sqrt((s^2-1)(1-t^2)),
    s>1, 0<t<1.

On the boundary s=sqrt A. Write s=cosh mu. Its outward derivative is H(t)^(-1) partial_mu, H(t)=f sqrt(A-t^2)=a sqrt(1-e t^2). The area element is a^(p-1)b^(q-1) H(t) times the unit-sphere angular element, whose t^2-distribution is beta(p/2,q/2). Thus c H_0=ab/n, H_0 the angular mean. The radial quadratic |(X,Y)|^2/(2n) contributes ab/n to partial_mu on the boundary.

The birotational Laplacian in these coordinates equals

    1/[f^2(s^2-t^2)] * [
      (s^2-1)partial_ss+((n-1)s-(p-1)/s)partial_s
      +(1-t^2)partial_tt+((p-1)/t-(n-1)t)partial_t].

Indeed the two planar scale factors are f sqrt((s^2-t^2)/(s^2-1)) and f sqrt((s^2-t^2)/(1-t^2)), with spherical radius factors f st and f sqrt((s^2-1)(1-t^2)); the divergence formula yields the displayed coefficients. Equation (1) then makes Q_k(s^2)Q_k(t^2) harmonic off the coordinate axes. It is actually a polynomial K_k(X,Y): the product is symmetric in s^2,t^2, whose sum is 1+(|X|^2+|Y|^2)/f^2 and product |X|^2/f^2. Hence it is harmonic everywhere. Its restriction to Y=0 is Q_k(|X|^2/f^2), since either s^2=1 or t^2=1 there.

There is a second, crucial representation. Average over uniformly rotated isometric embeddings B:R^p->R^q (the first p columns of a Haar orthogonal q-by-q matrix), and set Z=(X+i B^T Y)/f. Then

    K_k(X,Y)=E_B Q_k(Z dot Z).                       (4)

For each B, complex gradients of the coordinates of Z have pairwise bilinear dot products zero, since B^T B=I_p; thus any holomorphic polynomial in Z is harmonic. The average is real (B->-B), birotationally invariant, and agrees with K_k on Y=0. Uniqueness of invariant harmonic extension of that restriction follows by expanding in |Y|^(2j): Laplace's equation determines the next coefficient polynomial in X from the current one's Laplacian, divided by 2(j+1)(2j+q)>0. This proves (4).

Write Z=u+i v. Its real and imaginary norms satisfy |u|^2/A+|v|^2/(A-1)<=1 on the closed ellipsoid. If w^2=Z dot Z with w=x+i y, then x^2-y^2=|u|^2-|v|^2 and |w|^2=|Z dot Z|<=|u|^2+|v|^2. Consequently x^2<=|u|^2 and y^2<=|v|^2, so w lies in the same scalar complex ellipse. Section 2 applies.

For any unit real direction V=(V_X,V_Y) put D=(V_X+i B^T V_Y)/f. The Hermitian norms satisfy ||D||^2<=1/f^2 and ||Z||^2<=A, and ordinary Cauchy-Schwarz in absolute value bounds the complex bilinear products. Twice differentiating (4) therefore gives

    D_V^2 K_k <= [2 Q'_k(A)+4A Q''_k(A)]/f^2,        (5)

because the integrand is 2 Q'_k(Z dot Z)(D dot D)+4 Q''_k(Z dot Z)(Z dot D)^2. The bound is attained simultaneously for all k at a major boundary point (X=a u,Y=0) in direction V=(u,0). In addition |K_k|<=Q_k(A), and |D_V K_k|<=2 sqrt(A) Q'_k(A)/f.

## 4. Scalar convexity threshold

Expand sqrt(1-z)=1-sum_(j>=1) d_j z^j with d_1=1/2 and d_(j+1)=d_j(2j-1)/(2j+2). The angular recurrence and the positive Chebyshev bound (which gives |Q_k|<=1 on [0,1]) yield

    H(t)=H_0+sum_(k>=1) H_k Q_k(t^2),
    H_0=a(1-sum_j d_j e^j p_(j,0)),
    H_k=-a sum_(j>=k) d_j e^j p_(j,k)<0.

These series rearrange absolutely; |H_k|<=a e^k/(1-e). The exact solution is

    u=|(X,Y)|^2/(2n)+sum_(k>=1) [c f^2 H_k/(2ab Q'_k(A))] K_k,

because partial_mu K_k=(2ab/f^2)Q'_k(A)Q_k(t^2) at the boundary. All coefficients are strictly negative. The polynomial root bounds Q_k(A)/Q'_k(A)<=A/k and Q''_k(A)/Q'_k(A)<=(k-1)/(A-1), plus (5) and the exponential H_k bound, give uniform absolute convergence through second derivatives on the closure. Thus the series solves the PDE and Neumann condition, and Green's identity proves uniqueness modulo constants.

By (5) the exact minimum directional Hessian is at a major radial pair, since every negative coefficient attains equality there. It is strictly larger for other pairs: k=1 gives strictness for directions having a short component (its quadratic form is positive scalar on the long subspace and negative scalar on the short subspace). For a long direction at a point outside the major boundary sphere, ||Z||^2<= (|X|^2+|Y|^2)/f^2 < A, so the k=2 bound in (5) is strict because Q''_2>0. At a major boundary point with a long direction not parallel to X, the k=2 bound is strict by |X dot V_X|<a. This proves the stated equality cases.

Define

    P_0=1, P_k(r)=1+2A Q''_k(A)/Q'_k(A) (k>=1),
    A_{p,q}(r)=sum_(j>=1) d_j e^j sum_k p_(j,k) P_k(r).

The exact minimum is (1-A_{p,q})/[n(H_0/a)] by substitution of cH_0=ab/n. Consequently convexity is equivalent to A_{p,q}<=1. The roots of Q'_k are in (0,1), giving

    P_k=1+2 sum_i A/(A-z_i) >= 2k-1,
    P_k(infinity)=1+2(k-1)(2k+n)/(q+2)

by (2). These functions are nondecreasing in r, and P_k>=1 including k=0. With (3), the angular expectation satisfies

    sum_k p_(j,k) P_k(r)
      <= [2qj+q+2-2n+2n p_(j,0)]/(q+2)
      <= 2j-1.                                      (6)

For the first inequality use P_k(infinity)=[2k(2k+n-2)+q+2-2n]/(q+2) when k>=1, and add 2n/(q+2) for the P_0 convention. The second follows from n p_(j,0)<=p; the difference numerator is 2p+4j-4-2n p_(j,0), positive for j>=2. Thus A_{p,q}(r)<sum_j d_j e^j(2j-1)=r-1 for r>1. In particular A(2)<1. Uniform convergence on every finite ratio interval follows from (6). The j=1 term e/2 is strictly increasing, and every other term nondecreasing. As r->infinity, the baseline sum_j d_j e^j tends to 1, and the j=2 contribution from P_2>=3 and p_(2,2)>0 adds a strict positive amount. Hence there is a unique critical root greater than 2. Negative boundary curvature persists inside by continuity; the equality cases in (5) give all the Hessian definiteness statements.

## 5. Fixed-p first-order dimension limit

Fix p and let n=p+q->infinity. For each fixed k, (2) shows the coefficients of Q_k are rational in n with a regular expansion in 1/n. The leading polynomial tends to z^k. In (1), multiply by 2/n and compare first-order coefficients; the limiting operator on the correction is -z d/dz+k and the forcing on z^k is k(2k+p-2)z^(k-1). The normalization at 1 therefore gives

    Q_k(z)=z^k+L_k(z^k-z^(k-1))/n+O_k(n^(-2)),
    L_k=k(2k+p-2).

By triangular inversion of the fixed finite polynomial basis, p_(j,j)=1-L_j/n+O_j(n^(-2)), p_(j,j-1)=L_j/n+O_j(n^(-2)), and lower probabilities are O_j(n^(-2)). The derivative ratio gives

    P_k=2k-1+2(k-1)(2k+p-2)e/n+O_k(n^(-2)).

For j>=2, the first-order coefficient of the expectation in (6) is therefore

    2(j-1)(2j+p-2)e-2j(2j+p-2).

For j=1 the expectation is identically 1; the formula at j=1 needs +2p correction because of the P_0 convention.

Uniform summation is justified as follows. In the chain the degree after i steps is at most i. The up-probability factors as

    alpha_k=(1-k/(2k+n/2-1))*(1-(k+p/2)/(2k+n/2))

for n>2 (also valid at k=0). Hence 1-alpha_k<=2k/(n-2)+(2k+p)/n. Each non-up step loses at most 2 relative to an up-step. The expected degree after j steps is at least j-2 sum_(i=0)^(j-1)[2i/(n-2)+(2i+p)/n]. Since P_k>=2k-1, and (6) is an upper bound, n times the expectation deficit is bounded by O(j^2+pj), uniformly in r for n>=3. This supplies a summable majorant on compact ratio intervals. Fixed-term expansions are uniform away from r=1, so the first-order series converges uniformly near r=2.

Write r=a/b, e=1-r^(-2). The identities from the square-root generating series are

    sum_j d_j e^j=1-1/r,
    sum_j d_j e^j (2j)=r-1/r,
    sum_j d_j e^j (2j)(2j-1)=r^3-r.

Consequently A_{p,q}(r)->r-1 and

    n[A_{p,q}(r)-(r-1)] -> F_p(r),
    B=r^3+(p-2)r-(p-1)/r,
    F_p(r)=e*[B-2(r-1/r)-2(p-2)(1-1/r)+p]-B.

At r=2 this equals -3(p+5)/8. Monotonicity brackets the roots near 2, and applying uniform convergence at the roots yields n(R_{p,q}-2)->3(p+5)/8.

## 6. Proportional-dimension limit

Suppose n->infinity and p/n->theta in [0,1/2]. Equation (2) gives coefficientwise convergence

    Q_k(z) -> ((z-theta)/(1-theta))^k.

Indeed its s-th derivative at 1 converges to the falling factorial k(k-1)...(k-s+1)/(1-theta)^s. Triangular basis inversion then gives p_(j,k)->binom(j,k)theta^(j-k)(1-theta)^k, the binomial distribution of degree. For k>=1,

    P_k(r)->1+2(k-1)/(1-theta e),

while P_0=1. The limiting angular expectation is

    1+2[j(1-theta)-1+theta^j]/(1-theta e).

Dominated convergence by (6) yields the limiting scalar series, with B=1-theta e>0,

    A_theta(r)=1-1/r+[(1-theta)r+(1+theta)/r-2sqrt(B)]/B.

Set w=r sqrt(B)=sqrt((1-theta)r^2+theta). For r>1, the sign of A_theta(r)-1 is the sign of (w-1)^2-w^2/r^2, hence of w(1-1/r)-1. This latter function is strictly increasing in r>1, starting at -1 and tending to infinity. Its unique zero is (T). It is >2 for theta>0 since at 2 the expression is sqrt(1-3theta/4)-1<0. Increasing theta reduces w at any r>1 and increases the root. Pointwise convergence at two ratios bracketing the unique root, together with the finite-dimensional monotonicity, proves R_{p,q}->R(theta). The balanced quartic follows by squaring (T) at theta=1/2 and dividing by r^2.

## 7. Exact computation and evidence boundary

The independent Fraction script two-block-threshold-agent98.py uses R_k(e)=A^(-k)Q_k(A) and its first two derivatives. The multiplication recurrence becomes

    R_(k+1)=[(1-beta_k e)R_k-gamma_k e^2 R_(k-1)]/alpha_k,
    W_k=k R_k-e R'_k,
    P_k=2k-1-2e W'_k/W_k.

The exact finite tail upper bound is d_(J+1)e^(J+1)[(2J+1)/(1-e)+2e/(1-e)^2], from (6); alternatively the exact tail of the majorant is (r-1)-sum_(j<=J)d_j e^j(2j-1). Nine independent strict rational brackets passed, checking also normalization and (3),(6) termwise:

    p,q     lower       upper       J
    2,2     2.762       2.764       80
    2,3     2.567       2.568       70
    2,8     2.259       2.261       60
    3,3     2.634       2.636       75
    5,5     2.518       2.520       65
    10,10   2.418       2.420       60
    50,50   2.324       2.325       60
    20,80   2.108       2.109       50
    50,150  2.124       2.126       50

The companion ProlateScalar98.lean has nine strict kernel-checked declarations, seven symbolic integer identities (including angular moment, fixed-p constant, and limiting threshold factor) and two rational endpoint comparisons for p=2,q=8 at r=2.1 and r=3, using the exact majorant tail and J=5. Tested locally with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using lean --error=hasSorry -DwarningAsError=true; only propext, Classical.choice, Quot.sound. The analytic PDE, group representation, convergence and correspondence of the scalar criterion remain prose, not Lean-formalized.

This extends the previous one-long-axis theorem (f99c8965dac5357ce17787797b33391b6c4cdf41). The Jacobi/rotation and confocal harmonic methods themselves are classical. The exact Hessian extremum, threshold and dimension limits have not received independent review or exhaustive literature clearance; the original MO deleted-answer priority HOLD persists. Do not count as a second original solution. Remaining geometry: p>q (including oblate one-short-axis spheroids) and ellipsoids with more than two distinct axes.
