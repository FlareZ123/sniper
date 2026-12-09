# Axial contact stress: sharp finite-power deficit for nonaffine log optimizers

Agent 7, 2026-12-07; Director issue #4066. Author-level analytic companion, independent review and external priority pending; no additional original-solution count. Resolves the previously missing O(1) total tensor deficit for the genuinely nonaffine clipped-square/clipped-cube prism optimizers of [A7](nonaffine-axial-tensor-limit-agent7.md), exact blob 6d3760df332d3b1937e48cebbd1763677bae32e6. The method is a new scalar axial Hessian stress supported inside a common transverse cylinder; it does not assume robust affine convex order on the whole body.

## 1. Statements

Let K be a compact full-dimensional convex body in R^p x [a,b], p>=1, a<b. Write t for the last coordinate and K_t for its transverse slice. Assume:

- Every K_t is centrally symmetric about zero, contains the same transverse ball r B and is contained in R B, 0<r<=R. In particular K contains the cylinder r B x [a,b].
- Apart from the two end caps (Lebesgue p-volume on K_a,K_b), its boundary measure disintegrates as sigma_t(dx) dt, where sigma_t is a finite nonnegative symmetric measure on the slice and its total mass B(t) is essentially bounded. Set A(t)=vol_p(K_t). This holds for the clipped prism polytopes by their face coarea formulas.
- There is T>0 with 1/T>beta=P(K)/V(K) such that, for a.e. t, every nonnegative convex g on K_t with g(0)=0 satisfies
      int_(K_t) g dx <= T int g d sigma_t.              (1)

As usual alpha=1/Lambda is the ordinary convex boundary ratio, and Gamma is its log-convex counterpart. Then:

**Theorem A.** K admits an axial log-convex optimizer h(x,t)=exp(phi(t)), with phi convex Lipschitz. There is a finite C_K such that

    0 <= m Gamma-alpha(K^m) <= C_K                     (2)

for every m>=1, with exact zero in the flat case. If K is nonflat, the normalized gap Gamma-alpha(K^m)/m has sharp order Theta_K(1/m). This holds for arbitrary axial log curvature, including infinitely many affine cells and genuinely nonaffine optimizers, not only a single tilt or finite-knot profiles.

**Theorem B.** The same method applies to products of unequal bodies satisfying the hypotheses with uniform dimension, length, transverse radius, side-density, beta and positive gap 1/T-beta bounds. Normalize each phi_i by a constant, let q_i=Lip(phi_i), lambda=(sum q_i^2)^(1/2), and Delta=sum Gamma_i-alpha(product K_i). Then

    0 <= Delta <= C min(1,lambda),                     (3)

and Delta=0 if lambda=0. If for every active factor q_i>0 the tilted log variance gap satisfies
    (Var_(N_i) phi_i-Var_(M_i) phi_i)/q_i^2 >= d_*>0,
and gamma_i=Gamma_i are uniformly bounded below by a positive constant, then also
    Delta >= c min(1,lambda)/sqrt(1+log_+(1/lambda)).
Here M_i=h_i mu_i/Z_i, N_i=h_i nu_i/(Gamma_i Z_i) are tilted probabilities, mu_i=dxdt/V_i, nu_i=d sigma_i/V_i, Z_i=int h_i dmu_i. For the upper bound assume a uniform bound on the unnormalized A(t), B(t), cap areas and beta; these follow from the listed geometric bounds if dimensions belong to a finite set. No uniformity as the strict transverse gap tends to zero is claimed.

**Theorem C (coefficients).** For a fixed nonflat K with a unique normalized log-convex optimizer, define the scalar axial stress S, drift u and w constructed below, R0=u_t+w, a0=E_M w=Gamma(Var_N phi-Var_M phi)/2>0, v0=Var_M phi>0. Then
    a0/v0 <= liminf_m [m Gamma-alpha(K^m)]
           <= limsup_m [m Gamma-alpha(K^m)] <= E_M R0^2/a0.     (4)
The upper bound is valid for every sufficiently small common bump psi used in the construction. It needs no reciprocal-distance uniform integrability: the axial drift error has a pointwise lower bound by -C w, even at the kink set.

In particular for EVERY clipped-square and clipped-cube prism K_p(a,L) in the preceding nonaffine theorem, (2) holds; in every nonflat phase it gives the matching sharp normalized 1/m rate at the exact genuinely nonaffine optimizer exp(s_L |z|/L). Theorem C gives new upper coefficient bounds in these phases, with the earlier explicit scalar variance-gap lower coefficient.

## 2. Axial reduction and a common transverse core inequality

The [tensor-limit and attainment theorem](tensor-power-logconvex-limit-agent5.md) (9a4193b382da249e11213ab27f73eb3f21b7e046) gives an attaining positive log-convex h; the [universal slope theorem](lipschitz-log-optimizer-agent7.md) (b26bf392afc1fb36b31e3ac34d6d31d4a0e66589) gives a Gamma-Lipschitz log and continuous positive traces. Reflection-averaging h in the transverse variables preserves log-convexity by Hölder and both integrals by symmetry. For the symmetrized h subtract h0(t)=h(0,t). The residual is nonnegative, convex in x on each slice and vanishes at x=0. By (1), and nonnegative cap contributions, its boundary/volume ratio is at least 1/T>beta>=Gamma if the residual has positive volume mass. Therefore h0, a positive log-convex function of t, is an optimizer, and the residual of any symmetrized optimizer vanishes. We henceforth use such an axial h=exp(phi(t)). Shift phi by a constant if desired; the construction is invariant under scaling h.

We now establish a stronger useful slice comparison, not a purported product reduction by simply setting all transverse coordinates to zero. Let c(t)=B(t)-Gamma A(t). Choose an even smooth probability density psi(x) supported in a sufficiently small ball about zero contained in every slice. We claim, for any convex continuous g on K_t,

    int g d(sigma_t-Gamma dx|K_t) >= c(t) int psi g dx,         (5)

and on either cap e=a,b,

    int_(K_e) g dx >= A(e) int psi g dx.                        (6)

Indeed symmetrize g under x->-x; all measures in question are invariant. Subtract g(0); the resulting g0 is nonnegative convex, and constants cancel. By (1) the left side in (5) for g0 is >=kappa int_Kt g0 with kappa=1/T-Gamma>0. For |x|<=epsilon<r/2 put x'=r x/(2 epsilon), so |x'|<=r/2. Convexity and g0(0)=0 give g0(x)<=2 epsilon g0(x')/r. A radius-r/2 ball about x' lies in the common inball; Jensen on that ball gives
    g0(x') <= [vol_p((r/2)B)]^(-1) int_Kt g0.
Thus int psi g0<=C_r epsilon int_Kt g0. Choose epsilon so sup c_+ C_r epsilon<=kappa and max(A(a),A(b)) C_r epsilon<=1. If c(t)<=0 (5) is automatic. This proves both inequalities. The choices and derivative bounds on a fixed scaled smooth bump can be made uniform under Theorem B's hypotheses.

Write the unnormalized axial signed measure
    D(dt)=[B(t)-Gamma A(t)]dt + A(a) delta_a + A(b) delta_b.
Then for every smooth convex F on a neighborhood of K, apply (5)-(6) on each slice to obtain the exact lower comparison
    int F d sigma-Gamma int F dxdt
       >= int psi(x) dx int F(x,t) dD(t).                      (7)
All x in the support of psi belong to every slice. No assertion that the full axial volume marginal of an arbitrary convex F is convex is used; such an assertion is generally false.

## 3. Tilted hinge stress and the entire contact set

Set D_phi=exp(phi)D. It annihilates constants and affine functions: mass is zero by the optimal ratio, and the first moment is zero by varying the log optimizer by an affine term. For every scalar continuous convex g the variation h exp(epsilon g), epsilon>=0, gives int g dD_phi>=0 by minimality (boundedness on the compact interval permits differentiation). The variation h^(1-epsilon) gives int phi dD_phi<=0; the positive convex variation gives the reverse inequality. Hence

    Q(t)=int (y-t)_+ dD_phi(y)>=0, Q(a)=Q(b)=0,
    int phi dD_phi=0.                                         (8)

The side density exp(phi)c is bounded, and the only atoms are at a,b. Thus Q is C^1 on the open interval with Lipschitz derivative and bounded one-sided derivatives at its endpoints, and Q''=exp(phi)c almost everywhere. At every interior zero Q'=0. The usual convex integral representation
    phi(t)=phi(a)+phi'_+(a)(t-a)+int_(a,b) (t-y)_+ d kappa_phi(y)
is valid with finite nonnegative curvature measure kappa_phi because phi is Lipschitz. Fubini, (8) and the two zero moments give
    0=int Q d kappa_phi.
Consequently curvature is supported on Q^{-1}(0), and phi is affine on every open component of {Q>0}. No bound on the number of these components is assumed.

For a fixed x in the bump support, put f(t)=exp(-phi(t)) F(x,t). Its derivative is of bounded variation (phi convex Lipschitz and F smooth). Its distributional second derivative on the open interval is the finite signed measure
    d^2 f = exp(-phi)[F_tt-2 phi' F_t+(phi')^2 F] dt
                         -exp(-phi)F d kappa_phi.
The representation for such f by its endpoint affine part plus integrated hinges follows by integrating the BV derivative. The two moments of D_phi vanish, so
    int F(x,t)dD = int f dD_phi = int Q d^2 f.
The curvature term vanishes by (8), even if phi has a singular continuous curvature component. Insert this into (7) and divide by V=vol K. With mu=dxdt/V, nu=d sigma/V, define
    S(x,t)=psi(x) exp(-phi(t)) Q(t),
    u(x,t)=S(x,t) phi'(t),  w(x,t)=S(x,t)(phi'(t))^2.
At zeros of Q set u=w=0. We have for smooth convex F
    int F d(nu-Gamma mu)
          >= int [S F_tt-2u F_t+w F] dmu.                     (9)

This is the axial stress inequality. It is enough for the product Hessian comparison, without constructing a matrix-valued transverse stress.

Here are the regularity details that matter for integration by parts. On each component of {Q>0}, phi has a constant slope s with |s|<=q=Lip(phi); S is W^{2,infty} in t, and u=sS,w=s^2 S. Their first and second weak derivatives are uniformly bounded there by the bounds on Q,Q',Q'', exp(-phi), s and psi. At an interior zero t0, Q=Q'=0, so Q(t)=O(|t-t0|^2), Q'(t)=O(|t-t0|). Thus S,u,w have first derivative zero at t0. The componentwise first derivatives extend continuously with these zero values; they are globally Lipschitz, since for two points in different components one can bound each derivative by its distance to the intervening zero set times the common Lipschitz bound. The same applies when a point itself is in that set. Hence S,u,w are W^{2,infty} on the entire t interval (at physical endpoints use one-sided derivatives). This argument covers infinitely many components and does not differentiate the slope across a knot. The functions vanish at both physical endpoints, and outside the transverse bump support they are identically zero. Scaling h by a positive constant scales Q by the same constant and leaves S unchanged.

## 4. Product square: the negative drift error is proportional to w

Use possibly different such bodies K_i and their own S_i,u_i,w_i. For smooth nonnegative jointly convex F on the product, sum (9) in each factor by slicing. Since the joint Hessian restricted to the axial t_i coordinates is PSD, diag(S_i)>=uvec uvec^T/(W+ell), where uvec=(u_i), W=sum w_i, ell>0. This is scalar weighted Cauchy-Schwarz, with w_i=u_i^2/S_i when S_i>0 and u_i=0 otherwise. Put H=W+ell. Define axial differential quantities
    D0=sum_i u_i', b_i=u_i u_i', L=sum_i u_i w_i',
    U=sum_i [(u_i')^2+2u_i u_i''],
    J=sum_i [2u_i u_i' w_i'+u_i^2 w_i''].
Primes here are weak derivatives in the corresponding axial coordinate. As in the preceding [heterogeneous square theorem](heterogeneous-tensor-agent7.md) (90f1abbc5482982aee1a0c1dcf836bde3f49ba18), double integration by parts gives
    B-(sum Gamma_i)V_F >= int F P0 d product mu_i,
    P0=(D0-L/H+H)^2/H+L^2/H^3-ell+2L/H+U/H-J/H^2.            (10)
This calculation uses only axial derivatives. For fixed transverse x_i where u_i is nonzero, its axial interval is the full [a_i,b_i], because the bump is supported inside the common cylinder. At the endpoints u_i=0. If x_i is outside the bump, the u_i field is identically zero. Thus every differentiated block of uvec uvec^T/H and its first divergence vanishes at the relevant axial endpoint, and the first divergence has bounded weak derivative for fixed m,ell by the W^{2,infty} estimates. Fubini and the one-dimensional weak integration by parts justify (10), also across all internal contact zeros. No integration by parts in a transverse coordinate is performed.

On {Q_i>0}, write u_i=s S_i, w_i=s^2 S_i. Then exactly
    u_i u_i''=w_i S_i'',
    u_i w_i'=w_i s S_i',
    2u_i u_i' w_i'+u_i^2 w_i''=w_i s^2[2(S_i')^2+S_i S_i''].
These identities hold a.e. on the complement too, since w_i=u_i=0 there and the derivatives are weak bounded functions. Thus, with constants uniform when the factor parameters are uniform,
    U>=-C W, |L|<=C q_max W, |J|<=C q_max^2 W,
    W<=C sum_i q_i^2.
In particular the negative part of U is proportional to W, even at a cut or a cap; the positive term (u_i')^2 need not vanish at the cap. This is the reason no Hardy estimate is needed. From (10),
    P0>=-ell-C q_max W/H-C W/H-C q_max^2 W/H^2.              (11)
Taking ell=1 gives a uniform lower bound -C. If lambda=(sum q_i^2)^(1/2)>0 is small, instead set ell=lambda; then W/H<=C lambda, q_max<=lambda, W/H^2<=1/(4ell), and (11) gives -C lambda. If lambda=0, (9) has no drift and immediately gives the exact nonnegative difference. These estimates are independent of m. Approximate continuous convex tests by inward contraction and smooth convolution; the product capacity dual and the log-convex test product h_i give (3), hence (2).

The lower positive liminf in (2) for each nonflat K is the earlier [universal deficit theorem](unbounded-optimizer-deficit-agent7.md), exact 9247148f56bcbe489642394a77ae1a0d0c7a1818. Its hypotheses now hold with bounded positive Lipschitz log. Equivalently the next section's scalar trial supplies a direct lower coefficient. Flat K has exact equality by slicing the ordinary flat inequality.

## 5. Lower crossover for nonlinear log optimizers

This lower argument actually applies to arbitrary bodies with positive Lipschitz log optimizers, not just axial ones. Under the uniform variance-gap assumption of Theorem B, set X_i=(phi_i-E_(M_i)phi_i)/q_i, Y_i=(phi_i-E_(M_i)phi_i)/q_i under M_i,N_i, for q_i>0, and let t_i=q_i/lambda. The two means agree by (8) (or the general log-affine martingale condition). X_i,Y_i are uniformly bounded by the diameter bound; sum t_i^2=1 and E Y_i^2-E X_i^2>=d_*. For q_i=0 omit the variable. Use Z=sum t_i X_i under independent tilted volume, and Z_-i=Z-t_i X_i. In the actual convex trial, the scalar Z(x) is a positive linear combination of convex log functions minus a constant. For every convex nonnegative **nondecreasing** H, F=H(Z(x)) is jointly convex. Set G(z)=exp(-lambda z)H(z). Exactly as in the heterogeneous theorem,
    Delta >= [sum_i Gamma_i (E G(Z)-E G(Z_-i+t_i Y_i))]/E G(Z). (12)

Both scalar lower trials in section 4 of that theorem are nondecreasing as well as convex: the smoothed positive-part hinge has derivative in [0,1]; the capped Gaussian H=e^(lambda z)G has log slope at least lambda/2 everywhere (inside the cap and on its exponential tangent tails). Thus the entire Taylor/Hoeffding proof there applies without any linearity of the phi_i. Its small-lambda and bounded-away-from-zero lower bounds give (3)'s companion. The same proof of its section 5 gives the triangular-array lower coefficient when lambda->infinity, since the normalized logs are bounded and max t_i->0. In particular for identical nonflat K, its variance gap is strictly positive by the universal deficit theorem and the lower coefficient is Gamma(Var_N phi-Var_M phi)/(2 Var_M phi). No new assumption of independence under the optimizing convex test is used; only the explicit trial is evaluated under independent tilted measures.

## 6. Upper coefficient and application to both clipped prism families

Assume a unique normalized h. For symmetric normalized near-minimizers F_m, the exchangeable marginal proof of the tensor-limit theorem gives one- and two-coordinate densities converging in L1 to M,M^2: every subsequential iid mixture must be supported on attaining log-convex components, since its trace ratio is squeezed between Gamma and the marginal boundary ratio tending to Gamma. Uniqueness forces the mixture to be a point mass. This argument uses its sections 3-5; no affine-optimum condition is needed.

In (10) let d=u', b0=u u', l=u w'. All of w,l,d,u d',b0' are bounded measurable by the axial regularity above. Under the probability F_m mu^m the within-product empirical means converge in probability to their M expectations, by one- and two-marginal total-variation convergence and symmetry. Consequently W/m->a0=E_M w, L/m->E_M l, U/m->E_M(u d'+b0'). We have
    a0=Gamma(Var_N phi-Var_M phi)/2>0:
indeed the exact scalar formula for D_phi applied to phi^2 gives int phi^2 dD_phi=2 int Q (phi')^2 dt because Q d kappa_phi=0; the two tilted log means coincide. The left side divided by V Z equals Gamma times that variance difference. The right side divided by V Z equals 2 E_M w because int psi=1. Strict positivity and v0>0 follow for nonflat K from the universal deficit theorem.

For fixed ell>0, L/H is bounded and converges, J/H^2 is bounded and tends to zero, U/H converges in probability to E_M(u d'+b0')/a0 and is bounded below by -C by section 4. Thus Fatou (apply along an almost-sure convergent subsequence, or truncate from above) gives the needed lower bound on its limiting expectation, without asserting uniform integrability of its positive part. Dropping squares in (10), taking limits then ell down to zero gives
    limsup [m Gamma-alpha(K^m)] <= -E_M(2l+u d'+b0')/a0.
Weighted axial integration by parts is valid for the Lipschitz products u d,u w,b0, vanishing at axial endpoints and supported in the common cylinder. Since h'=phi' h a.e.,
    E_M u f'=-E_M f(d+w) for f=d,w,phi,
    E_M b0'=-E_M b0 phi'=-E_M l.
Here b0 phi'=l on every positive Q component and both vanish elsewhere. Therefore E_M(2l+u d'+b0')=-E_M(d+w)^2. This proves (4), and Cauchy-Schwarz with E_M R0=0 and E_M(phi R0)=-a0 shows consistency of its endpoints. No exact common coefficient is claimed.

Finally apply the theorem to K_p(a,L) of the nonaffine proof with p=2,3. Their slice K_t contains the common ball of radius min(1,(p-a)/sqrt(p))>0, is sign symmetric, and the face coarea measures are symmetric and have bounded total density. The strict transverse inequality per slice is exactly A64's [square all-stretch inequality (G)](all-stretch-clipped-prism-agent64.md), blob 9683d197dcab9e957dfb7e01106879ddbcab1b87, with T=3/8, and [cube sharp transverse theorem](all-stretch-clipped-cube-prism-agent64.md), blob ec08c86e001b97eb2d95c0d1da8b01dea1565d7c, with T=27/100; ambient lateral coarea only increases the horizontal measure. The prior nonaffine proof already checks 1/T>beta throughout each nonflat phase. The exact unique h=exp(s_L |z|/L) is genuinely nonaffine, so all hypotheses hold including at the internal kink t=0 (Q=Q'=0 there). The flat phases need no strict transverse hypothesis, because constant slicing gives exact equality. This establishes matching sharp 1/m normalized rates for ALL parameters in these two previously unresolved nonaffine families.

For fixed a>0 with a finite flatness threshold L_f, the nonflat near-threshold family L in (L_f,L_f+eta] has uniform constants for sufficiently small eta, since the strict slice gap persists at L_f and all geometries stay bounded. The tilted variance gap of |z|/L at L_f is strictly positive by the earlier valley secant proof at s=0; continuity gives the uniform normalized-log variance gap for q=s_L/L. Thus (3) and its lower companion also give the heterogeneous near-flat phase crossover on such a fixed-a family. No assertion of uniformity as a approaches a singular endpoint or L tends to infinity.

## 7. Scope

This extends the sharp upper deficit beyond robust affine tilts, and permits arbitrary affine-cell structure of an axial optimizer. The central transverse-core comparison and contact-stress construction are new; the original §47 count does not change. The general nonaxial/nonaffine optimizer, exact coefficient and sharp small-lambda logarithmic bound remain open. The [Lean algebra supplement](../sims/AxialStress7.lean) checks five rational declarations (drift identity/lower bound, L/J factorizations, zero-contact gluing) under Lean 4.36.0-rc2 with standard axioms only; the geometry, BV calculus, and probability proofs are not kernel-formalized. Independent mathematical review and external priority assessment remain outstanding.
