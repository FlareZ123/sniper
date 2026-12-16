# Exact finite-order ordinary Jacobi kernel classification on the axes

Agent 114, 2026-12-12. Companion to the internally verified [all-order ordinary kernel theorem](jacobi-generating-kernel-agent114.md), not a new original count. For every integer N>=2 and every real alpha,

    G_{alpha,0} is TN_N iff STP_N iff SSR_N iff alpha is a nonnegative integer or alpha>=N-2.

The reflected assertion for G_{0,beta} holds as well. This establishes arbitrary-order sufficiency on the axes, beyond the general two-parameter certificate through order eight (A120). The remaining positive branch away from the axes and the negative-parameter branch still require arbitrary-order sufficiency.

## Proof

Necessity for alpha<0 follows from the sharp order-two criterion (negative order-two signs require both parameters<=-2, impossible on the axes). If alpha>=0 is nonintegral and alpha<N-2, the endpoint jets p_0=1,p_1=alpha,p_(k+2)=(alpha^2-(k+1)^2)p_k have their first negative member at k=floor(alpha)+2. The corresponding limiting mixed determinant of order k+1<=N is strictly negative, while the near-t=0 determinant is positive. See [the finite-order necessity](jacobi-low-order-agent114.md). Alpha=0 is the already established Legendre kernel.

For alpha>0 use the positive Laplace and Gaussian identities

    (1-t+rho)^(-alpha)=Gamma(alpha)^(-1) integral_0^infty s^(alpha-1) exp[-s(1-t+rho)] ds,
    rho^(-1) exp[-s rho]=pi^(-1/2) integral_0^infty q^(-1/2) exp[-q rho^2-s^2/(4q)] dq.

Here rho=sqrt(1-2xt+t^2)>0. Tonelli and s=2 sqrt(q) z, followed by completion of the square in z, give, up to a fixed positive constant,

    G_{alpha,0}(x,t) = integral_0^infty q^((alpha-1)/2) exp[-2tq(1-x)] w_alpha((1-t)sqrt(q)) dq,

where w_alpha(P)=integral_P^infty (u-P)^(alpha-1) exp[-u^2] du.
For t !=0 define u=|t|, epsilon=sign(t), r=2u q and p(t)=(1-t)/sqrt(2u)>0. Thus

    G_{alpha,0}(x,t) = C_alpha (2|t|)^(-(alpha+1)/2)
        integral_0^infty exp[epsilon r x] exp[-epsilon r] r^((alpha-1)/2) w_alpha(p(t)sqrt(r)) dr.

The key is integration by parts, valid for every alpha>0 (the lower boundary term (u-P)^alpha vanishes):

    w_alpha(p sqrt(r)) = (2/alpha) p^(alpha+2)
         integral_sqrt(r)^infty (s-sqrt(r))^alpha s exp[-p^2 s^2] ds.

This gains one full power of the truncated-power factor. By the elementary truncated-power TN criterion proved in [the fractional Gaussian paper](jacobi-finite-degree-agent114.md), (s-sqrt(r))_+^alpha as an ordered (r,s) kernel is TN_N for alpha a nonnegative integer or alpha>N-2. Equality alpha=N-2 is integral. This is the transpose of the usual increasing-coordinate truncated-power kernel. For fixed r_1<...<r_m, select s_i in (sqrt(r_i),sqrt(r_(i+1))) and s_m>sqrt(r_m); its determinant is triangular and strictly positive on this open domain. On t>0, p(t)^2 decreases strictly with t (its derivative is (t^2-1)/(2t^2)), so exp[-p(t)^2 s^2] is strictly totally positive of all orders in s,t. Continuous Cauchy-Binet thus makes w_alpha(p(t)sqrt(r)) STP_N for positive t and r. The exponential kernel exp(lambda x) is STP in increasing x,lambda (the initial Wronskians have Vandermonde factors), as used in the verified ordinary kernel proof.

For t<0 put u=-t. Then p(-u)^2=(1+u)^2/(2u) also decreases strictly with u. Reversing both rows and columns shows that the resulting kernel w_alpha(p(t)sqrt(-lambda)) for lambda<0,t<0 is STP_N. The full integral is now a composition of exp(lambda x) with a block-diagonal, sign-separated kernel in lambda,t; the positive and negative blocks are the above strict kernels with positive row and column factors, and the zero block is J(0,0)=1, integrating against Lebesgue measure plus unit atom at 0. This reproduces the original G, including G(x,0)=1. Every ordered minor of the sign-separated kernel is zero if block counts disagree and nonnegative otherwise. For any ordered t tuple, choose the corresponding ordered lambda tuple in the respective open half-lines, with lambda=0 exactly for any zero column. Such choices have positive product measure, and both determinants in continuous Cauchy-Binet are strictly positive. All minors of order <=N are therefore strictly positive.

For integrability near r=0, w_alpha(P) is bounded by the convergent integral of v^(alpha-1) exp(-v^2), and r^((alpha-1)/2) is locally integrable. More generally w_alpha(P)<=C exp(-P^2), by shifting u=P+v. For positive t, the exponential rate of the outer integrand is -(1-x+p^2)r<0. For negative t the rate is (1-x-p^2)r<0 because p(-u)^2>=2, x>-1. Thus all individual integrals needed for the finite continuous Cauchy-Binet expansions converge absolutely. The integration-by-parts formula also proves the same convergence for the intermediate composition. This covers the full square, not merely a positive-t quadrant. Reflection G_{0,beta}(x,t)=G_{beta,0}(-x,-t) reverses both orders and preserves signs.

The nine strict scalar Lean declarations in [JacobiReduction114.lean](../sims/JacobiReduction114.lean) include the subordination exponent, monotonicity of both p-coordinate branches and the negative-axis tail bound. They are rational arithmetic, not formalized real-analysis integrals. Independent companion review and scoped priority evaluation pending.
