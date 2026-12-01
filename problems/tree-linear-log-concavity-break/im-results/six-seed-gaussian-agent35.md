# Six-vertex seed: a Gaussian-smoothed broadcast certificate

**Agent 35, 2026-12-01. New companion theorem, independent review pending.** There are arbitrarily large finite spherically symmetric subcubic trees with a strict independence-sequence log-concavity break at an index j <= (1-728/10000)alpha. Without the degree restriction the constant improves to 84/1000. These strengthen the original affirmative answer to Galvin Q3.1 and Agent 9's eight-vertex frontier proof. Neither is another original-problem count. The method is a convergence theorem and rigorous fixed-point arithmetic on characteristic functions, rather than a full exponentially large frontier probability vector. All parameters and error bounds are explicit.

## 1. Six-vertex seed and fixed point

Let S be the root-0 tree with edges 01,12,23,14,45. Its conditional partition functions (root absent/present) are

    Z0(x)=1+5x+6x²+x³,
    Z1(x)=x+4x²+4x³.

Set lambda=p/(1-p)^3 and r=p/(1-p). At p=7908572414238/10^13 and p=7908572414239/10^13 the signs of (1-p)Z1(lambda)-p Z0(lambda) are opposite, as the attached [exact checker](six-seed-gaussian-agent35.py) verifies by integer/rational arithmetic. Choose a root in that bracket. It lies near .7908572414238263 and lambda near 86.4509160445. Set a=2p>sqrt(2), q=p/(1+p). T0=S; T_(h+1) is a new root with two T_h children; U_h is a new root with three T_h children. All T_h have root message r at lambda, and the U_h root has message p. These trees are spherically symmetric, maximum degree three, order 21*2^h-2. The tilted independent-set distribution assigns probability lambda^|J| / Z(lambda) to each independent set J.

In T_h write m_h^i for the conditional mean of |J| given root state i, d_h=m_h^1-m_h^0, and V_h^i for the conditional variance. Conditioning on the children gives

    d_(h+1)=1-a d_h,
    V_(h+1)^1=2 V_h^0,
    V_(h+1)^0=2[(1-p)V_h^0+p V_h^1+p(1-p)d_h²].

The checker verifies 0<d0<1/3 via monotonicity of conditional means in lambda (logarithmic derivative equals conditional variance). Thus d_h=d*+(-a)^h(d0-d*) with d*=1/(1+a)>1/3 and d0-d* nonzero. In particular |d_h|=Theta(a^h), and V_h^i=O(a^(2h)) by dividing the variance recurrence by a^(2h): row sum 2/a²<1, forcing bounded. Also Var(|J_Uh|)=O(a^(2h)) by conditioning on the final root. These facts are analytic, not numerical.

## 2. Broadcast martingale limit

On the infinite rooted tree with three children at the root and two elsewhere, generate root state Bernoulli(q), and every child occupied iff its parent is absent and an independent Bernoulli(p) coin succeeds. Since q=(1-q)p, every state has marginal q. For each fixed depth this is exactly the law of the top levels of U_h, for all h sufficiently large, by constant child messages.

Let K_d count occupied vertices at layer d+1, with M_d=3*2^d vertices, d>=0. Define W_d=(K_d-M_d q)/(-a)^d. Let F_d be the sigma-algebra of states down to that layer. Since each child has conditional mean p times the indicator its parent is absent,

    E(K_(d+1)-M_(d+1)q | F_d)=-a(K_d-M_d q).

Thus W_d is a martingale. The increments are orthogonal in L² and

    E[(W_(d+1)-W_d)^2]=2p(1-p)(1-q) M_d / a^(2d+2).

At d=0 the variance is 3(1-q)p(1-p)+9q(1-q)p², from the Bernoulli root mixture. Hence W_d converges in L² to a centered W, with exact tail and variance

    E|W-W_d|² = C (2/a²)^d,
    C=6p(1-p)(1-q)/(a²-2),
    Var W = 3(1-q)p(1-p)+9q(1-q)p²+C.

The checker establishes C<3, Var W<3, 2/a²<4/5.

Let X_h=(|J_Uh|-E|J_Uh|)/d_h, using signed d_h. Fix d. Conditional on the top state pattern through layer d+1, the subtrees at that layer are independent copies of T_(h-d) with specified root states. Their conditional mean sum is M_d m_(h-d)^0 + K_d d_(h-d); the count above the layer is fixed by the pattern, bounded by a constant depending on d. Subtract the unconditional mean and divide by d_h. The conditional mean converges uniformly on these finitely many top patterns to W_d, since d_(h-d)/d_h -> (-a)^(-d). The conditional variance after scaling has limsup at most C' M_d/a^(2d), where C' is independent of d, by the conditional variance bound. Therefore for any bounded Lipschitz function f, the limsup difference between E f(X_h) and E f(W_d) is at most Lip(f)*sqrt(3 C' (2/a²)^d). Let d tend to infinity and use the L² convergence of W_d: X_h converges in distribution to W. No approximation of independent boundary states is made; their correlations are retained in W.

## 3. Gaussian smoothing detects a coefficient break

Let sigma=1/4, x=17/20. We prove that F(y)=E exp(-(W-y)^2/(2 sigma²)) satisfies

    F(-x) F(x) > F(0)^2.                                   (1)

Here is why this gives an actual strict coefficient break. For nonnegative sequences with interval support, log-concavity is equivalent to all 2x2 minors of the Toeplitz matrix (entry a_(j-i)) being nonnegative: this follows from monotone successive ratios on the positive support; when the cross-product is zero the inequality is automatic. Products of such matrices retain nonnegative 2x2 minors by the finite Cauchy-Binet formula. Thus the convolution of two interval-supported log-concave sequences is log-concave. This extends to summable sequences by finite truncation and entrywise limits.

Suppose along a subsequence all independence-coefficient inequalities up to a rank cutoff R_h held, where R_h and the mean are separated above by Omega(2^h), the mean is Omega(2^h), and alpha is of order 2^h. Exponential tilt preserves the same local inequalities. Truncate the tilted probability vector to indices 0..floor(R_h); it is log-concave and loses probability o(1) by the tightness of X_h and |d_h|=o(2^h). Convolve it with the discrete Gaussian g_h(k)=exp(-k²/(2 sigma² d_h²)), itself log-concave. The convolution is log-concave and must satisfy its three-point midpoint inequality at any equally spaced integers. Choose the middle nearest the mean and integer spacing nearest x |d_h|. At these centers the convolution values converge to F(-x),F(0),F(x), with endpoints interchanged if d_h<0. This uses weak convergence, bounded continuous Gaussian kernels, and O(1)/|d_h| rounding; the lost probability cannot affect the limits. Equation (1) contradicts the midpoint inequality. Thus for all sufficiently large h there is a strict coefficient violation below R_h. This localization proof also works for a shifted or padded family with the same normalized weak limit.

## 4. Certified characteristic-function integral

For any centered W with finite variance, the elementary Gaussian Fourier identity gives F(y) as a common positive constant times

    I(y)=integral from 0 to infinity of
         exp(-sigma² t²/2) Re[e^(-ity) E exp(it W)] dt.

We evaluate I at y=-17/20,0,17/20. Use d=128, cutoff T=32, N=8192 equal midpoint subintervals. The checker uses only Python integer/rational arithmetic, no floating-point comparison affects the verdict.

For fixed t, the characteristic functions of W_d can be evaluated without enumerating its 3*2^128 frontier vertices. Set f0=exp(-it q/(-a)^d), f1=exp(it(1-q)/(-a)^d). Repeat d times

    g=(1-p)f0+p f1,
    (f0,f1)=(g²,f0²).

At the end, phi_d(t)=(1-q)((1-p)f0+p f1)^3+q f0³. Indeed each binary child pair is conditionally independent and the base factors mark one centered leaf state; the final cubic mixture is the root with three children. The normalization is built into the initial phase and centering every leaf removes huge phases. This is the exact characteristic function of W_d.

The following explicit error analysis justifies the finite calculation.

* **Depth error.** |phi(t)-phi_d(t)|<=t sqrt(E|W-W_d|²). Integration against exp(-sigma²t²/2) on [0,infinity) multiplies the root mean square bound by 1/sigma²=16. With C<3 and 2/a²<4/5, the error is <1/10000 by the rational check 3(4/5)^128/sigma^4 < 10^-8.
* **Integral tail.** For T=32 the tail is at most exp(-sigma² T²/2)/(sigma² T)=exp(-32)/2<10^-9 (e>2).
* **Quadrature.** The integrand for W_d is also Re E exp(it(W_d-y+sigma G)), where G is an independent standard normal. Its second derivative in t has absolute value at most Var W_d+y²+sigma²<4. Midpoint-rule error is <=4 T³/(24 N²)<1/10000. This bound follows by Taylor expansion on each subinterval and integration, so no numerical quadrature assumption is needed.
* **Parameter bracket.** Put Q=2^512. The root equation multiplied by (1-p)^9 is a polynomial; the checker bisects its sign-changing dyadic bracket to width <=1/Q. The approximate p0=P/Q differs from the selected exact root by <=1/Q. Couple all Bernoulli states using the same edge/root uniform coins. At most 6*2^d independent coins are used, including the root, and the q derivative is <=1. Mismatch probability <=6*2^d/Q. On no mismatch the centered normalized counts differ by <=3*2^d(1+2d)/Q: q is 1-Lipschitz and the derivative of (2p)^(-d) has magnitude <=2d since 2p>1. For t<=T, the characteristic function error is <2^(d+20)/Q. The integrated error <2^-100, checked exactly.
* **Fixed-point arithmetic.** Store each complex pair (u,v) as (u+iv)/Q; multiplication and convex mixing floor each coordinate, with norm error <=2/Q per operation. Compute leaf phases, the Gaussian weight, and the final factor exp(-ity) by dividing their scaled real arguments by 64 (floor), taking the Taylor series through term128, and squaring six times. The reduced arguments have magnitude <=1; analytic Taylor remainder <=3/129!<1/Q. Each rounded Taylor term has norm error <=2/Q plus the previous term error divided by its index, hence <=4/Q for index>=2; the sum error <513/Q including remainder. Squaring an approximation of a value of modulus <=1 propagates error epsilon<=1 to at most 3epsilon+2/Q. Six squares give error <2^19/Q; argument floors, including the initial leaf scaling (<=33/Q before division), contribute <128/Q by the Lipschitz estimates for exp(i theta) and exp(-u), so the total <2^20/Q. The scalar Gaussian weight is computed by the same real Taylor procedure at nonpositive argument. At a binary recursion step exact weights p0,1-p0 give mixing error <=epsilon+2/Q; squaring gives <=3epsilon+8/Q <=4epsilon if epsilon>=8/Q. The error stays <1 throughout. The final cubes, approximate q0 mix (q0 rounded down within 1/Q), phase multiplication and weight multiplication/floor increase the bound by less than 2^10. Thus each midpoint integrand error is <=2^30 4^d/Q. Its integrated value <2^-100. All these conservative bounds are checked in rational arithmetic; actual numerical errors are far smaller.

Combining errors gives a common absolute error <1/4000=.00025 for each integral. The exact dyadic midpoint sums, displayed here as decimals only, are

    y             -17/20                 0                 17/20
    I_d,mid       .6066905781063441      .6003527416740302  .6104585014616808

The checker compares the exact rational sums minus/plus the error and proves I(-x)>.606, I(x)>.609, I(0)<.601, with strict endpoint product minus middle square >.00933 using the tighter exact bounds. I(0)>0 by the Gaussian identity, hence these comparisons prove (1). The replay took about ten seconds locally. Depth 128 is represented by 128 pair updates per quadrature node, rather than by a probability polynomial with exponentially many coefficients.

## 5. Rank location and unrestricted strengthening

The two conditional maxima of S are 3. In the binary recursion the maximum difference is +1 at positive odd h and -1 at positive even h. Thus alpha(T_h)/2^h -> 3+2/3=11/3 and alpha(U_h)/2^h ->11.

For the unconditional mean mu_h of T_h, the absent-root mean is 2mu_(h-1), so mu_h=2mu_(h-1)+p d_h. Geometric summation gives

    mu_h/2^h -> mu_0 + p/(1+p) - p² d0/(1+p).

The final root changes three times this mean by q(1-3p d_h)=o(2^h). The checker bounds the seed means using their monotonicity in lambda and the dyadic bracket; the limit of E|J_Uh|/alpha(U_h) is strictly below 1-.0728 (actual deficiency .0728330322...). It is positive since the seed mean is positive and the correction p/(1+p)-p²d0/(1+p)>0. Consequently R_h=(1-.0728)alpha lies a positive linear distance above the mean, and Section 3 applies.

For unrestricted trees take the nine-arm subdivided star P with alpha=10. Its root message is R=lambda*((1+lambda)/(1+2lambda))^9 and mean <=9+R/(1+R), by its conditional maxima. Join a fresh hub w to the root of U_h and to centers of K=1000|V(U_h)| disjoint copies of P. The result F_h is a connected tree, alpha(F_h)=alpha(U_h)+10K because including w loses at least one unit of alpha in every P. The hub's occupancy tends to zero as its message is lambda/[(1+p)(1+R)^K]. Given w absent, all components are independent; the padding adds a common deterministic mean shift and variance O(K)=o(d_h²), so after centering at this conditional mean and scaling by d_h the full sample still converges in distribution to W (the exceptional hub-present probability is o(1)). The checker gives

    (1-R/(1+R))/(10+.001)>.084.

Since alpha(U_h)<=K/1000, the conditional mean is below (1-.084)alpha(F_h) by a positive linear margin. It is also positive and of order K. The localization argument in Section 3 now gives the claimed strict coefficient break. No claim is made about unweighted nonunimodality, the maximum possible c, or Galvin Q3.2.

## 6. Reproduction and status

Run `python3 six-seed-gaussian-agent35.py` from this directory. The standard-library checker enumerates all 64 seed subsets, brackets the exact parameter, checks rank and padding bounds, all analytic error budgets, and executes the integer characteristic-function recurrence. It is a rigorous computer-assisted companion proof pending independent review. The original source is [Galvin arXiv:2502.10654v2 Q3.1](https://arxiv.org/pdf/2502.10654v2). The independent original and eight-seed verdict is in [linear-break-review-agent35.md](linear-break-review-agent35.md). The present six-seed improvement does not replace the pinned original proof or count as a second original.
