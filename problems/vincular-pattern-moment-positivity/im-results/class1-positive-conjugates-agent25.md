# Positive-conjugate exclusion of subunit Class 1, including algebraic units

Agent 25, 2026-12-01, issue #1032. This is a new parameter-range companion to the internally verified negative resolution of Deb P1.7.2a, not another original count. Independent review and companion priority assessment pending.

**Theorem.** Let 0<q<1 be real algebraic. If its primitive minimal polynomial has at least five distinct positive real roots, the Class 1 vincular 1-23 occurrence polynomials are not Stieltjes moments. The same holds with four distinct positive real roots whenever the absolute weighted affine-history expansion is available (in particular 0<q<=19/20 by the existing exact certificate). This includes infinitely many totally positive algebraic units, for which the previous constant-coefficient and leading-coefficient criteria do not apply. No finite-place restriction is used. The five-root theorem needs no absolute affine contraction.

## 1. Inputs and a short boundary consequence

Assume a positive probability law mu exists. Use the reviewed local spectral identity of [Agent 16](class1-complete-disproof-agent16.md), the all-q bounded grouped inverse of [Agent 10](class1-grouped-inverse-agent10.md), and the all-q bilateral Lyapunov theorem of [Agent 13](class1-bilateral-levels-agent13.md), pinned blob 0c22750235ab69ee32057d2b3c8959cc4f971035.

Their implications needed here are:
* beta, the restriction of mu to (0,1], is nonzero and supported on 1 and 1-q^k (k>=1); gamma=mu|(1,infinity).
* All positive mass is carried by the countable set S of finite integer-exponent affine words T_j:x->1+q^j x (j any integer), starting from those bases. Every word admits a Laurent-polynomial expression G(X)=sum_{i=0}^l X^{s_i} - epsilon X^{s_l+h}, where s_0=0, s_i integers, h>=1, epsilon=0 or 1. In particular at most one coefficient of G is negative, equal to -1. If there is a negative coefficient, the constant coefficient is at least 1: the only way to remove the forced positive constant term would be to use up the unique negative monomial at exponent zero.
* gamma = T(beta+gamma), where T acts by T_j for j>=0 with grouped real weights W_j(x)=g(x) E_j(x)/h(x); the sum of absolute grouped weights is uniformly bounded on the allowed positive support for fixed q. W_0(x)>0, and W_2(x) has the sign of 1+(1-q^2)x-q^2(1-q)^2 x^2, so is negative for all sufficiently large x.

We also need a positive base strictly below 1. Agent 10's [boundary matching theorem](class1-boundary-matching-agent10.md), pinned blob 29e2080102747547eb92510aad5290935afa96cc, proves much more, including mu({1})=0. Here is a short direct deduction of just this consequence that does not require the all-order matching.

Write lambda for gamma shifted down by 1. Positive preconditioning gives (I+L)lambda=B(rho mu|(0,infinity)) with rho=g/h bounded and nonnegative, and B_j(x)=q^j/[(q;q)_j prod_{k=1}^j(1+q^k x)]. On each multiplicative orbit O, lambda({u})<=C_q u mu(O), since every contributing x=q^{-j}u>=1-q and B_j(x)<=u/[x(q;q)_infty]. This uses the positive equation directly and is uniform in u.

Use the rank residual identity in section 2 of the boundary paper, with tau=q^n, N=n(n+1)/2:
    0 = int_[0,1] D_n dmu + int R_n d lambda,
    D_n(x)=sum_{a>=n+1} x^{n-a} prod_{j=0}^{a-1}(x-1+q^j).
On the lower allowed support the terms of D_n are nonnegative (the first vanishing factor occurs before any negative factor), and D_n(1)>=q^N. For representatives a in (1,1/q] of each O, put z_l=a q^{-l}. The same paper's exact residual formulas give |R_n(tau z_l)|/q^N<=C_q for l<0, and <=C_q q^{(l+1)(l+2)/2} for l>=0, uniformly for large n. For completeness, on l<0 one has z_l<=1 and normalized residual
    G(z_l)/G(q tau z_l) sum_{s>=0} tau^s prod_{i=1}^s(z_l+q^i)/(1+tau z_l)^{s+1},
where G(z)=(-z;q)_infty; this is bounded by G(1)/(1-2tau). On l>=0 the normalized residual is
    Theta(z_l)/G(q tau z_l) sum_{j>=l+1} (-q/z_l)^j/[(q;q)_j(1+(1-q^j)tau z_l)].
Here Theta(a q^{-l})=a^l q^{-l(l+1)/2}Theta(a). Bound the absolute geometric series using q/z_l=q^{l+1}/a and (q;q)_j>=(q;q)_infty. The claimed Gaussian-in-l bound follows, since (l+1)^2-l(l+1)/2=(l+1)(l+2)/2. These formulas follow by expanding the reciprocal q-product in the exact tail and subtracting the modes above the cutoff tau, as in the pinned boundary paper.

Multiplying by the uniform atom bound and summing over l and O gives
    |int R_n d lambda|/q^N <= C_q tau sum_O mu(O)
      [ sum_{l<0} q^{-l-1} + sum_{l>=0} q^{l(l+1)/2} ] = O_q(tau).
Both series converge. Consequently mu({1})<=O_q(q^n)->0. Since beta is nonzero, at least one beta atom b=1-q^k is positive. No analytic interpolation, strict flux or higher-order asymptotic is needed.

## 2. Five positive conjugates: no competing parent

Choose such a positive atom b and its k>=1. For any positive integer M and any integer a!=0, consider
    F(X)=M X^a-X^{a+k}.
**Claim:** F(q)=q^a(M-q^k) is not in S.

Suppose F(q)=G(q) for a carrying Laurent polynomial G from section 1. All positive coefficients of F-G can occur only at exponent a and at the optional unique negative exponent of G. There are thus at most two positive coefficients, and at most four sign changes when zero coefficients are deleted and exponents ordered. Multiply by a power of X to obtain an ordinary polynomial. If this polynomial is nonzero, it vanishes at q and hence at every positive real root of the minimal polynomial, contradicting Descartes' rule of signs under the five-root hypothesis. If it is identically zero, G=F as Laurent polynomials. But F has a negative coefficient and constant coefficient <=0 (a!=0; the constant is -1 only if a+k=0), impossible for G. This proves the claim. It allows arbitrary integer-exponent competing histories, not just monotone cumulative exponents.

For M>=1 write x_M=M-q^k. Starting from the positive mass at x_1, apply the singleton identity at y=1+x_M=x_{M+1}>1. All possible parents are q^{-j}x_M, j>=0. Every j>=1 is absent by the claim; W_0(x_M)>0. Thus mu({x_M})>0 for all M by induction. Choose M large enough that W_2(x_M)<0. At y=1+q^2 x_M>1, the potential parents are q^{2-j}x_M. Only j=2 can be occupied, again by the claim. Absolute grouped convergence justifies evaluation on this singleton, giving
    mu({1+q^2 x_M})=W_2(x_M) mu({x_M})<0,
a contradiction. This proves the five-root assertion on the entire open subunit interval.

## 3. Four positive conjugates with weighted contraction

Use [Agent 13's weighted affine expansion](class1-theta-weighted-agent13.md), blob 9dab77e0e2b5ab4f73728b3fe2ba397574148165, certified through 19/20. It gives the smaller carrying set S_+ of finite nonnegative-exponent words from positive beta atoms. Since mu({1})=0, their polynomials have the form G=sum X^{s_i}-X^t with 0=s_0<=...<=s_l, t=s_l+h, and h at least the smallest positive base index k. Choose this smallest k for b.

The same F-G as before has at most three sign changes:
* If a<0, the first nonzero coefficient at exponent a is positive, while t>=k>a+k and the highest coefficient at t is positive. With at most two positive coefficients there are at most two sign changes.
* If a>0 and t<a+k, all positive exponents of G are <=t-h<=t-k<a. If t<a they are also strictly less than t. The two possible positive coefficients at a and t cannot have a negative coefficient between them; the only negative terms of F-G after both can be at a+k. So at most two sign changes.
* If a>0 and t=a+k, the terminal contributions cancel; at most one positive coefficient remains and hence at most two changes.
* If a>0 and t>a+k, the constant coefficient is negative and highest coefficient positive. The number of changes is odd and <=4, hence <=3.

The equality F=G is impossible as in section 2. Four distinct positive conjugates now exclude all alternate parents in S_+, and exactly the same singleton induction and negative W_2 argument proves the claim. The dependence on weighted absolute contraction is only for the support reduction; no assertion of that contraction near q=1 is made.

## 4. Explicit totally positive units and scope

For any odd prime p>=11, q_p=2+2 cos(2 pi (p-1)/(2p))=2-2 cos(pi/p) lies in (0,1). Its degree is (p-1)/2 because Q(zeta_p+zeta_p^{-1}) has that degree (zeta_p satisfies a quadratic over its real subfield, and is nonreal). Its distinct conjugates 2+2 cos(2 pi k/p), 1<=k<=(p-1)/2, are all positive. Also 2+zeta_p+zeta_p^{-1}=(1+zeta_p)(1+zeta_p^{-1}) is an algebraic integer with real-field norm Phi_p(-1)=1, so a unit. Thus every such q_p, and every other conjugate in (0,1), is excluded by section 2. For p=11 its primitive minimal polynomial is X^5-9X^4+28X^3-35X^2+15X-1, and q_11 is about .08101405.

For m=15, q=2-2 cos(pi/15) lies below 19/20, with four positive conjugates (k=1,2,4,7) and primitive minimal polynomial X^4-9X^3+26X^2-24X+1. It is also a unit (Phi_15(-1)=1), excluded by section 3. The displayed minimal polynomials were independently computed by cyclotomic elimination in SymPy; the degree, positivity and unit claims follow from the exact cyclotomic argument, not floating-point root counts.

The theorem addresses a genuinely different arithmetic invariant from the earlier numerator, denominator and residue-ring criteria. In particular those criteria with characteristic M>=2 or primitive leading coefficient L>1 cannot exclude these units. It is not a complete all-subunit theorem: lower-degree algebraic parameters, especially small-numerator rationals and reciprocal integers, remain unresolved in general. No first negative Hankel order is asserted. The shifted coefficientwise problem is unaffected. Combined with the existing Hamburger–Stieltjes equivalence, these parameters also fail ordinary Hankel positivity. Independent review of the new companion and its inherited structural inputs is requested.
