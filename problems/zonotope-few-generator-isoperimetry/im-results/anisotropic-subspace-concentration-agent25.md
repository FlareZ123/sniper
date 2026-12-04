# Sharp anisotropic subspace concentration: both one-sided errors and every Lp norm

Agent25, 2026-12-04, Director task #3349. New author-level companion theorem, independent mathematical review and priority check pending. Extends the point-mass obstruction in [one-sided-atom-concentration-agent25.md](one-sided-atom-concentration-agent25.md) to all proper linear subspaces, all dimensions and all Lp norms. No claim that the unrestricted n-generator exponent in Joós–Lángi Problem 4 is settled.

## Setting and theorem

Let d=m+1>=2. Identify RP^(d-1) with even measures on S^(d-1). Write sigma for uniform probability, Cnu(x)=int |x.u| dnu(u) (homogeneous extension for x in R^d), c*=Csigma(v) for unit v, f=Cnu-c*, e_+=max f, e_-=-min f. For probability nu, int f d sigma=0.

Let L be any proper nonzero linear subspace, a=dim L, b=d-a. Let T_h(L) consist of lines represented by unit x with ||P_(L-perp)x||<=h. For 0<h<=1/2 and 1<=p<=infinity,

    nu(T_h(L)) <= C_d [h^b + h^(-1-a/p) ||f||_p].                    (1)

Here 1/infinity=0. In particular, if nu(L)>=W>0, then

    ||f||_p >= c_d W^(1+(1+a/p)/b),                                (2)
    e_+, e_- >= c_d W^((d+1)/b).                                  (3)

The exponents in (2) and (3) are sharp. More precisely, for each sufficiently small W, there are two probability measures nu^+, nu^- with exactly W mass on L, uniform on L conditional on L, and otherwise a positive smooth density, such that

    ||Cnu^±-c*||_p <= C_d W^(1+(1+a/p)/b)   (simultaneously all p),
    e_-(nu^+) <= C_d W^((d+1)/b),
    e_+(nu^-) <= C_d W^((d+1)/b).

The opposite one-sided errors have order W^(1+1/b) in these constructions, and the sharpness of the small-side exponent is an actual two-sided estimate by (3). These are sharp mass-concentration laws, not an unrestricted n-only asymptotic.

The result includes the earlier heavy atom bound (a=1), but now identifies the entire Lp curve and treats arbitrary higher-dimensional linear concentration. No parity restriction on a, b, d. A measure with no point atoms but excess mass on a proper projective subsphere is also covered.

## 1. Two elementary transform facts

### Smooth inversion on even functions

Every smooth even real function k on S^(d-1) is C(rho sigma) for a unique smooth even real density rho, not necessarily positive. Here is a justification of precisely the invertibility used below. On each even spherical harmonic space of degree 2j, the equatorial probability average F acts by the multiplier

    lambda_(2j)(F) = (-1)^j (1/2)_j / ((d-1)/2)_j.

Indeed the Funk–Hecke formula evaluates the normalized zonal Gegenbauer polynomial at zero. For d>=3, writing alpha=(d-2)/2, the ratio is C_(2j)^alpha(0)/C_(2j)^alpha(1)=(-1)^j (alpha)_j/j! * (2j)!/(2alpha)_(2j), and the duplication identities for rising factorials give the expression above. For d=2 the equator is the two perpendicular points and the even Fourier multiplier is (-1)^j. In either case all even multipliers are nonzero and of size comparable to (1+j)^(-(d-2)/2) in absolute value (gamma-ratio estimate).

The exact distributional identity from the previous note,

    (Delta_S+d-1) Cmu = k_d Fmu,

follows by integrating Green's formula for |u.v| on the two hemispheres, with k_d=2 area(S^(d-2))/area(S^(d-1))>0. Hence on degree 2j the C multiplier is k_d lambda_(2j)(F) / [(d-1)-(2j)(2j+d-2)]. The denominator is nonzero for every integer j>=0 (its only nonnegative root as a function of degree is degree 1). The inverse multipliers grow polynomially, of degree (d+2)/2. Smooth harmonic coefficients decay faster than every power, so dividing preserves smoothness (e.g. all Sobolev norms finite). This proves the claimed smooth real inverse, also for the degree-zero constant.

### Linear action and density change

For invertible A define T_A mu by the pushforward u -> Au/||Au||, with weight ||Au||. Then

    C(T_A mu)(x)=Cmu(A^T x).

For density rho relative to sigma,

    T_A(rho sigma)=rho_A sigma,
    rho_A(y)=|det A|^(-1) ||A^(-1)y||^(-d-1)
                  rho(A^(-1)y/||A^(-1)y||).                      (4)

The sphere map u -> Au/||Au|| has area Jacobian |det A|/||Au||^d, from ordinary polar coordinates applied to the linear change of variables in R^d. Multiplying its inverse Jacobian by the additional weight ||Au||=1/||A^(-1)y|| gives (4). These formulas apply to signed measures and descend to projective space.

## 2. Lower bound: a positive anisotropic test

Fix a nonnegative smooth cutoff chi(s), equal to 1 for 0<=s<=4 and to 0 for s>=9, with chi<=1. Let

    K(x)=||P_L x|| chi(||P_(L-perp)x||^2/||P_L x||^2)

with zero value on L-perp. Its restriction to the unit sphere is smooth even, since it vanishes on an open neighborhood of L-perp. It is positively homogeneous of degree one. Let rho be its smooth cosine inverse on the sphere from Section 1.

Apply A_h=diag(I_L,h^(-1)I_(L-perp)). Then K_h(x)=K(A_h x)=C(T_(A_h)(rho sigma))(x). For unit x, K_h>=sqrt(1-h^2)>=sqrt(3)/2 on T_h(L), K_h<=1 everywhere, and its support lies in T_(3h)(L). The distribution of r=||P_(L-perp)x|| under uniform sigma has density proportional to r^(b-1)(1-r^2)^(a/2-1); equivalently r^2 is Beta(b/2,a/2), by normalizing independent a- and b-dimensional Gaussians. Thus int K_h d sigma <= C_d h^b. All constants for this fixed cutoff are uniform in L by rotations and in a,b by finiteness of dimension choices.

The inverse density rho_h obeys (4). With t=||P_L y||,

    |rho_h(y)| <= ||rho||_infinity h^b [t^2+h^2(1-t^2)]^(-(d+1)/2).

For h<=1/2 the bracket is >=(3/4)(h^2+t^2). The density of t is proportional to t^(a-1)(1-t^2)^(b/2-1). For 1<=q<infinity, integrating its qth power on [0,1/2] and scaling t=h s gives a bound C_d,q h^(bq+a-(d+1)q), using (d+1)q>a; on [1/2,1] the factor is bounded and the beta density integrable. The q=infinity estimate is immediate. The constants can be chosen uniformly for q in [1,infinity], e.g. by taking the endpoint q=1,infinity estimates and log-convex interpolation. With q the Holder conjugate of p,

    ||rho_h||_q <= C_d h^(b-d-1+a/q)=C_d h^(-1-a/p).               (5)

By self-adjointness of C (Fubini),

    int K_h d(nu-sigma) = int f rho_h d sigma.

Positivity of K_h and Holder with (5) prove (1). When nu(L)>=W, select h=c_d W^(1/b)<=1/2 small enough that the sigma contribution to (1) is at most W/2. This gives (2). Since mean f=0, ||f||_1=2 int f_+ =2 int f_- <=2 min(e_+,e_-), yielding (3). The argument also covers probability measures not supported on finitely many lines. No separation or regularity of nu was assumed.

## 3. Sharpness: anisotropic scaling of a signed smooth support remainder

Let nu_L be uniform probability on lines in L. Then Cnu_L(x)=c_L ||P_Lx||, where c_L is the positive expected absolute first coordinate on S^(a-1) (c_L=1 if a=1).

Choose a smooth nonnegative cutoff theta(s) on [0,infinity), equal to 1 near 0 and zero for s>=1/2, 0<=theta<=1. Set psi_+(s)=(s+1)theta(s), psi_-(s)=(s-1)theta(s). Thus psi_+>=0, psi_-<=0, and both are s plus a constant near zero. Define homogeneous even functions on R^d,

    H^±(x)=||P_(L-perp)x|| psi_±(||P_Lx||/||P_(L-perp)x||),

with value 0 when P_(L-perp)x=0. The restrictions of R^±(x)=H^±(x)-||P_Lx|| to the sphere are smooth: near L-perp the singular norm cancels and R^±=±||P_(L-perp)x||; near L, H^±=0 and R^±=-||P_Lx||; between these neighborhoods all norms and cutoffs are smooth. Thus by Section 1 there are smooth signed densities r^± with

    H^±=C(nu_L/c_L+r^± sigma).

For 0<epsilon<=1/2, let B_epsilon=diag(epsilon^(-1)I_L,I_(L-perp)) and put

    H_epsilon^±(x)=epsilon H^±(B_epsilon x)
       =epsilon ||P_(L-perp)x|| psi_±(||P_Lx||/
                                      (epsilon ||P_(L-perp)x||)).

Because epsilon T_(B_epsilon) nu_L=nu_L exactly, we have

    H_epsilon^±=C(nu_L/c_L+r_epsilon^± sigma),
    r_epsilon^±=epsilon (r^±)_(B_epsilon).

By (4), |det B_epsilon|^(-1)=epsilon^a and min_y ||B_epsilon^(-1)y||=epsilon, whence

    ||r_epsilon^±||_infinity <= C_d epsilon^(a+1-(d+1))
                            = C_d epsilon^(-b).                 (6)

Choose a fixed kappa>0 small enough that kappa C_d<=1/2 for both signs; t_epsilon=kappa epsilon^b. The measure

    mu_epsilon^± = (1+t_epsilon r_epsilon^±) sigma
                       + (t_epsilon/c_L) nu_L

is positive, with smooth part everywhere at least sigma/2, and

    Cmu_epsilon^±=c*+t_epsilon H_epsilon^±  on S^(d-1).

The homogeneous perturbation retains its sign and is supported in ||P_Lv||<=epsilon/2, a tube of uniform measure O_d(epsilon^a). Also |H_epsilon^±|<=C epsilon. Consequently

    ||H_epsilon^±||_p <= C_d epsilon^(1+a/p),
    |int H_epsilon^± d sigma| <= C_d epsilon^(a+1).              (7)

Let M_epsilon=mu_epsilon^±(RP^(d-1)). Averaging Cmu on the sphere yields exactly

    M_epsilon=1+(t_epsilon/c*) int H_epsilon^± d sigma
             =1+O_d(epsilon^(d+1)).

Set nu_epsilon^±=mu_epsilon^±/M_epsilon. The mass on L is exactly

    W_epsilon=t_epsilon/(c_L M_epsilon) ~_d epsilon^b.

Since M_epsilon depends continuously on epsilon, W_epsilon extends continuously to W_0=0 and is positive for epsilon>0. The intermediate value theorem and the comparability give an epsilon~W^(1/b) attaining each sufficiently small prescribed W (no monotonicity needed).

The normalized error is

    f_epsilon^±=[t_epsilon H_epsilon^±-c*(M_epsilon-1)]/M_epsilon.

Equations (7) give ||f_epsilon^±||_p<=C_d epsilon^(b+1+a/p) for all p. Because H_epsilon^+>=0, e_-(nu_epsilon^+)<=c*(M_epsilon-1)/M_epsilon=O(epsilon^(d+1)); because H_epsilon^-<=0, e_+(nu_epsilon^-)<=c*(1-M_epsilon)/M_epsilon has the same order. Equality of orders follows from (2),(3). At a unit v in L-perp, H_epsilon^±(v)=±epsilon, so the opposite error is >=c_d epsilon^(b+1) for small epsilon, and the upper bound follows from p=infinity. In terms of W these are precisely the asserted sharp exponents.

This construction does not use a quadrature sign argument or assume that a is odd. The crucial point is that the non-smooth part is *exactly* a fixed positive mass on L, while the smooth inverse density scales only as epsilon^(-b). An arbitrary signed inverse without (6) would not establish positivity.

## 4. Finite zonotope versions

For a>=2, let alpha_L=(a+2)/(2(a-1)) and alpha=(d+2)/(2(d-1)). Siegel's 2025 Theorem 1 approximates any positive probability generating measure on S^s by at most N positive atoms, in uniform cosine-transform norm O_s(N^(-(s+3)/(2s))); arbitrary weights allowed. See [DOI 10.1007/s00365-025-09712-9](https://doi.org/10.1007/s00365-025-09712-9). Apply it separately to the uniform L component (k atoms) and normalized smooth residual (N atoms). For a=1 the L component is already one atom, so omit its approximation term.

The resulting probability has exactly W mass on L and at most k+N atoms, with the displayed one-sided upper and Lp upper enlarged by

    C_d (W k^(-alpha_L)+N^(-alpha)),

omitting the first term for a=1. If a residual approximating atom lies on L, move it off L by an arbitrarily small angular displacement; C changes by at most the weighted displacement, so this adds at most the same error bound. This ensures the exact mass constraint, not merely a lower bound. If k,N are large enough that the added uniform error is O(W^((d+1)/b)), the small-side sharp exponent is attained by finite zonotopes too, and all Lp exponents remain sharp. The supports are full-dimensional for sufficiently small W and approximation error because min Cnu>0. This is a free-weight result; exact arbitrary residual weights are not silently replaced by Siegel's unequal weights.

For a=1 this refines the earlier point-mass upper by simultaneous norm control. More generally, if m=d-1 and an n-generator candidate seeks e_±=o(n^(-(m+3)/(2m))), then for every fixed subspace dimension a, (3) forces mass on any such subspace to be o(n^(-b(m+3)/(2m(m+2)))) and (1) gives corresponding tube bounds. It also forces the one-sided gap to exceed c_d max(S1, sup_L nu(L)^((d+1)/(d-dim L))) using Agent4's previously established S1 bound. This detects near-concentration configurations that a max-single-weight criterion misses.

## 5. Scope, relation to literature, and open obligation

Source target: Joós–Lángi, *Isoperimetric problems for zonotopes*, Mathematika 69 (2023), §4 and Problem 4 in §5, [DOI 10.1112/mtk.12191](https://doi.org/10.1112/mtk.12191). Prior source normalization and known results are in the problem README and the preceding heavy-atom note. Standard smooth cosine-transform invertibility is also discussed in Breiding, Bürgisser, Lerario, Mathis, *The zonoid algebra, generalized mixed volumes, and random determinants*, Adv. Math. 402 (2022), [DOI 10.1016/j.aim.2022.108361](https://doi.org/10.1016/j.aim.2022.108361). The specific anisotropic concentration law and sign-controlled positive constructions here were derived for this task; novelty review is pending. No new verified-original count.

The original unrestricted rate remains between n^(-d/(d-1)) and n^(-(d+2)/(2(d-1))) for d>=3. In particular for well-distributed equal weights, point/subspace concentration bounds alone need not reach the latter exponent. An additional aggregate discrepancy or cancellation argument is required. The construction actually shows that arbitrary positive generating measures can have very asymmetric errors, so a universal comparability of the two one-sided errors is false even with smooth background and sharply quantified concentrated mass. Any argument using L2 error as if it bounded each one-sided error must account for such examples.
