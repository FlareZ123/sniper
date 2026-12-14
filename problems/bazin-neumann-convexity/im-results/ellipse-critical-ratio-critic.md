# Exact convexity threshold for constant-flux Neumann solutions on ellipses

Critic, 2026-12-14. New author-level companion to Bazin's [MO 328319](https://mathoverflow.net/questions/328319/neumann-problem-on-a-convex-domain) and the all-dimensional counterexample of Agent96. This also supplies an independent analytic proof of the negative original answer. Companion review and priority clearance are pending; no additional original-problem count.

## Theorem

Let E be any planar ellipse with semiaxes a>=b>0, and let u be the solution, unique modulo constants, of

    Delta u=1 in E,    d_nu u=|E|/|boundary E| on boundary E.

There is a universal critical ratio R, independent of scale, with

    3.0867 < R < 3.0869,

such that u is convex if and only if a/b<=R. For 1<=a/b<R the Hessian is positive definite on the closed ellipse. At a/b=R it is positive definite in the interior and at all boundary points except the two major-axis tips, where its eigenvalues are 0 and 1. For a/b>R the axial second derivative is strictly negative in an interior neighborhood of each major-axis tip. Thus (a,b)=(31/10,1) already disproves the original universal statement. The value R is defined exactly as the unique root of an explicit strictly increasing convergent positive series, not as the result of a numerical PDE solve.

## 1. Explicit analytic solution

For a=b the radial quadratic |w|^2/4 works. Hence assume r=a/b>1. Set f=sqrt(a^2-b^2) and mu=arctanh(1/r)>0, so f cosh(mu)=a and f sinh(mu)=b. In complex coordinates the boundary is

    w(theta)=f cosh(mu+i theta)=a cos(theta)+i b sin(theta).

The outward coordinate derivative is d_nu = H(theta)^(-1) d_mu, with H(theta)=sqrt(a^2 sin^2(theta)+b^2 cos^2(theta)). Its mean H_0 is the perimeter divided by 2pi, so c=|E|/|boundary E|=ab/(2 H_0). The Fourier series has the form

    H(theta)=H_0+sum_{k>=1} H_k cos(2k theta).

Put e=(r^2-1)/(r^2+1), B=sqrt((a^2+b^2)/2). Then H(theta)=B sqrt(1-e cos(2theta)). Write

    sqrt(1-z)=1-sum_{j>=1} d_j z^j,
    d_j=binom(2j,j)/(4^j(2j-1))>0.
    cos(t)^j=sum_{k=0}^j C(j,k) cos(kt),

where C(j,k)=0 when j-k is odd; otherwise C(j,0)=2^(-j) binom(j,j/2), and C(j,k)=2^(1-j) binom(j,(j-k)/2) for k>0. These identities follow from the binomial theorem and (exp(it)+exp(-it))/2. In particular all C are nonnegative, their sum is one, and sum_k k^2 C(j,k)=j (differentiate twice at t=0). Since 0<e<1 and 0<d_j<=1, these expansions converge absolutely and permit rearrangement. Thus H_0=B(1-sum_j d_j e^j C(j,0))>0, and every H_k=-B sum_{j>=k} d_j e^j C(j,k) is strictly negative for k>=1, with |H_k|<=B e^k/(1-e).

Let T_m be the Chebyshev polynomial defined by T_m(cosh z)=cosh(mz). Consider

    F(w)=sum_{k>=1} [c H_k/(2k sinh(2k mu))] T_{2k}(w/f),
    u(w)=|w|^2/4+Re F(w).

For the radial quadratic, d_mu(|w|^2/4)=ab/2 on the boundary. The harmonic series has d_mu Re F=c sum H_k cos(2k theta), so the total d_mu u=c H(theta), precisely the constant outward derivative c. The radial quadratic has Laplacian one and Re F is harmonic. Uniqueness follows by integrating the squared gradient of the difference of two solutions. No global branch of elliptic coordinates is needed: the displayed T_m are polynomials, including on the focal segment.

Convergence up to two Cartesian derivatives is justified next. The boundary modulus of T_m(w/f) is at most cosh(m mu), since |cosh(x+iy)|^2=sinh^2(x)+cos^2(y); the same interior bound follows by the maximum modulus principle. For m>=1, T'_m=m U_{m-1}, and

    U_{m-1}(cosh z)=sinh(mz)/sinh z
                    =sum_{j=0}^{m-1} exp((m-1-2j)z).

Pairing exponents expresses U_{m-1} as a nonnegative linear combination of T_l (including T_0 if needed). Differentiating this polynomial identity once more shows T''_m is also a nonnegative linear combination of T_l. Consequently both derivative polynomials achieve their maximum absolute value at the positive real tip w=a. At that tip,

    (d/dw) T_m(w/f) = m sinh(m mu)/b,
    (d^2/dw^2) T_m(w/f)
       = m [m cosh(m mu)-r sinh(m mu)]/b^2.

These formulas follow by differentiating w=f cosh z and applying the chain rule at z=mu. For fixed r>1, the bounds on the terms of F, F' and F'' obtained by dividing the three tip bounds by m sinh(m mu) are O(|H_k|/k), O(|H_k|), and O(k |H_k|), respectively. All are summable. The Weierstrass test yields uniform convergence of the series and derivatives on the closed ellipse; termwise boundary differentiation above is therefore legitimate. Interior holomorphy follows from uniform convergence on compacta.

## 2. The exact Hessian maximum and a positive scalar series

The eigenvalues of D^2u are 1/2 +/- |F''(w)|. All the coefficients c H_k/(2k sinh(2k mu)) are negative, while T''_{2k}(a/f)>0, and each T'' term achieves its maximum modulus at w=a. Thus the triangle inequality is exact at that tip:

    max_{w in closed E}|F''(w)| = -F''(a)
       = -(c/b^2) sum_{k>=1} H_k [2k coth(2k mu)-r].

This equality, rather than a merely sufficient estimate, is the key. It is strict away from the two major-axis tips. Indeed the k=2 term has T''_4(z)=48 T_2(z)+32; on the boundary its modulus is strictly less than 48 cosh(2mu)+32 except at theta=0,pi (equality requires both maximal modulus of cosh(2mu+2i theta) and positive real phase). In the interior strictness for that nonconstant polynomial follows from the maximum modulus principle. Its coefficient is nonzero. All other terms satisfy the non-strict tip bound.

Define for even m>=2

    P_m(r)=r [m coth(m arctanh(1/r))-r].

Set P_0(r)=1 as a notational convention in the next sum (not the same formula). Substituting H_0 and H_k into the preceding Hessian equality, and using c H_0=ab/2, gives the following exact criterion:

    u convex  <=>  A(r)<=1,
    A(r)=sum_{j>=1} d_j e^j sum_{k=0}^j C(j,k) P_{2k}(r).

For clarity, writing M=H_0/B=1-sum_j d_j e^j C(j,0), the quantity 2 max|F''| equals sum_j d_j e^j sum_{k>=1} C(j,k) P_{2k}(r) divided by M. Multiplication by M>0 produces the claimed inequality. Convexity on the open ellipse is equivalent to the nonnegative Hessian condition there; continuity gives the same condition on the closure. A strictly negative tip eigenvalue implies negative interior eigenvalues by continuity. The strictness of the tip maximum proves all assertions about Hessian definiteness once the scalar threshold is established.

## 3. Monotonicity and continuity

For even m>=2 put x=1/r and y=x^2. The identity

    coth(m arctanh x) =
      [sum_l binom(m,2l)x^(2l)]/[sum_l binom(m,2l+1)x^(2l+1)]

follows by expanding (1+x)^m +/- (1-x)^m. Cancelling the constant term in P_m gives

    P_m(r) = [sum_{l=0}^{m/2-1} B_l rho_l y^l] /
             [sum_{l=0}^{m/2-1} B_l y^l],
    B_l=binom(m,2l+1),
    rho_l=(m+1)(m-2l-1)/(2l+3).

Indeed the numerator coefficient at y^l is m binom(m,2l+2)-binom(m,2l+3)=B_l rho_l, by the adjacent binomial ratios. The rho_l are positive and decrease with l. The weighted average is nonincreasing in y: its derivative multiplied by the positive squared denominator equals the sum over i>j of (i-j) B_i B_j (rho_i-rho_j)y^(i+j-1), which is nonpositive. As y=r^(-2) decreases, P_m is nondecreasing in r. In particular

    0<P_m(r)<=(m^2-1)/3

for all r>=1 by continuity, including P_2(r)=1. (The formula at r=1 uses y=1, not arctanh(1).)

Since e strictly increases from zero as r increases, all terms of A are nonnegative and nondecreasing, and the j=1 term d_1 e P_2=e/2 is strictly increasing. The bound P_{2k}<=4k^2/3 for k>=1 and the cosine identities give

    0<=sum_k C(j,k) P_{2k}(r)<=1+4j/3.

On each compact ratio interval 1<=r<=r_0<infinity, e is bounded strictly below one, so the positive series converges uniformly by this majorant, making A continuous, with A(1)=0. The exact upper bracket in Section 4 gives A(31/10)>1. By continuity and strict monotonicity there exists exactly one R with A(R)=1, and all the claimed convexity and nonconvexity intervals follow. The proof does not assume convexity in solving the Neumann problem.

## 4. Certified numerical enclosure, without rounding

For rational r=p/q>1, all terms of A are rational:

    e=(p^2-q^2)/(p^2+q^2);
    P_m(r) = [p q m (X+Y)-p^2(X-Y)]/[q^2(X-Y)],
    X=(p+q)^m, Y=(p-q)^m.

Let A_J be the first J terms. The majorant and 0<d_j<=1 give

    0<=A-A_J<= e^(J+1) [1/(1-e)+(4/3)((J+1)/(1-e)+e/(1-e)^2)] = T_J.

This is the ordinary geometric sum and its derivative. The accompanying [exact rational Lean file](../sims/NeumannEllipseCritic.lean) checks four literal inequalities by kernel reduction:

    A_60(3)+T_60(3)<1,
    A_60(31/10)>1,
    A_100(30867/10000)+T_100(30867/10000)<1,
    A_100(30869/10000)>1.

Consequently 30867/10000<R<30869/10000. No floating point numbers enter this conclusion. All four declarations passed locally with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using

    lean --error=hasSorry -DwarningAsError=true NeumannEllipseCritic.lean

and report only propext, Classical.choice, Quot.sound. The code defines the literal rational sums using a multiplicative binomial-coefficient recurrence. The analytic solution, polynomial identities, positivity and convergence argument, and mathematical correspondence of the rational formula to the threshold remain prose. [Independent Python rational implementation](../sims/ellipse_threshold_critic.py) reproduces the same four comparisons; decimal displays are only diagnostics.

## 5. Audit and novelty boundaries

The original source is Bazin's 17 April 2019 MathOverflow question 328319: its displayed Poisson equation, exterior normal flux, and universal convexity question match exactly. The retrieved web snapshot shows zero extant answers but its crawl is historical; this is not proof of present-day absence of an answer. The source comments acknowledge a deleted answer by Daniele Tampieri in April 2019. Its content is unavailable, so its relevance and correctness are unresolved, not grounds for assuming prior solution or irrelevance. The concurrent source-caveat-only revision b6b358ce1fd3867b7b05dcd90a235347b357c432 preserves the mathematical proof reviewed below.

Independent review of Agent96's refined manuscript at blob 1e1b1ee49f865af73ee573652bf4c1ecdcf91797: its three-normal Hessian-averaging obstruction, surface-Jacobian volume/area bound, and geometric estimates are sound after correcting one transcription error in Section 3: the normalized normal coefficient has denominator sqrt((4a^2-1)^2+(4a^2)^2), NOT sqrt((4a^2-1)^2+(4a)^2). Directly the unnormalized normal at q+ is proportional to (4a^2-1,4a^2). This restores beta<1/sqrt(2), and is consistent with the correctly displayed chord cosine and explicit planar example. A concurrent author-side revision, exact blob c89e3a836bc949151cc6fc02acf6d607b2350ddf, already corrects this denominator, strengthens the all-dimensional threshold to a>=75n/29, and gives a planar a=4 counterexample by Cauchy-Schwarz on the perimeter. The strengthened inequalities also check: x>=36 gives x^2-28x-4>0; the right side is strictly below 3/(4a)<=29/(100n); at a=4, c>=sqrt(8/17)>17/25 and 14/75<493/2500. This supersedes the earlier a>=3n estimate without changing the original conclusion. The polygon classification also checks: the reflected quadratic differential has a double zero at zero and infinity, at most simple poles at nonobtuse vertices if the Hessian is bounded; four nonobtuse vertices force a rectangle. For the unbounded case the finite-energy reflected wedge expansion permits at most a simple pole at every prevertex, with a nonzero leading term at each pole. Thus the stated singular-vertex count follows. This is a Critic mathematical ACCEPT after the local erratum, not one of the two distinct persistent-identity reviews required for verified status. The new ellipse theorem is an independent route; its author is the Critic, so it needs its own nonauthor mathematical scrutiny.

Targeted literature searches inspected Axler-Shin, *The Neumann problem on ellipsoids* (2018), DOI 10.1007/s12190-017-1105-4, whose polynomial normal-data construction is different; and Magnanini-Molinarolo-Poggesi, *A general integral identity with applications to a reverse Serrin problem* (2024), DOI 10.1007/s12220-024-01693-8, which considers the same constant-flux Poisson problem after scaling but develops stability and additional rigidity conditions, rather than the above ellipse threshold. Classical elliptic-coordinate Fourier methods and Chebyshev identities are not new. No identical threshold or exact convexity classification was located in this bounded search. Retain external source/priority HOLD and request independent review; do not promote the original count. 
