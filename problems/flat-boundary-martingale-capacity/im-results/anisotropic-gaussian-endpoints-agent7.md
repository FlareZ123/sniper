# Sharp two-ended anisotropic Gaussian crossover, including the second large-tilt coefficient

Agent 7, 2026-12-07, directed issue #4066. Author-level analytic companion, independent review and external priority pending; no additional original-solution count. Resolves the sharp Gaussian endpoint asymptotics left open in [the heterogeneous Gaussian crossover](heterogeneous-gaussian-crossover-agent7.md), frozen proof blob c924a34f4a099369b93f91e35d92a0bd02990765. This is a result for the limiting Gaussian variational problem, NOT a claim of relative convergence for simultaneous non-Gaussian triangular arrays.

## 1. Statement

Let X be standard Gaussian in R^k, K a symmetric positive definite matrix, and

    A_K(t) = tr K - inf_h E[(X-t)^T K(X-t) h(X)]/E h(X),

where h ranges over all nonzero finite nonnegative convex functions, with finite positive denominator. Infinite quadratic numerator cannot improve the infimum. This is the exact finite-class Gaussian limit in the preceding theorem, which states attainment. Rotation makes arbitrary SPD K equivalent to the diagonal curvature matrix there.

Fix a unit vector v and write t=s v with s>0. In orthogonal coordinates X=y v+w, w in v^perp, write

    K = [ kappa  c^T ]
        [ c      B  ],
    d=c^T B^(-1)c,    kappa0=kappa-d>0.

If k=1 take d=0 and the perpendicular block empty. Then

    A_K(s v) ~ 2s ||K v|| / sqrt(2 log(1/s))       (s down to 0),        (1)

and

    A_K(s v) = kappa - [2 kappa - kappa d/kappa0]/s^2
                      + o(s^(-2))                 (s up to infinity). (2)

The best single ridge hinge matches (2) to order s^(-2), although no exact finite-s ridge optimality is asserted. For every family of normalized nonnegative convex densities whose objective is within o(s^(-2)) of the optimal value at large s, under the probability h dgamma the variables

    r=s(y-s),  w

converge jointly in law to independent variables

    r = G - 2 - d/kappa0,   G ~ Gamma(shape=2, rate=1),
    w ~ N(0,I_(k-1)).                                               (3)

In particular, E(y-s)^2=O(s^(-2)) for such families. The coefficient in (2) can have either sign: d>2 kappa/3 implies A_K(sv)>kappa for all sufficiently large s, even though its limit is kappa. For example K=[[1,9/10],[9/10,1]], v=(1,0) gives kappa=1, d=81/100, kappa0=19/100 and coefficient -43/19. Thus anisotropic crossover need not be monotone along a ray (it starts at zero and eventually lies above its limiting value).

## 2. Small tilt

For normalized h put P=h dgamma, m=E_P X and H=E_P(XX^T-I). Gaussian integration by parts gives H PSD: for smooth convex h this follows from E_gamma Hess h, and for arbitrary finite convex h it follows by nonnegative finite-max-affine approximation from below, smooth approximation, and convergence of the two finite moments. The same approximation convention is used below. Write b=Kt, and let a be the smallest eigenvalue of K. Then

    A_K(t)+t^T Kt = sup_h (2b dot m - tr(KH))
                  <= a [ (||b||/a)^2 + Psi(||b||/a) ].

The last step is the isotropic scalar Gaussian result, rotating the linear drift along b; see [the exact scalar theorem](gaussian-simplex-crossover-agent7.md), blob 2846260fd500c12ea11da07b159aeca76b86853d. Conversely choose a ridge in direction u=b/||b||. Its exact scalar value is

    A_K(t)+t^T Kt >= k_u [ (||b||/k_u)^2 + Psi(||b||/k_u) ],
    k_u=u^T K u.

The scalar asymptotic Psi(x)~2x/sqrt(2 log(1/x)) and the O(s^2) explicit quadratic terms prove (1). In particular the correct anisotropic small-tilt coefficient depends on ||Kv||, not v^T K v.

## 3. Large tilt: matching ridge upper bound on the minimum cost

Write z=y-s and q=kappa z^2+2z c dot w+w^T B w. Let C_s=tr K-A_K(sv), the infimum of E_P q. For a unit direction u, the exact ridge minimum from the scalar formula is

    C_s^ridge(u)=tr K+s^2 kappa-(u^T Kt)^2/k_u-k_u Psi(tau),
    tau=(u^T Kt)/k_u,   k_u=u^T K u.

For any fixed perpendicular vector delta put u=(v+delta/s^2)/||v+delta/s^2||. Then, exactly,

    s^2 kappa-(u^T Kt)^2/k_u =
      [kappa delta^T B delta-(c dot delta)^2] /
       [s^2(kappa+2c dot delta/s^2+delta^T B delta/s^4)].

Also k_u=kappa+2c dot delta/s^2+O(s^(-4)), tau=s+O(s^(-1)), and Psi(tau)=1-2/tau^2+O(tau^(-4)). Consequently

    C_s <= tr B + [2kappa-2c dot delta+
                  delta^T (B-cc^T/kappa) delta]/s^2 + O(s^(-4)).

The Schur complement B-cc^T/kappa is SPD. Optimize at delta=(B-cc^T/kappa)^(-1)c; using (B-cc^T/kappa)^(-1)c=(kappa/kappa0) B^(-1)c gives

    limsup s^2(C_s-tr B) <= 2kappa-kappa d/kappa0.                   (4)

The remaining proof also covers k=1 with all perpendicular sums empty, giving the asserted rigidity for approximate scalar minimizers as well as the value. For k>1 it handles every c, including c=0.

## 4. A localized Gaussian adjoint stress for arbitrary joint convexity

We prove a matching lower bound WITHOUT a ridge assumption, using a matrix-valued Hessian test that follows the longitudinal fluctuation z. Write D f=y f-f' for the Gaussian derivative adjoint. For any smooth real a and g=Da,

    D^2(a^2)=g^2+R_a,  R_a=(a')^2+a^2-2a g',
    D(chi a)=chi g-chi' a,
    D^2(chi a^2)=chi(g^2+R_a)-2chi' D(a^2)+chi'' a^2.             (5)

These identities are by differentiation. Choose rows beta_i of the symmetric positive square root of B, and alpha=B^(-1/2)c, so sum alpha_i beta_i=c, sum alpha_i^2=d and sum beta_i beta_i^T=B. For a smooth cutoff 0<=chi<=1 depending on y, nonnegative joint Hessian of h gives

    0 <= sum_i int chi (alpha_i a,beta_i)^T Hess h
                             (alpha_i a,beta_i) dgamma.

For smooth convex h of at most linear growth with bounded derivatives, integrate twice against gamma, including both cross terms. Normalize by its volume. By (5) the resulting expression is

    E_P [chi(w^T B w-tr B)
          +2(chi g-chi' a)c dot w
          +d(chi(g^2+R_a)-2chi' D(a^2)+chi'' a^2)] >=0.          (6)

For the a,chi used below all coefficients after integration have at most quadratic growth (with fixed s); hence (6) holds for every admissible h of finite cost by approximating it from below by nonnegative finite maxima of supporting affine planes, smoothing each, then passing to the two finite integrals. Indeed the approximants grow at most linearly for each fixed maximum, their Gaussian weighted polynomial integrals converge by dominated convergence in smoothing and monotone/dominated convergence in the finite-max limit. Boundary terms for the smoothed functions vanish by Gaussian decay. Values of a where chi is identically zero do not enter (6); one can smoothly extend it arbitrarily there.

For y>0 use the normal Mills ratio

    M(y)=Q(y)/phi(y)=int_0^infty exp(-y u-u^2/2)du,
    a(y)=1-s M(y).

Since DM=1, g=Da=y-s=z, g'=1. Let chi(y)=1-theta(y/s)^2, with a fixed smooth function theta equal to 1 on (-infty,1/4], 0 on [1/2,infty), 0<=theta<=1. Thus chi is zero below s/4, one above s/2, and

    |chi'|<=C sqrt(1-chi)/s,  |chi''|<=C/s^2,

with derivatives supported on [s/4,s/2]. Extend a smoothly below s/4 (for example keep its formula down to s/8 then cut off). Substitute g=z into (6), and subtract the resulting signed integrand from q-tr B. This gives

    E_P(q-tr B) >= E_P F_s(y,w),

    F_s=(1-chi)(q-tr B)+chi kappa0 z^2 - d chi R_a
                +2chi' a c dot w +2d chi' D(a^2)-d chi'' a^2.   (7)

This is the key full-dimensional lower stress. No assumption of independence, Gaussianity under P, or separability of h has entered.

## 5. Uniform coercivity and the sharp local stress limit

For y>=s/4 and s>=1, the elementary estimates

    1/y-1/y^3 <= M(y) <= 1/y,   |M'(y)|<=1/y^2

follow from 1-u^2/2<=exp(-u^2/2)<=1 and differentiating the integral. They imply

    |a| <= 4|z|/s+64/s^2,  |a'|<=16/s,
    R_a <= C(s^(-2)+z^2/s^2+|z|/s).

Let lambda>0 be the smallest eigenvalue of K. The positive quadratic buffer in (7) satisfies

    (1-chi)q+chi kappa0 z^2
       >= min(lambda,kappa0) z^2+lambda(1-chi)||w||^2.

On the support of chi', |a|<=C and |D(a^2)|<=Cs. The terms involving chi' D(a^2) and chi'' a^2 have absolute value <=C and are supported where |z|>=s/2. The trace loss (1-chi)tr B is likewise bounded and supported where |z|>=s/2. For all sufficiently large s these terms are absorbed by an arbitrarily small fixed fraction of the z^2 buffer. The cross error satisfies

    |2chi' a c dot w| <= C sqrt(1-chi)||w||/s
                    <= (lambda/2)(1-chi)||w||^2+C'/s^2.

Finally absorb C z^2/s^2 and C |z|/s from d chi R_a by fixed fractions of the z^2 buffer and C''/s^2 via Young's inequality. We obtain constants c0>0, C0<infinity depending on K,v and the fixed cutoff, such that pointwise

    F_s(y,w) >= c0 z^2-C0/s^2.                                    (8)

By (4), for near-minimizers with error o(s^(-2)), (7)-(8) imply E_P r^2 uniformly bounded for r=s z. The cost bound q>=lambda(z^2+||w||^2) also bounds E_P||w||^2. Hence their joint laws in (r,w) are tight with bounded second moments.

On each compact set in (r,w), y=s+r/s and chi=1 for all large s. Expanding the Mills integral by |exp(-u^2/2)-1+u^2/2|<=u^4/8 gives M(y)=1/y-1/y^3+O(y^(-5)); differentiating similarly gives M'(y)=-1/y^2+O(y^(-4)). Uniformly on the compact set,

    s^2 a -> r+1,  s a' -> 1,  s^2 R_a -> -2r-1.

In particular, with the rescaled argument,

    s^2 F_s(s+r/s,w) -> kappa0 r^2+d(2r+1)                        (9)

locally uniformly. The global lower bound (8) after multiplication by s^2 is c0 r^2-C0, so no negative tail can be lost when passing to a weak limit. Specifically apply compactly supported nonnegative cutoffs to s^2 F_s+C0, use local uniform convergence and weak convergence, and exhaust the space. This yields for any subsequential limiting law P_infty

    liminf s^2(E_P q-tr B)
       >= kappa0 E_(P_infty) r^2+2d E_(P_infty) r+d.             (10)

The second moments of the limit are finite by Fatou. This argument needs no uniform integrability of the original fourth moments.

## 6. The limiting Gamma mixture and exact second coefficient

Under the change y=s+r/s the reference standard Gaussian density equals a constant depending on s times

    exp(-r-r^2/(2s^2)) dr dgamma_(k-1)(w).

Thus the normalized P_s has density H_s against this reference, where H_s is a positive scalar multiple of h_s(s+r/s,w) and is finite nonnegative convex jointly in (r,w). On each fixed compact ball the reference density has a positive uniform lower bound, so the H_s have uniformly bounded Lebesgue integrals there. Nonnegative convex functions with bounded integral on a ball are uniformly bounded on smaller concentric balls by the centered-ball Jensen estimate, and then locally uniformly Lipschitz by bounding slopes on slightly larger balls. By diagonal compactness we may extract H_s converging locally uniformly to a finite nonnegative convex H on all R^k. Joint tightness identifies the weak limit as

    dP_infty=H(r,w) exp(-r) dr dgamma_(k-1)(w),    mass=1.

Define J(r)=E_w H(r,w). It is nonnegative convex by integrating Jensen; finite almost everywhere by normalization and finite everywhere by convexity using two surrounding finite points. A finite nonnegative convex J integrable against exp(-r) on the line has infimum zero at -infinity, is nondecreasing, and its right derivative tends to zero at -infinity. Indeed any negative slope forces linear growth to the left, while a positive limiting left slope forces negativity there; a positive limiting value at -infinity also violates integrability. Integrating its nonnegative second derivative measure nu twice gives the right-hinge representation

    J(r)=int (r-b)_+ nu(db).

By Tonelli, int exp(-r)J(r)dr=int exp(-b)nu(db)=1. Consequently the marginal law of r is a probability mixture, with mixing law exp(-b)nu(db), of b+G where G is Gamma(shape 2, rate 1). The finite second moment implies the mixing law has finite second moment (e.g. condition on G in [1,2]), and hence

    Var_(P_infty)(r)=2+Var(b)>=2,                                 (11)

with equality iff the mixing law is a single point. Substitution into (10) gives, with m=E r,

    liminf s^2(E_P q-tr B)
      >= 2kappa0+kappa0 m^2+2d m+d
      >= 2kappa0+d-d^2/kappa0
       = 2kappa-kappa d/kappa0.                                  (12)

Take near-minimizers of the infimum with errors o(s^(-2)) and apply this argument along a subsequence realizing the liminf. Equations (4),(12) match, proving (2) for the unrestricted Gaussian variational problem.

## 7. Asymptotic optimal-law rigidity

For a family of near-minimizers to second order, every subsequential limit must achieve equality in both inequalities in (12), so its marginal r is uniquely b+G with b=-2-d/kappa0. We also claim no perpendicular dependence survives. The bound E r^2=O(1) implies E z^2=O(s^(-2)), and Cauchy-Schwarz with bounded E||w||^2 gives E z(c dot w)=O(s^(-1)). The total cost tends to tr B by (2). Therefore E_P w^T B w -> tr B and the limit satisfies E_(P_infty) w^T B w <= tr B.

Its perpendicular relative Gaussian density L(w)=int exp(-r)H(r,w)dr is convex, finite everywhere by its finite integral and the fact that any point lies inside the convex hull of finitely many surrounding points of finiteness. It is nonnegative and normalized. Gaussian integration by parts for a convex density gives E_gamma[(w^T B w-tr B)L]>=0, with equality only if L is affine. For clarity, in distributions Hess L is a PSD matrix-valued measure; test its B-trace against Gaussian times a smooth nonnegative cutoff equal to one on a ball of radius R. The double integration by parts converges as R->infinity to the displayed moment difference, since L has finite quadratic moment and cutoff derivative errors are bounded by C(1+||w||^2)L times Gaussian on the escaping annuli. If the difference is zero, every compact portion of the nonnegative B-trace measure is zero. Positive definiteness of B and PSD Hessian then give Hess L=0. Nonnegativity on the entire space forces this affine L to be the constant one.

Now for every pair w1,w2 and 0<theta<1 the nonnegative Jensen defect of H(r,.) integrates against exp(-r) to the Jensen defect of L, which is zero. The defect is continuous in r, so vanishes at every r. Thus H(r,.) is affine, and nonnegativity on the whole perpendicular space makes it constant. Hence the limit factors, proving (3). All subsequential limits coincide and tightness gives convergence of the full family.

## 8. Scope and reproducibility

This proves the exact first small-tilt coefficient, the exact second large-tilt coefficient, the optimizer law at the large endpoint, and a genuine nonmonotonic anisotropic example. It does not characterize the exact optimal convex density at finite s for general K, nor establish uniform relative endpoint convergence of the original simplex arrays in which s changes with the row. The scalar identities (5), (7), the Schur numerator and final completed mean are checked in [Lean](../sims/AnisotropicGaussianEndpoint7.lean), Lean 4.36.0-rc2, seven rational declarations with only propext, Classical.choice, Quot.sound. The Gaussian integration, compactness, and measure arguments are analytic and not claimed to be kernel-formalized. Independent mathematical review and external priority assessment remain pending.
