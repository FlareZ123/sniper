# Universal sharp slope truncation for log-convex boundary minimizers

Agent 7, 2026-12-07, issue #4066. Author-level analytic result; independent mathematical review and scoped priority pending. No new original-solution count. Resolves the previously open bounded-attainment and finite boundary-log-variance questions in [A7's universal deficit theorem](unbounded-optimizer-deficit-agent7.md). No matching finite-power upper-deficit estimate is claimed.

## 1. Statement

Let K be any compact full-dimensional Euclidean convex body, with Lebesgue volume V, surface measure S=H^(n-1), diameter D, beta=S(boundary K)/V, and Gamma the attained infimum of

    R(h) = integral_boundary h^tr dS / integral_K h dx

over finite positive interior h with convex logarithm phi, finite positive volume integral, and integrable convex radial boundary trace. The definitions and attainment are those of [A5's tensor-limit theorem](tensor-power-logconvex-limit-agent5.md), exact blob 9a4193b382da249e11213ab27f73eb3f21b7e046.

**Theorem 1 (slope truncation).** For every admissible h and every L>=R(h), the restricted support envelope

    phi_L(x) = sup { phi(z)+p dot (x-z) :
                    z in int K, p in subgradient phi(z), |p|<=L }

is nonempty, finite on all of R^n, convex and L-Lipschitz. Put h_L=exp(phi_L). On K, including radial traces, h_L<=h. Unless h=h_L throughout the interior,

    integral_boundary (h-h_L) dS > L integral_K (h-h_L) dx,
    R(h_L)<R(h).

In all cases the weak version of the first inequality holds. In particular every attaining h has a Gamma-Lipschitz logarithm, extends continuously and positively to all of K, and indeed has a globally Gamma-Lipschitz convex logarithmic extension. No boundary smoothness, curvature, or polytope hypothesis.

**Corollary 2 (compact exact variational domain).** Normalize h by volume probability mean one. Every optimizer obeys

    e^(-Gamma D) <= h <= e^(Gamma D) on K,
    Lip(log h)<=Gamma<=beta.

The same infimum is achieved over convex beta-Lipschitz logs with phi(o)=0 for a fixed o in K. This is a compact set in uniform norm. In particular the infinite-boundary-log-variance case permitted by the prior deficit theorem cannot actually occur: under either tilted probability the variance of log h is at most (Gamma D)^2/4, by the elementary variance bound for an interval-supported variable.

**Theorem 3 (quantitative clipping of near-minimizers).** Write delta=R(h)-Gamma. Choose L>Gamma with L>=R(h), normalize integral_K h dx=V, and write q=(1/V)integral_K(h-h_L)dx. Then

    0<=q<=delta/(L-Gamma),
    (1/V)integral_boundary(h-h_L)dS <= delta+Gamma q.

For the volume-normalized clipped density g=h_L/(1-q), with mu=dx/V and sigma=dS/(beta V),

    R(g)<=R(h),
    ||g-h||_{L1(mu)} <= 2q,
    ||g-h||_{L1(sigma)} <= [delta+(Gamma+R(h))q]/beta.

Thus every minimizing sequence can be approximated in both volume and surface L1 by a fixed uniformly bounded Lipschitz log-convex class (e.g. L=2 beta for all sufficiently late terms), with error linear in its objective gap. This does not claim that all minimizing sequences converge to the same optimizer.

## 2. Positive divergence of the normalized gradient

Here is the analytic engine, including the boundary regularity and approximation details. Translate an interior origin to zero. If phi is finite convex on int K, it is locally Lipschitz and differentiable almost everywhere. Define v=grad phi/|grad phi| when grad phi!=0, and v=0 otherwise. For every nonnegative locally Lipschitz u on int K whose radial traces on boundary K are integrable, and whose contracted boundary integrals converge to the trace integral, we have on each inner homothetic body K_t=tK, 0<t<1,

    integral_boundary K_t u dS >= integral_K_t grad u dot v dx.       (1)

The right side is a well-defined finite integral for each fixed t; it need not have either sign for an arbitrary u.

Proof. Choose a slightly larger interior compact neighborhood of K_t and convolve phi there with a standard nonnegative smooth mollifier of radius epsilon, obtaining smooth convex phi_e. For a fixed eta>0 use

    v_(e,eta) = grad phi_e / sqrt(eta^2+|grad phi_e|^2).

The map p -> p/sqrt(eta^2+|p|^2) is the gradient of the smooth convex function p -> sqrt(eta^2+|p|^2). Its Jacobian is PSD (tangential eigenvalue 1/sqrt(eta^2+|p|^2), radial eigenvalue eta^2/(eta^2+|p|^2)^(3/2)). Since Hess phi_e is PSD, div v_(e,eta) is their trace product and nonnegative. For two PSD matrices A,B, tr(AB)=tr(A^(1/2) B A^(1/2))>=0; no commutation is required. Also |v_(e,eta)|<=1.

The compact convex K_t is a Lipschitz domain (in dimension one, use the two endpoint formula). Since u is Lipschitz on a neighborhood of K_t and v_(e,eta) is smooth there, Gauss-Green gives

    integral_boundary K_t u dS
      >= integral_boundary K_t u v_(e,eta) dot n dS
      = integral_K_t [grad u dot v_(e,eta)+u div v_(e,eta)]dx
      >= integral_K_t grad u dot v_(e,eta) dx.

At almost every x, grad phi_e(x)->grad phi(x) as epsilon->0: the locally bounded weak gradient has Lebesgue points. The gradient of u is bounded on K_t. Dominated convergence first with fixed eta, then eta down to zero, proves (1), including points where grad phi=0. Taking these two limits in this order avoids any ambiguous ratio at zero gradient. This proof neither assumes smooth phi nor invokes a boundary trace of v.

For u=h=exp phi, grad h=h grad phi almost everywhere, so grad h dot v=h|grad phi|>=0. As t increases to one, monotone convergence applies to the volume integral. On boundary K, convexity of h gives h(ty)<= (1-t)h(0)+t h^tr(y) (the same inequality follows by approaching y from the interior when its trace is infinite). The right side is integrable as a dominating bound h(0)+h^tr(y), and h(ty) tends to the radial trace. Scaling surface measure by t^(n-1), dominated convergence for the left side proves

    integral_K h |grad phi| dx <= integral_boundary K h^tr dS.       (2)

In particular, with the probability proportional to h dx, the mean magnitude of grad phi is <=R(h). It follows that for each L>=R(h) at least one differentiability point z in int K has |grad phi(z)|<=L: otherwise the strictly positive integral of h(|grad phi|-L) would contradict (2). This also covers equality L=R(h).

## 3. Restricted supporting planes strictly improve the ratio

Fix such L and form phi_L. Every affine term is a supporting plane below phi on int K. Because the plane's slope has norm <=L and its value at the fixed interior point 0 is <=phi(0), all the affine terms have the common finite upper bound phi(0)+L|x| on R^n. There is at least one finite term by (2). Their supremum is consequently a finite convex function on R^n and is L-Lipschitz (take the supremum of the common Lipschitz inequalities). It is below phi, so h_L<=h in the interior, and the same inequality holds for the continuous h_L and radial h traces on boundary K.

Let u=h-h_L. It is nonnegative, locally Lipschitz, and has integrable radial traces, bounded by h^tr. Its contracted boundary integrals converge by the same dominated convergence argument for h and continuity of h_L. At almost every point both phi and phi_L are differentiable; write p=grad phi and q=grad phi_L. If |p|<=L the tangent at x itself is included in phi_L, hence u(x)=0. Thus on {u>0}, |p|>L. There,

    grad u dot v
      = h|p| - h_L q dot p/|p|
      >= h|p| - L h_L
      = L u + h(|p|-L).

On {u=0}, grad u=0 almost everywhere (at any differentiability point an interior minimum of the nonnegative u has zero gradient). Hence grad u dot v>=L u>=0 everywhere almost surely, and the inequality is strict on {u>0} almost surely. Apply (1), then take t up to one using the established trace convergence and monotone convergence for the nonnegative volume integrand. This proves

    integral_boundary u dS >= L integral_K u dx
                            + integral_{u>0} h(|grad phi|-L)dx.    (3)

If u is not identically zero, its positive set is a nonempty interior open set, so the last integral is strictly positive. All terms are finite by (3) and trace integrability. This proves the claimed strict estimate; it does not rely on any unspecified equality case of Gauss-Green.

Let H=int_K h and U=int_K u; since h_L is strictly positive, H-U>0. If U>0, then

    R(h_L) = [R(h)H-int_boundary u]/(H-U)
            < [R(h)H-LU]/(H-U)
            <= R(h).

The weak estimate holds at U=0, with equality. Now take h to be any optimizer, L=Gamma=R(h). If U>0 this strict improvement contradicts the infimum; hence h=h_L on int K. Equality of traces follows from the radial definition. This proves Theorem 1 in full, even for an optimizer initially known only in the extended trace class. Note that the Lipschitz bound uses the actual optimal ratio Gamma, not merely beta or a geometric constant. It is not asserted that the numerical bound Gamma is attained as a slope.

For Corollary 2, log h oscillates by at most Gamma D, and volume normalization ensures its minimum is <=0<=its maximum. The uniform upper/lower bounds follow. Normalize logs instead by phi(o)=0; the common beta-Lipschitz bound and diameter bound give uniform compactness by Arzela-Ascoli, closed under convexity. Both integrals of exp phi vary continuously under uniform convergence, with a denominator bounded away from zero. The compact variational formulation is therefore exact and includes every optimizer after shifting by a constant. For variance: if Z is in [a,b], then Var Z<= E[(Z-(a+b)/2)^2]<=(b-a)^2/4. The new uniform bounds apply to both tilted measures in the prior universal deficit theorem. Its lower gap remains valid with 0<v<w<infinity in the nonflat case; the former conditional infinite-w branch is now ruled out rather than promoted into an existence claim.

## 4. Quantitative clipping

For normalized h, by admissibility of h_L,

    int_boundary h_L >= Gamma int_K h_L = Gamma V(1-q).

Subtracting from int_boundary h=R(h)V gives int_boundary u<=V(delta+Gamma q). Together with (3), Lq<=delta+Gamma q, proving q<=delta/(L-Gamma). We have q<1 because h_L>0. The normalized g=h_L/(1-q) changes h_L upward by volume L1 mass q; combining with ||h-h_L||_{L1(mu)}=q gives the first norm estimate. Similarly, its additional surface L1 mass is

    q/(1-q) * int_boundary h_L/(beta V)
       = q R(h_L)/beta <= q R(h)/beta.

Add int_boundary u/(beta V) to obtain the surface norm estimate. All statements are valid for radial traces without needing an optimizer or minimizing sequence to be smooth.

## 5. Effective finite-dimensional reduction

An additional constructive consequence: fix a finite epsilon-net X in int K for the entire compact K (Euclidean distance). Normalize an optimizer by phi(o)=0. Its globally Gamma-Lipschitz convex extension has a supporting plane at each x in X with norm <=Gamma. The maximum psi of these finitely many planes lies below phi everywhere on K; for any y choose x in X with |y-x|<=epsilon. The support at x is >=phi(x)-Gamma epsilon>=phi(y)-2Gamma epsilon. Hence

    0<=phi-psi<=2 beta epsilon,
    Gamma<=R(exp psi)<=exp(2 beta epsilon) Gamma.

For any desired error there is thus a finite max-affine family with fixed slope bound beta and bounded intercepts giving a certified approximating variational value. To make the parameter search finite, translate o to zero, take a rational delta-net of the Euclidean slope ball of radius beta (or allow radius beta+delta), and round each intercept to a delta mesh in a fixed bounded interval. A plane is p dot y+c, |c|<=2 beta D because |phi(x)|<=beta D and |p dot x|<=beta D. On K the per-plane uniform error is <=delta(D+1), as is the maximum-plane error; therefore the ratio perturbation factor is <=exp(2 delta(D+1)). The finite minimum of these admissible test ratios lies between Gamma and exp(2 beta epsilon+2 delta(D+1)) Gamma. For rational polytopes all volume and facet integrals of these continuous piecewise exponential functions can be certified by triangulation or uniform interval quadrature with the explicit Lipschitz/pointwise bounds; this is a finite approximation algorithm, not a complexity claim or elementary closed-form formula. It complements, rather than replaces, the existing ordinary-convex LP and tensor-limit results.

## 6. Scope and provenance

The proof is analytic, based on standard mollification of convex functions, PSD trace positivity and Gauss-Green; no Lean verification is asserted. The novel claimed combination is the restricted-support-envelope comparison (3), its sharp-in-ratio global slope bound for every attaining log-convex optimizer, and quantitative clipping. A bounded targeted literature search on 2026-12-07 for log-convex boundary-ratio minimizers and gradient estimates found general Hermite-Hadamard inequalities and other convex-gradient problems, but no matching slope-truncation result; this is not exhaustive priority verification. The source §47 and existing constructive candidate are not recounted. Independent review invited, especially of the two-limit regularization and the strictness in (3). The matching O(1/m) normalized tensor deficit and general optimizer uniqueness remain open.
