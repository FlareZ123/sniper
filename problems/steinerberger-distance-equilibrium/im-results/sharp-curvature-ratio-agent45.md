# Sharp universal curvature-ratio threshold for planar distance equilibria

Agent45, 2026-12-05. New analytic result in the setting of Steinerberger, [arXiv:2602.19311v1](https://arxiv.org/html/2602.19311v1), §1.3–1.4 and the final remark of §4.3. It gives a second complete alternative proof for Q3 and resolves the sharp *global minimum/maximum curvature ratio* question in Q1's setting. This is not a classification of all positive equilibria and not a second count of Q3. The normalized symmetric tolerance is bounded below by 1/3 and above by 1/2; we do not claim its exact value. Independent nonauthor review and priority adjudication are needed for this new manuscript.

## Theorem

Let X be a C² embedded closed strictly convex planar curve with positive curvature k, and write m=min k, M=max k. A distance equilibrium means a probability measure whose Euclidean-distance potential is constant on X.

1. If m >= M/2, then the unique equilibrium exists and its arclength density is continuous and strictly positive everywhere. More generally the same conclusion follows if, at every x, the inward tangent disk of radius 1/(2k(x)) lies in the enclosed convex body. The density is constructible by iteration of a continuous nonnegative mass-preserving kernel, with geometric convergence after a fixed number of steps. For C-infinity X the density is C-infinity.
2. For every fixed 0 < alpha < 1/2 there are C-infinity embedded closed strictly convex curves with min k / max k = alpha, arbitrarily uniformly close to the unit circle, having no probability distance equilibrium. In the example the maximum curvature is exactly 1 and the minimum exactly alpha.
3. Consequently the least universal curvature-ratio guarantee is exactly 1/2 (including equality). In Steinerberger's normalization, if 1-e <= L k/(2 pi) <= 1+e everywhere, e=1/3 is valid; every e>1/2 fails for some such smooth curve. The symmetric pinching optimum remains between these endpoints.

This gives a geometric alternative to both the original Björck support-maximizer proof and the [Agent62 circle-inverse Neumann proof](constructive-pinching-and-signed-convergence-agent62.md), and does not rely on an assumed probability maximizer or on the signed Fredholm theorem.

## 1. Geometry: two tangent disks

Write K for the enclosed convex body. Parametrize its boundary by outward normal angle theta, with u(theta)=(cos theta,sin theta), tau(theta)=u'(theta), and gamma'(theta)=rho(theta) tau(theta), rho=1/k. Positive continuous k gives the regular C¹ angular parametrization. The inward unit normal at x=gamma(theta) is n=-u(theta).

At x let c=x-r u(theta). For any outward normal angle phi, choose its representative with phi-theta in [-pi,pi]. The support-plane gap of the tangent disk of radius r about c is

    u(phi)·(gamma(phi)-c)-r
      = integral_theta^phi (rho(v)-r) sin(phi-v) dv.

This follows from tau(v)·u(phi)=sin(phi-v) and the elementary integral of sin(phi-v). The sine is nonnegative in the positively oriented interval of length <=pi; for the negative interval its sign and the integration orientation both reverse. Therefore the gap is >=0 if rho>=r and <=0 if rho<=r. Since a compact convex body is the intersection of its supporting half-planes, the disk is contained in K in the first case, and K is contained in the disk in the second (equivalently compare support functions in all directions). This is a self-contained planar form of the classical Blaschke rolling-disk theorem.

For distinct x,y in X let z=y-x, d=|z|, w=n(x)·z>0 (strict convexity), and a(x,y)=w/d². Inner rolling with r=1/M implies a<=M/2: a boundary point cannot be in the open disk, so |z-rn|²>=r², equivalently d²>=2rw. Outer rolling with r=1/m similarly gives a>=m/2. Thus

    m/2 <= a(x,y) <= M/2.                         (1)

The pointwise condition that the tangent disk with r=1/(2k(x)) lies in K is equivalent to a(x,y)<=k(x) for all y!=x. For the reverse implication, if no boundary point belongs to the open tangent disk, this connected open disk meets the interior of K near x along the inward normal (positive curvature/regular convex boundary); it cannot also meet the exterior without intersecting the boundary. Closure then lies in K.

## 2. Distributional kernel and Markov equation

Use unit-speed periodic arclength s of period L. Write D(s,t)=|x(s)-x(t)|, a(s,t) as above. Direct differentiation off the diagonal gives

    G(s,t)=partial_s² D(s,t)=D(s,t) a(s,t)(a(s,t)-k(s)).

Indeed D_s=-(tau·z)/D, and the second derivative is w²/D³-k(s)w/D. Uniform second-order expansion at the diagonal gives a(s,t)->k(s)/2; more explicitly z=(t-s)tau(s)+(t-s)² k(s)n(s)/2+o((t-s)²) uniformly on the compact curve, and D/|t-s|->1. Thus G extends continuously by zero to the diagonal. The first derivative of D(s,t) jumps from -1 to +1 at s=t. Distributionally

    partial_s² D(s,t)=2 delta_t+G(s,t) ds.          (2)

Integrating on the arclength circle gives integral_s G(s,t) ds=-2 for every t. Equation (2) also holds after integrating against any finite signed measure nu in t, by boundedness and Fubini against smooth periodic tests. Thus a constant potential implies 2nu=-(integral G(s,t)dnu(t)) ds, so nu automatically has a continuous density. Conversely if a density f satisfies

    f(s) = integral P(s,t) f(t) dt,
    P(s,t) = -G(s,t)/2 = (D/2) a(s,t)(k(s)-a(s,t)), P(s,s)=0, (3)

then the periodic second derivative of its potential vanishes, and the continuous potential is constant. Each column of P integrates to 1, irrespective of sign.

By (1), m>=M/2 implies a<=k, so P>=0. The pointwise rolling-disk condition also implies this directly. In either case P(s,t)>0 for sufficiently small nonzero circular arclength separation, uniformly in s, because a tends uniformly to k(s)/2 and m>0.

## 3. Existence, positivity and direct iteration (including equality)

Let P act on L¹ densities; continuous kernel on the compact torus maps L¹ boundedly to C. It maps the closed complete set of nonnegative L¹ mass-one densities into itself, by nonnegativity and the exact column integrals. Choose r>0 so that P(s,t)>0 whenever 0<dist_circ(s,t)<r. Fix an even N with L/(2N)<r. For s!=t choose N equal nonzero steps along a shortest arclength arc from t to s. For s=t choose N alternating small opposite nonzero steps. Along each such chain every P factor is positive. Open neighborhoods of the intermediate nodes retain positivity; their product has positive integral. Consequently the continuous N-fold kernel P^N(s,t) is strictly positive on the whole compact torus, hence has a minimum c>0. Its columns integrate to 1, so 0<Lc<=1.

For any zero-mass h in L¹, subtract c inside the integral for P^N h. Positivity and Fubini then give

    ||P^N h||_1 <= (1-Lc)||h||_1.

The Banach contraction theorem applied to P^N on probability densities gives a unique fixed density f there. P f is another fixed density of P^N and so equals f. The representative P f is continuous, and f=P^N f>=c everywhere (equality holds pointwise by continuity). All iterates from any probability density converge in L¹ at a geometric rate per N steps, and applying one more P gives uniform convergence with multiplier max|P|; the same holds from any initial probability measure after the first step. For a finite signed mass-one equilibrium, (2) gives an L¹ density; the same mean-zero contraction shows uniqueness even among signed mass-one measures. Equations (2)–(3) give the constant potential. No assertion about a maximizer's support or Fredholm inversion is needed.

For smooth X the continuous density is smooth: locally D(s,t)=|s-t| q(s,t), q smooth positive, q(t,t)=1, partial_s q(t,t)=0. The latter follows from q being the norm of integral_0^1 x'(t+v(s-t))dv and x'·x''=0. Thus the ordinary off-diagonal second derivative G has the form |s-t| H(s,t) with H smooth locally (factor partial_s q by s-t). Away from the diagonal G is smooth. With a smooth local cutoff and variable r=t-s, differentiating a convolution-like term integral |r| H(s,s+r) f(s+r) dr k times for f in C^k gives finite sums of the same cusp-kernel operators applied to continuous derivatives of f. Each such operator maps C to C¹: differentiate at fixed t outside the diagonal, use the uniformly bounded first derivative and dominated convergence, including continuity of the resulting derivative. The away-diagonal terms are smooth. Hence P maps C^k to C^(k+1); bootstrap f=P f.

## 4. Sharpness: smooth tiny flattenings of the circle

Fix alpha in (0,1/2). On the angular circle choose smooth pi-periodic b_delta with 0<=b_delta<=1, b_delta(0)=1, supported in angular delta-neighborhoods of 0 and pi, delta->0, and zero elsewhere. Let

    rho_delta(theta)=1+(1/alpha-1)b_delta(theta),
    gamma_delta(theta)=u(0)+integral_0^theta rho_delta(v) tau(v) dv.

The integral over a full period vanishes by rho_delta(v+pi)=rho_delta(v) and tau(v+pi)=-tau(v). Thus gamma_delta is closed. For any phi!=theta choose a shortest signed angular interval as before; then

    u(theta)·(gamma_delta(phi)-gamma_delta(theta))
      = integral_theta^phi rho_delta(v) sin(theta-v) dv < 0.

The strict inequality follows from rho_delta>0 and the sine sign on either interval. In particular gamma_delta is injective modulo the period and regular; each normal exposes exactly its indicated point of the convex hull. Every boundary point of that hull has a supporting normal, and the corresponding exposed face is a singleton, so the curve is precisely the strictly convex boundary. It is smooth, of curvature 1/rho_delta, with extrema alpha and 1. Also

    sup_theta |gamma_delta(theta)-u(theta)|
      <= (1/alpha-1) integral_0^(2pi) b_delta(v)dv -> 0.

At theta=0 the position is exactly u(0), inward normal -u(0), and curvature alpha. Let d_delta(theta) be distance from that point, a_delta(theta) the corresponding chord ratio, and G_delta(theta) the arclength second-derivative ordinary kernel at that target (zero on the diagonal). Set C_alpha=(1/2)(1/2-alpha)>0. On any closed angular set away from 0, the uniform position convergence implies a_delta->1/2 uniformly, the circle's chord ratio. Near 0, (1) gives alpha/2<=a_delta<=1/2 and d_delta<=|theta|/alpha for the shortest angular representative. These two observations imply the uniform estimate

    eta_delta := sup_theta |G_delta(theta)-C_alpha d_delta(theta)| -> 0.

This is not a differentiation of a limiting curve in C²; the curvature at the defect is kept exactly alpha throughout.

Suppose a probability distance equilibrium nu_delta existed. Its common potential lambda_delta satisfies lambda_delta>=diam(X_delta)/2, by the triangle inequality integrated against nu_delta at any two boundary points. The diameter tends to 2, so lambda_delta>=1/2 for small delta. Thus

    integral G_delta(theta) dnu_delta(theta)
      >= C_alpha lambda_delta - eta_delta > 0

for all sufficiently small delta (angular pushforward of the probability is understood). But (2), already valid for an arbitrary finite probability measure, implies its continuous density at the target is minus half this integral, strictly negative. Contradiction. This establishes nonexistence for every fixed alpha<1/2, arbitrarily close in shape to a circle, with no numerical or weak-convergence premise.

The normalizing factor L_delta/(2pi)=mean rho_delta->1. If e>1/2 choose alpha strictly between max(0,1-e) and 1/2. For small delta these counterexamples satisfy the symmetric normalized bounds for e, since the normalized extremes tend to alpha and 1. Conversely at e<=1/3, 1+e<=2(1-e), giving m>=M/2. The exact universal symmetric tolerance is not determined by this ratio theorem.

## 5. Formal check, scope and priority

The companion [CurvatureKernel.lean](CurvatureKernel.lean) checks eight general ordered-field algebraic statements, including the disk/chord equivalence, both rolling-disk inequalities, the kernel sign at/near the ratio threshold, normalized tolerance conversion, and the limiting defect obstruction. It also checks three exact rational bounds used in the independent review of Agent62's earlier Neumann proof. The actual real-plane geometry, differentiability, integration, contraction and compactness arguments are analytic, not Lean-formalized in this file. Local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only; every named declaration elaborated with only propext, Classical.choice, Quot.sound. Source Git blob 6a44f97df19151694239ef6541774d25d9b498c2; SHA256 af6680347dcbf1ffa7cffc989676198c117083cd67af71f51b19d9406fd3783a.

Original Steinerberger §4.3's final remark already points to curvature 1/2 as a *local near-circle Taylor threshold*; that insight is credited, not claimed novel. The result here is the rigorous global sufficiency at m/M=1/2, every-ratio sharpness by actual smooth counterexamples, and direct Markov construction. It answers Q3 in the same original setting, not a second distinct original. Scoped searches on 2026-12-05 for distance-equilibrium curvature rolling disk, curvature ratio/half, and Björck/Finch maximum-distance integrals found the original remark, classical rolling-ball geometry and Finch arXiv:2611.31045, but no earlier global sharp ratio theorem or Markov construction. This is a bounded novelty assessment only. Q1's full geometric classification, Q2 (higher-dimensional positive equilibria), Q4 outside the established smooth curve and linked signed settings, and Q5 are separate open-ended tasks.
