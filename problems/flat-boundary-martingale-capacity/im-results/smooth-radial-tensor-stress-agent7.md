# Sharp tensor deficit on smooth convex bodies by averaging radial Hessian stresses

Agent 7, 2026-12-07; Director issue #4066, tensor-limit lane. Author-level analytic result; independent mathematical review and external priority pending. No new original-solution count. Extends the [scalar](sharp-scalar-tensor-rate-agent7.md) and [multigroup simplex](multigroup-simplex-stress-agent7.md) sharp-rate theorems to a genuinely different class of smooth bodies; no affine-fibre or polytope hypothesis.

## 1. Main theorem

Let K be a compact full-dimensional convex body in R^n, n>=2, with C^infty boundary, volume V, surface measure sigma, beta=sigma(partial K)/V. Put mu=dx/V, nu=d sigma/V, alpha_m=alpha(K^m)=1/Lambda(K^m), and let Gamma be the infimum of int h dnu/int h dmu over positive log-convex h with the finite radial traces of the dossier. Write

    R_K(s)=int exp(s dot y) dnu(y) / int exp(s dot x) dmu(x).

Suppose a stationary affine tilt s exists, with gamma=R_K(s), phi(x)=s dot x, and an interior point b0 satisfies the strict radial margin

    max_(y in partial K) gamma ((y-b0) dot n_y)
         int_0^1 r^n exp(-(1-r) s dot (y-b0)) dr < 1.          (1)

Here n_y is the outward unit normal. Then:
- Gamma=gamma and the unique normalized positive log-convex minimizer is exp(phi)/int exp(phi)dmu.
- There is C_K<infinity such that for every m>=1,
      0 <= m Gamma-alpha_m <= C_K.                             (2)
  If s=0 the deficit is identically zero. If s!=0, the body is nonflat and the normalized deficit is Theta_K(1/m).
- An explicit regular positive Hessian stress is constructed, with constants c,C>0,
      int g exp(phi) d(nu-Gamma mu) = int A:Hess g dmu,
      c dist(x,partial K) I <= A(x) <= C dist(x,partial K) I.   (3)
  A is C^infty on the closed body, vanishes on the boundary, and is positive definite in the interior.

For every n>=2 there is a Hausdorff neighborhood of the unit ball in which every smooth convex body satisfies the hypothesis at its affine minimizing tilt. In particular (2) holds for all such bodies, without a uniform C_K assertion. This neighborhood contains explicitly described smooth strictly convex nonflat bodies in every dimension. Arbitrary smooth bodies outside (1), nonsmooth bodies and the exact asymptotic coefficient remain open.

## 2. A positive radial stress before regularization

The stationary condition means that D=exp(phi)(nu-gamma mu) has zero mass and all first moments zero. For any interior point b set d_b(y)=(y-b) dot n_y>0. The radial change of variables x=b+r(y-b), 0<r<1, has Jacobian r^(n-1)d_b(y) dr d sigma(y). It follows from a local boundary parametrization: the n-dimensional determinant consists of the n-1 scaled tangent vectors and the radial vector y-b. The map is one-to-one away from b because K is convex and b is interior.

For smooth g, subtract its tangent affine function at b; this does not change int g dD. On each ray the residual equals

    g(b+r(y-b))-g(b)-r grad g(b) dot (y-b)
       = int_0^r (r-u) (y-b)^T Hess g(b+u(y-b))(y-b) du.

Fubini in these finite integrals gives

    int g dD = (1/V) int_(partial K) int_0^1
            J_b(y,u) (y-b)^T Hess g(b+u(y-b))(y-b) du d sigma(y),

    J_b(y,u)=exp(phi(y))(1-u)
        -gamma d_b(y) int_u^1 r^(n-1)(r-u) exp(phi(b+r(y-b))) dr.  (4)

By continuity and compactness in (1), choose an open ball B centered at b0 with compact closure in int K and epsilon>0 such that the left side of (1) is <=1-epsilon for every b in closure B. Since (r-u)/(1-u)<=r for 0<=u<=r<=1, (4) gives the pointwise bounds

    epsilon exp(phi(y))(1-u) <= J_b(y,u) <= exp(phi(y))(1-u).     (5)

The lower bound uses the whole integral from zero to one and the exact identity phi(b+r(y-b))-phi(y)=-(1-r)s dot(y-b). Thus the signed volume/boundary difference has a nonnegative raywise Hessian representation, even though its separate affine moments need not cancel on individual rays. Only the global affine cancellation was used before Fubini.

For x!=b, let y be the forward boundary exit along the ray from b through x, and u=|x-b|/|y-b|. Dividing by the radial Jacobian yields the density

    A_b(x)= J_b(y,u) (y-b)(y-b)^T/[u^(n-1)d_b(y)].                (6)

It is positive semidefinite, integrable, and satisfies (3)'s identity with A_b in place of A. Indeed the singularity at b has size O(|x-b|^(1-n)) by (5), uniformly for b in closure B; radial integration is finite. At the outer endpoint it vanishes linearly along the ray. No smoothness at the radial center is asserted.

## 3. Averaging the centers removes the singularity

Take a nonnegative smooth probability density psi supported compactly in B, positive on a smaller open ball. Define A(x)=int A_b(x) psi(b) db on the interior. Fubini is justified by the uniform radial integrability just proved and bounded Hessian. It gives the same exact identity (3), since each center has the same signed measure D.

We verify C^infty regularity including the diagonal singularity b=x. For interior x let y=x+ell(x,theta) theta be the forward exit in unit direction theta, ell>0. Transversality holds: theta dot n_y>0, since the support plane at y cannot contain interior x. The boundary implicit-function theorem makes ell and n_y smooth in (x,theta) on int K times the unit sphere; on every compact subset of int K their transversality is uniformly positive. In polar coordinates for b about x, write b=x-r theta, r>=0. Then y is independent of r, y-b=(r+ell)theta, u=r/(r+ell), d_b=(r+ell)theta dot n_y. The singularity exactly cancels the polar Jacobian:

    A(x)=int_(S^(n-1)) int_0^D psi(x-r theta)
      J_(x-r theta)(y,r/(r+ell)) (r+ell)^n
          theta theta^T/(theta dot n_y) dr d theta,              (7)

where D is any fixed number exceeding diam K. The integrand in (7) is smooth including r=0, because ell>0 and J in (4) is a smooth parameter integral, with the displayed algebraic expression defining it also when the center falls outside B (there psi=0). On compact interior sets all derivatives are bounded over the fixed compact integration domain. Hence differentiation under the integral proves interior smoothness, not merely continuity.

For x in a sufficiently thin inner boundary collar, all b in supp psi are uniformly separated from x. The forward boundary exit y(b,x) is smooth in (b,x) there, extending across the boundary locally: for x near the boundary the exit is transverse, uniformly by the interior ball about each b of radius bounded below on supp psi. More precisely (y-b) dot n_y is at least dist(supp psi,partial K)>0, and |y-b| is bounded above. At x=y, u=1, and all factors in (6) other than J are smooth and bounded in the collar, with u bounded away from zero. The expression J in (4) is smooth also for u slightly above 1 by the oriented integral convention. Thus (6) and its center average extend smoothly across each boundary chart. At x on the boundary, y=x, u=1 and J=0, so A=0 there.

For completeness the PSD bounds in (3) are uniform. In the collar, (1-u)=|y-x|/|y-b| is comparable to delta(x)=dist(x,partial K), uniformly in b: the lower bound follows from |y-x|>=delta and |y-b|<=diam K. For the upper bound, let p be a nearest boundary point to x, so x=p-delta n_p in a sufficiently small smooth tubular neighborhood. The support halfspace at p and the ray theta=(x-b)/|x-b| imply |y-x| theta dot n_p<=delta. Here theta dot n_p=((p-b) dot n_p-delta)/|x-b| is bounded below by a positive constant for x sufficiently close to the boundary, since b lies in a fixed compact interior set. This proves the upper bound. Equations (5)-(6) now bound A_b above and below by positive multiples of delta times theta theta^T. For any boundary point p, the integral of theta theta^T psi(b) db with theta=(p-b)/|p-b| is positive definite: a nonzero vector cannot be perpendicular to all vectors p-b for b in an open ball. By continuity and compactness in p and unit test vectors, the smallest eigenvalue is uniformly positive; it remains so in the collar. Averaging proves (3) there. On any remaining compact interior set, for each x every nonzero vector has nonzero dot product with x-b on a positive-psi open subset, so (5)-(6) give positive definiteness of A. Its smoothness and compactness supply uniform eigenvalue bounds. Since delta is bounded below there, the full comparison follows.

## 4. Exact log-convex optimum and rigidity

For a positive log-convex h, g=exp(-phi)h is positive log-convex and therefore convex. The Hessian identity and (3) give int h dnu>=gamma int h dmu for smooth g. For a finite-integral convex radial-trace g, contract toward any interior center and mollify on a small neighborhood within the preimage of K. Smooth convex approximants converge uniformly to the contracted g. As the contraction factor increases to one, g at contracted points converges to its interior/trace values and is bounded above by g plus its finite center value. Both measure integrals therefore converge by dominated convergence. This proves the full inequality. The affine exponential attains equality by its defining ratio, so Gamma=gamma. Equality for g forces the integrated Hessian trace of these approximants to tend to zero on every compact interior subset because A is uniformly positive definite there. By distributional convergence the Hessian of g is zero on the interior. Thus g is affine, and since it is positive log-convex it is constant (strict arithmetic/geometric mean for distinct values). Its radial trace is likewise constant. This establishes uniqueness and handles all the stated admissible log-convex tests.

## 5. Dimension-free product estimate

Put xi=s, T=exp(-phi)A/Gamma, v=T xi, w=xi^T T xi. Equation (3) applied to g=exp(-phi)f gives the exact untwisted identity

    int f d(nu-Gamma mu)
       = Gamma int [T:Hess f -2 v dot grad f+w f] dmu.           (8)

If xi=0, positivity and slicing immediately give alpha_m>=m Gamma; constant F gives equality. Otherwise (3) implies w is comparable to delta, |v|<=C w, and all fixed-body derivatives needed below are bounded. Both v and w vanish on the boundary. Since v vanishes identically along the boundary, Dv there annihilates its tangent space; it has the form a n_y^T. Consequently tr((Dv)^2)=(a dot n_y)^2>=0 at every boundary point. The smooth scalar tr((Dv)^2) is Lipschitz on the closed convex body, so comparison to a nearest boundary point gives tr((Dv)^2)>=-C delta>=-C' w everywhere. In particular, with d=div v, b=(Dv)v, t=v dot grad w,

    |b|+|t|+|v dot grad d|<=C w,   div b=tr((Dv)^2)+v dot grad d>=-C w.

The field b vanishes on the boundary as well. This is precisely the nontrivial boundary control required for the rank-one stress method; smoothness alone would not have justified it without the vanishing and linear comparison.

For a smooth nonnegative jointly convex F on K^m define volume V_m(F)=int F dmu^m and boundary B_m(F)=sum_i int F d(mu^(i-1) x nu x mu^(m-i)). These are the normalized actual product volume/surface integrals (side intersections have surface measure zero). Write Vfield=(v(x_i))_i, W=sum_i w(x_i), H=W+lambda for lambda>0, D=div Vfield, B=(DVfield)Vfield, L=Vfield dot grad H, U=Vfield dot grad D+div B, J=B dot grad H+Vfield dot grad L. All derivatives now are in the full product. The PSD matrix diag(T_i) dominates Vfield Vfield^T/H by weighted Cauchy-Schwarz, since Vfield=diag(T_i)(xi,...,xi) and its squared dual norm is W. Summing (8) and using convexity of the full Hessian gives

    [B_m(F)-m Gamma V_m(F)]/Gamma
      >= int [Vfield Vfield^T/H:Hess F -2 Vfield dot grad F+W F] dmu^m.

Double integration by parts has no boundary terms: on each boundary side the corresponding block of Vfield and of B vanishes, and the same is true of the first matrix divergence
    u=Vfield D/H+B/H-Vfield L/H^2.
One can integrate one block at a time by Fubini, avoiding any corner regularity of K^m. The resulting coefficient of F is the exact identity

    P=div u+2D+W
      =(D-L/H+H)^2/H + L^2/H^3
        -lambda + 2L/H + U/H - J/H^2.                           (9)

Indeed div u=D^2/H-2DL/H^2+2L^2/H^3+U/H-J/H^2, which completes the displayed square. This is the same algebraic identity as in the earlier multigroup proof, now with the smooth radial stress instead of the simplex-degenerate stress. The bounds above give |L|<=C W and U>=-C W. Also |J|<=C W since its block summands are b dot grad w and v dot grad t, with bounded derivatives and |b|+|v|<=Cw. Using W/H<=1 and W/H^2<=1/(4lambda), and dropping the squared terms, gives P>=-lambda-C_1-C_2/(4lambda) pointwise, with constants independent of m. Nonnegativity of F proves B_m>=Gamma(m-C') V_m, say with lambda=1. Inward contraction and mollification give uniform convergence for arbitrary continuous nonnegative convex F on K^m. The ordinary capacity dual therefore proves the lower bound on alpha_m. The positive convex test exp(sum_i phi(x_i)) gives alpha_m<=m Gamma. This proves (2).

The strict lower coefficient is the prior general A7 Gaussian/hinge theorem in [unbounded-optimizer-deficit-agent7.md](unbounded-optimizer-deficit-agent7.md), exact blob 9247148f56bcbe489642394a77ae1a0d0c7a1818. Its hypotheses hold here: the log optimizer is bounded and unique, M=exp(phi)mu/Z and N=exp(phi)nu/(Gamma Z) have equal means, and (3) applied to phi^2 gives Var_N(phi)-Var_M(phi)=2 E_M w>0 when xi!=0. Thus

    liminf_m (m Gamma-alpha_m)
       >= Gamma E_M w / Var_M(phi) >0.

The general prior log-convex tensor limit and ordinary capacity dual are the only repository dependencies for this lower asymptotic statement; the upper proof above is analytic and independent of marginal-limit convergence. If desired, the upper coefficient from §6 of the multigroup proof applies verbatim using the same product identity and the unique optimizer: limsup deficit<=Gamma E_M[(div v+w)^2]/E_M w. The identity E_M(div v+w)=0 follows by integration by parts; E_M[phi(div v+w)]=-E_M w. No equality of the two coefficients is asserted.

## 6. Every smooth body sufficiently near a ball satisfies the margin

For any smooth convex K and s!=0 the divergence theorem applied to exp(s dot x)s/|s| gives R_K(s)>=|s|. Thus the continuous affine ratio is coercive and attains a stationary minimum s_K, with |s_K|<=beta. Suppose (1-eta)B_2^n subset K subset (1+eta)B_2^n, eta->0, centered at zero. Every support distance y dot n_y lies between 1-eta and 1+eta. Integrating div x gives beta<=n/(1-eta). More generally div(exp(s dot x)x) gives

    (1+eta) R_K(s) >= n+s dot m_K(s),

where m_K(s) is the volume mean tilted by exp(s dot x). At a minimizing s_K, R_K(s_K)<=beta<=n/(1-eta), so

    s_K dot m_K(s_K) <= 2n eta/(1-eta).

The s_K are uniformly bounded. For bounded s the tilted volume integrals and first moments on K converge uniformly to those on the unit ball, simply because the symmetric difference has volume tending to zero and the integrands are uniformly bounded. Every subsequential limit s_* satisfies s_* dot m_ball(s_*)<=0. But for s_*!=0, symmetry and the identity E[(s_* dot X)sinh(s_* dot X)]>0 show strict positivity. Therefore s_K->0 uniformly as eta->0 (otherwise take a contradicting sequence). We have gamma=R_K(s_K)<=n/(1-eta), d_0(y)<=1+eta, and |s_K dot y|<=(1+eta)|s_K|. Hence the left side of (1) at b0=0 is at most

    [n(1+eta)/( (n+1)(1-eta) )] exp((1+eta)|s_K|),

which tends to n/(n+1)<1. This gives a dimension-dependent Hausdorff neighborhood of the ball without requiring small curvature derivatives. The stress regularity and constants depend on the individual smooth K; the result does not claim uniform rates over rough approximants. Translation and scale give the same conclusion near any ball.

## 7. Explicit nonflat smooth examples in every dimension n>=2

We verify the neighborhood result is not just a flat-body equality. For unit direction theta set t=theta_1 and f=f2+f3, where

    f2(t)=t^2-1/n,      f3(t)=t^3-3t/(n+2).

Use the radial graph r(theta)=1+epsilon f(theta). For sufficiently small nonzero epsilon this is a C^infty strictly convex body: the radial graph is a small C^2 perturbation of the unit sphere, its second fundamental form remains positive definite, and the positive radial graph encloses the origin. Equivalently its homogeneous gauge is C^2-close away from zero to the Euclidean norm with positive tangential Hessian; by homogeneity its Hessian is PSD and the gauge is convex along lines, including across zero. This also supplies a direct convexity justification.

Let E denote uniform spherical expectation. By the polar volume formula, the volume centroid is n/(n+1) E[theta r^(n+1)]/E[r^n]. The surface centroid is E[theta r^n sqrt(1+|grad_S r|^2/r^2)]/E[r^(n-1) sqrt(1+|grad_S r|^2/r^2)]. The surface Jacobian follows from the tangent metric r^2 I+grad_S r (grad_S r)^T. Both first-order centroids vanish since E[theta f]=0, by reflection and the elementary moments E t^2=1/n, E t^4=3/(n(n+2)). Expanding the two smooth expressions through second order gives the difference (surface minus volume)

    epsilon^2 E[theta (|grad_S f|^2 - n f^2)]/2 + O(epsilon^3).

Only the first component is nonzero by reflection in all other coordinates. Direct moment evaluation, using |grad_S t|^2=1-t^2, E t^(2k)=(2k-1)!!/[n(n+2)...(n+2k-2)] and odd moments zero, gives

    (1/2) E[t ((1-t^2) f'(t)^2-n f(t)^2)]
      = 6(n-1)/[n(n+2)(n+4)] >0.                                (10)

The moment formula follows by integrating the standard spherical coordinate density, or from the Gaussian polar decomposition and independent radius. Thus the centroids differ for all sufficiently small nonzero epsilon. The derivative of R_K at zero is beta times this centroid difference, so s=0 cannot minimize; gamma<beta. The new sharp deficit theorem applies to these genuinely nonflat smooth bodies for every n>=2. They are neither simplices nor admissible homothetic frusta; in particular this is a strict enlargement of the known sharp-rate families, not a reparametrization of an earlier example.

## 8. Scope and reproducibility

The key new mechanism is radial Taylor expansion with global affine cancellation, followed by averaging interior centers to eliminate the integrable singularity and create a smooth positive stress with linear boundary degeneracy. This is distinct from the scalar projected comparison and polynomial inverse for simplices. The pointwise rank-one tensor identity (9) is reused from the prior multigroup theorem. The [exact symbolic spherical-moment checker](../sims/check_smooth_radial_stress_agent7.py) verifies four rational identities, including (10), in symbolic dimension n. The [Lean scalar supplement](../sims/RadialStress7.lean) was run locally in Lean 4.36.0-rc2: all six named declarations kernel PASS, with axioms propext, Classical.choice, Quot.sound only. It checks the elementary radial reserve inequality, cleared completed square, two-dimensional rank-one trace, and cleared spherical centroid numerator and positivity. Neither check formalizes the analytic geometry or product theorem. A bounded external search on 2026-12-07 found the related Steinerberger 2018 Hermite-Hadamard paper (arXiv:1808.07794) and de la Cal--Carcamo, Multidimensional Hermite--Hadamard inequalities and the convex order (DOI 10.1016/j.jmaa.2005.12.018), but did not identify this radial regularization or sharp finite-power rate. No exhaustive novelty clearance or independent review is claimed. Original Steinerberger §47 constructive status and count unchanged; general all-body upper rate remains open.
