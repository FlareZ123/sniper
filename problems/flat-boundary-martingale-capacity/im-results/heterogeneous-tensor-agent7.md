# Uniform heterogeneous tensor deficit and finite-type coefficient bounds

Agent 7, 2026-12-07; Director issue #4066. Author-level analytic companion, independent review and external priority pending; no additional original-solution count. Extends [the homogeneous nonsmooth stress theorem](nonsmooth-robust-tensor-agent7.md) (exact blob 6c45ad1a14547770295cd2eda8cbe7d871a4de00) and [uniform crossover theorem](uniform-tensor-crossover-agent7.md) (534e4f62df05ce5f3ae7fdbe7def3a3441c5ac0d). The genuinely new step is a coordinatewise marginalization cap, which permits weighted two-coordinate Hardy estimates even for completely unequal tilt magnitudes and unrelated factor geometries.

## 1. Statement

For each i let K_i be a full-dimensional compact convex body in its own Euclidean space, with centroid zero, normalized volume mu_i=dx/V_i, unnormalized boundary ratio measure nu_i=d sigma_i/V_i, beta_i=nu_i(partial K_i), and delta_i=dist(x_i,partial K_i). Let s_i be a stationary affine exponential tilt, gamma_i=int exp(s_i.y)d nu_i / int exp(s_i.x)d mu_i. Assume robust convex order in the sense of the nonsmooth stress theorem, with a common epsilon>=epsilon_0>0. Assume 2<=dim K_i<=n_0 and r B subset K_i subset R B for fixed 0<r<=R. By that theorem gamma_i is the optimum log-convex boundary ratio Gamma_i. Let P=product_(i=1)^m K_i in the orthogonal direct sum and alpha(P)=1/Lambda(P) its ordinary convex boundary-capacity dual. Define

    Delta(P)=sum_i gamma_i-alpha(P),    lambda=(sum_i |s_i|^2)^(1/2).

**Theorem A.** Uniformly in the number, choice, order and dimensions of factors,

    c min(1,lambda)/sqrt(1+log_+(1/lambda))
      <= Delta(P) <= C min(1,lambda)                     (1)

when lambda>0, and Delta(P)=0 when lambda=0. Constants depend only on n_0,r,R,epsilon_0. In particular a heterogeneous sequence of products has deficit tending to zero iff its aggregate Euclidean tilt norm tends to zero; its deficit is bounded away from zero iff that norm is bounded away from zero. For any fixed sequence of such factors, the deficits of growing products remain bounded, and are eventually bounded below by a positive constant if any factor has nonzero tilt. No equal-factor, comparability-of-tilts, equal-dimension or boundary regularity hypothesis is needed.

**Theorem B.** Suppose additionally that the factors come from a fixed finite set K_j (j=1,...,k), with multiplicities m_j, total m tending to infinity, and m_j/m->p_j. Assume at least one j with p_j>0 has s_j!=0. Define tilted probability laws M_j=exp(s_j.x)mu_j/Z_j, N_j=exp(s_j.y)nu_j/(gamma_j Z_j), where Z_j=int exp(s_j.x)dmu_j, and phi_j(x)=s_j.x. Take any exact stress T_j from the nonsmooth theorem, and set

    u_j=gamma_j T_j s_j,    w_j=gamma_j s_j^T T_j s_j,
    R_j=div u_j+w_j,
    a_j=E_(M_j) w_j=gamma_j (Var_(N_j) phi_j-Var_(M_j) phi_j)/2,
    a=sum_j p_j a_j,    v=sum_j p_j Var_(M_j) phi_j.

Then a,v>0 and

    a/v <= liminf Delta(P) <= limsup Delta(P)
           <= [sum_j p_j E_(M_j) R_j^2]/a.                (2)

The coefficients coincide if every positive-proportion type has R_j=-(a/v)(phi_j-E_(M_j)phi_j) almost everywhere. This is a sufficient condition, not an asserted existence result. In addition, the lower coefficient construction extends to arbitrary triangular arrays satisfying the hypotheses of Theorem A whenever lambda->infinity (section 5).

## 2. Boundary ratios, and the coordinate marginalization lemma

For a continuous nonnegative jointly convex F on P, write

    V(F)=int F d product mu_i,
    B_i(F)=int F d(nu_i x product_(j!=i) mu_j),
    B(F)=sum_i B_i(F).

For a nonzero test V>0. The codimension-one surface of an orthogonal Cartesian product is the union of single-factor faces up to surface-null intersections; this follows from Fubini and the area formula on the Lipschitz boundary charts. Hence alpha(P)=inf B(F)/V(F) by the established ordinary capacity dual. The exponential test F=exp(sum s_i.x_i) gives alpha(P)<=sum gamma_i.

Let A_i F be the function obtained by integrating F over x_i against mu_i and extending constantly in that coordinate. It is continuous, nonnegative and jointly convex, preserves V, and

    B_i(A_i F)=beta_i V(F),
    B_j(A_i F)=B_j(F)  for j!=i.                         (3)

The second equality is Fubini, valid also on the j-th boundary face. Thus whenever B_i(F)>beta_i V(F), replace F by A_i F. Each such replacement leaves every other ratio unchanged, including any previously corrected one. After at most m replacements we have a test with no larger total ratio and with

    B_i(F)<=beta_i V(F)  simultaneously for all i.       (4)

Consequently the capacity infimum can be restricted to (4). The same holds for tests smooth on a neighborhood: average a smooth extension over a compact factor, preserving smoothness and convexity on P; in using the stress identity it suffices to approximate first by inward contraction and convolution, then apply (3). This step is essential: a bound on total B alone cannot bound the weighted traces for arbitrarily unequal tilts.

Uniformly beta_i<=n_0/r by the divergence identity for x, gamma_i<=beta_i by the constant log-convex test, and gamma_i>=dim(K_i)/R>=2/R by the tilted divergence argument in the crossover theorem. Also |s_i|<=gamma_i by divergence of exp(s_i.x)s_i/|s_i|. Write Q=n_0/r, q_i=|s_i|<=Q, A=sum q_i^2=lambda^2.

## 3. Weighted Hardy inequality and uniform upper bound

The two-coordinate Hardy proof from the nonsmooth theorem works for any pair of distinct factors, with a common constant H depending only on the indicated geometric family:

    int F/(delta_i+delta_j) d product mu <= H(V+B_i+B_j). (5)

Indeed fix the other coordinates, take radial endpoints y_i,y_j from their own centroids and inward fractions a,b. On a+b=t<=1/2, convexity gives f(a,b)<=(b/t)f(0,t)+(a/t)f(t,0). Integrating f/t along this segment gives at most [f(0,t)+f(t,0)]/2. The radial Jacobians on this triangle are bounded above/below using r,R,n_0, delta_i>=r a, delta_j>=r b. The complementary region has bounded reciprocal. The actual single-boundary traces give (5).

Suppose weights p_i>=0 sum to one and max p_i<=1/2. The capped simplex of such p is the convex hull of (e_i+e_j)/2, i!=j: a vertex with two strictly intermediate coordinates could be perturbed in opposite directions, and exactly one intermediate coordinate is impossible because the other coordinates are multiples of 1/2 and the sum is one. Equivalently a constructive pairing divides the unit circle into successive intervals of lengths p_i, pairs t with t+1/2 modulo one, and assigns the resulting unordered pair its probability. No interval of length <=1/2 contains both endpoints except at a null endpoint set. Thus write p as a convex combination with weights theta_ij. By convexity of the reciprocal and (5),

    int F/(sum_i p_i delta_i) d product mu
      <= 2 sum_(i<j) theta_ij int F/(delta_i+delta_j) d product mu
      <= 2H[V+2 sum_i p_i B_i]
      <= 2H(1+2Q)V                                     (6)

for tests satisfying (4). Unlike an equally weighted Hardy estimate, (6) does not require the factors to repeat.

For each i the earlier exact stress theorem gives (after untwisting)

    B_i-gamma_i V= int [S_i:Hess_i F-2u_i.grad_i F+w_i F] d product mu,
    S_i=gamma_i T_i, u_i=S_i s_i, w_i=s_i^T S_i s_i.       (7)

The uniform stress estimates proved there give

    c q_i^2 delta_i<=w_i<=C q_i^2 delta_i,
    |u_i|<=C q_i delta_i, |Du_i|<=C q_i, |D^2u_i|<=C q_i/delta_i,
    |grad w_i|<=C q_i^2, |D^2w_i|<=C q_i^2/delta_i.        (8)

At q_i=0 the corresponding u_i,w_i vanish. Constants are uniform because dimensions belong to a finite set and the inball, outer ball and robustness parameters are uniform. The weighted gamma_i in (7) is absorbed into S_i, so there is no assumption of common gamma.

Write Ufield=(u_i)_i, W=sum w_i, H0=W+ell for ell>0, D0=div Ufield, bfield=(DUfield)Ufield, L=Ufield.grad H0, U=Ufield.grad D0+div bfield, J=bfield.grad H0+Ufield.grad L. By PSD Cauchy-Schwarz, diag(S_i)>=Ufield Ufield^T/H0. The joint Hessian of F is PSD. The same blockwise double integration by parts as in the nonsmooth theorem (each differentiated block of the matrix and its first divergence has zero trace and Lipschitz zero extension in that variable) yields

    B-(sum gamma_i)V >= int F P0 d product mu,

    P0=(D0-L/H0+H0)^2/H0 + L^2/H0^3
              -ell+2L/H0+U/H0-J/H0^2.                    (9)

The identity follows by expanding the double divergence of Ufield Ufield^T/H0; the rational algebra is checked in the Lean supplement. Each term in the blockwise derivative with a second derivative O(1/delta_i) contains a compensating u_i or b_i factor. Hence integration is legitimate even with nonsmooth boundaries, for fixed m,ell. The uniform estimates (8) give

    |L|<=C sum_i q_i w_i<=C q_max W,
    U>=-C sum_i q_i^2=-C A,
    |J|<=C sum_i q_i^2 w_i<=C q_max^2 W.

For the last bound, b_i=(Du_i)u_i=O(q_i^2 delta_i), t_i=u_i.grad w_i=O(q_i^3 delta_i), grad t_i=O(q_i^3), and the i-th summand of J is b_i.grad w_i+u_i.grad t_i. Thus dropping the squares gives

    P0>=-ell-C q_max-C A/H0-C q_max^2 W/H0^2.            (10)

When A=0, (7) immediately gives Delta=0. Otherwise take ell=lambda=sqrt(A). Since q_max<=lambda and W/H0^2<=1/(4ell), (10) is bounded below by -C lambda. This gives the small-lambda upper estimate for all m.

If A>=2 Q^2, each p_i=q_i^2/A<=1/2. Take ell=1 in (10). All terms are bounded below uniformly except A/H0, which is at most 1/(c sum_i p_i delta_i) on the interior by (8). Restrict to (4) and apply (6); then int F P0>=-C V with uniform C. If A<2 Q^2 the already proved -C lambda bound is uniform as well. Smooth approximation and (3) therefore prove the upper half of (1). Note that (3) also permits uniform estimates for actual minimizing sequences without any symmetry requirement.

## 4. Lower crossover bound: weighted independent scalar tests

Let M_i,N_i be the tilted probabilities as in Theorem B. Their barycenters agree by stationarity. For q_i>0 set e_i=s_i/q_i, X_i=e_i.(x_i-E_(M_i)x_i) under M_i, Y_i the same centered variable under N_i, and t_i=q_i/lambda. For q_i=0 set t_i=0 and ignore the corresponding variables. All scalar variables are mean zero and bounded by D=2R, and

    d_i=E Y_i^2-E X_i^2>=d_*>0 for active i.

Indeed robustness on the quadratic (e_i.x)^2 gives this uniform variance gap using the centroid-cone radial identity B(g)=2/dim(K_i) int g dmu_i, a common inball lower bound and uniformly bounded normalizing constants. Let independent X_i define Z=sum t_i X_i, Z_-i=Z-t_i X_i, and let Y_i be independent. Then sum t_i^2=1. For a nonnegative convex scalar H, the product trial F(x)=H(sum_i t_i e_i.(x_i-E_(M_i)x_i)) is convex. Put G(z)=exp(-lambda z)H(z); the exponential twist of the joint measure gives exactly

    Delta(P)>= [sum_i gamma_i (E G(Z)-E G(Z_-i+t_i Y_i))]/E G(Z).  (11)

The denominator is positive for our chosen tests. Terms with t_i=0 vanish. By Hoeffding's lemma Z_-i is uniformly subgaussian, as sum t_i^2<=1; adding a shift u t_i X_i or u t_i Y_i for 0<=u<=1 preserves uniform exponential moment bounds and the shifted Gaussian tail estimate.

For 0<lambda<=1 take the smoothed hinge H(z)=(1/2)int_(-1)^1 (z+h+u)_+ du with h=1+D+2D sqrt(2 log(1/lambda)). Then 0<=H'<=1, H''=1/2 on (-h-1,-h+1) and zero elsewhere a.e., and H=z+h above this interval. For any of the shifted variables W' just described,

    E|G''(W')+2lambda|<=C[lambda^2(h+1)+Pr(W'<-h+1)^(1/2)]
                      <=C'lambda^2(h+1).

The first inequality follows from G''=exp(-lambda z)(H''-2lambda H'+lambda^2 H), Cauchy-Schwarz for the tail terms and |1-exp(-lambda z)|<=lambda |z| exp(lambda|z|); the second follows from the uniform subgaussian tail and the choice of h. Second-order Taylor with integral remainder and first-moment cancellation gives for the i-th summand in the numerator of (11) a main term gamma_i t_i^2 lambda d_i, with error <=C gamma_i t_i^2 lambda^2(h+1). The total main term is >=gamma_min d_* lambda and the total error is <=C lambda^2(h+1), since sum t_i^2=1. For sufficiently small fixed lambda_0 and lambda<=lambda_0 the numerator is >=c lambda. The denominator is <=C(h+1) by the same uniform exponential moment bound. This proves the claimed logarithmic lower bound in that range.

For lambda>=lambda_0 take G0(z)=exp(-k z^2/2), choose k>0 small, and let G equal G0 on |z|<=lambda/(2k), extending its logarithm by its tangent lines outside. Then H=exp(lambda z)G is positive convex whenever lambda^2>=4k, by the explicit central second derivative and matching affine-exponential tails. Also 0<G<=1. Uniformly E G0''(Z_-i)<=-k/2 for small k because E Z_-i^2<=D^2 and G0''(z)<=-k+(3/2)k^2 z^2. The Taylor numerator for G0 is at least (k/4)sum gamma_i t_i^2 d_i minus C k^(3/2) sum gamma_i |t_i|^3. Since sum |t_i|^3<=1, the error is O(k^(3/2)). The cap changes the second derivative by at most k eta(k,lambda_0) with eta->0 as k->0, uniformly for lambda>=lambda_0 (the tail is bounded by the polynomial times Gaussian at lambda_0/(2 sqrt(k))). First-moment cancellation bounds its additional numerator error by C k eta. Choose k once sufficiently small. The numerator is >=c'>0 and denominator <=1. This completes Theorem A.

## 5. Coefficient lower bound for arbitrary arrays, and upper bound for finitely many types

First suppose lambda->infinity in any array. Retain the scalar notation of section 4 and set

    v_m=sum t_i^2 Var(X_i),   a_m=(1/2)sum gamma_i t_i^2 d_i.

Both are bounded above and bounded away from zero (for v_m use the common inball and the positive lower bound on tilted volume densities). Also max t_i<=Q/lambda->0. Along every subsequence where a_m->a_* and v_m->v_*, the bounded triangular-array CLT gives Z converging in law to N(0,v_*). For a fixed arbitrary k>0 the capped G0 trial above is convex for all sufficiently large lambda. The second derivative cap error tends uniformly to zero. Taylor remainder is bounded by C_k sum |t_i|^3<=C_k max t_i->0, and E G0''(Z_-i) tends uniformly in i to its normal expectation (Z_-i differs from Z by a uniformly vanishing amount and G0'' has bounded derivative). Therefore the numerator of (11) tends to -a_* E G0''(N), the denominator to E G0(N)>0. Gaussian integration gives -E G0''(N)/E G0(N)=k/(1+k v_*). Let k->infinity. This proves

    liminf (Delta(P)-a_m/v_m)>=0                         (12)

for any such array (by subsequence compactness). For fixed finite types as in Theorem B, lambda^2/m->sum p_j q_j^2>0; a_m/v_m->a/v in its notation, since multiplication by lambda^2 cancels the t_i^2 normalization and phi_j=q_j e_j.x. This is the lower side of (2).

For the upper side take smooth nonnegative near-minimizers F_m normalized by V=1 and with B-alpha(P)->0; symmetrize separately within each type. Marginalization (3) can be applied by type if needed, though no coordinate cap is needed in the following limiting argument. Let F_(j,m) be the marginal density over the type-j block, and B_(j,m) its sum of single-face ratios. By Theorem A applied to each block and the exponential upper bound for the whole product,

    m_j gamma_j-C <= B_(j,m) <= m_j gamma_j+(k-1)C+o(1)

for every nonempty block. Thus for every type with p_j>0 its boundary mean per factor tends to gamma_j. Apply the earlier [compact conditional-mixture theorem](positive-tensor-rate-agent7.md) (faa081c2c521901b12613ae07a8cab278e493fcd), Corollary G+, to this symmetric marginal: every fixed interior marginal tends in L1 to M_j^tensor l; convexity also gives local uniform convergence of the density on the interior (standard local convex-function compactness, since the positive limiting density is continuous). In particular one- and two-coordinate marginals yield convergence in probability of within-type empirical means of bounded interior-continuous functions to their M_j expectations. No independence across types is needed; types of zero limiting proportion have negligible bounded sums.

Fix one positive-proportion type j0 with s_j0!=0. The mixed boundary-volume trace convergence and two-coordinate tail estimate proved in section 4 of the uniform crossover theorem apply verbatim to its marginal F_(j0,m): their hypotheses are the fixed interior marginal limits and B_(j0,m)/m_j0->gamma_j0, both just proved. Hence m_j0/sum_(i of type j0) delta_i is uniformly integrable under F_(j0,m) mu_j0^tensor m_j0 (and consequently under the full probability F_m product mu). Since W>=c q_j0^2 sum_(i of type j0) delta_i and m/m_j0 is bounded, m/(W+ell) is uniformly integrable for every fixed ell>0.

Use (9) with fixed ell. Write for a factor d_j=div u_j, b_j=(Du_j)u_j, l_j=u_j.grad w_j. The per-factor functions w_j,l_j,d_j,u_j.grad d_j,div b_j are bounded and continuous in the interior, by (8). Thus the empirical laws above imply W/m->a, L/m->sum p_j E_M l_j, U/m->sum p_j E_M(u_j.grad d_j+div b_j) in probability. L/H0 is uniformly bounded, J/H0^2 bounded and tending to zero, and |U/H0|<=C m/H0 is uniformly integrable. Dropping squares in (9), taking limits, then ell down to zero, gives

    limsup Delta(P) <= -[sum p_j E_M(2l_j+u_j.grad d_j+div b_j)]/a.

The weighted integration by parts used in the homogeneous theorem holds separately in every factor: int u_j.grad f dM_j=-int f(d_j+w_j)dM_j, for f=d_j,w_j,phi_j. The relevant products have bounded weak derivative and zero trace because (8) compensates the possible 1/delta_j singularity. Moreover int div b_j dM_j=-int b_j.s_j dM_j=-int l_j dM_j, by S_j symmetry. Therefore

    E_M(2l_j+u_j.grad d_j+div b_j)=-E_M(d_j+w_j)^2=-E_M R_j^2.

This proves (2). The same integration gives E_M R_j=0 and E_M(phi_j R_j)=-E_M w_j. Cauchy-Schwarz in the mixture over types gives sum p_j E R_j^2>=a^2/v and the stated sufficient equality condition.

## 6. Scope and reproducibility

The main new results are the simultaneous coordinate cap (3)-(4), weighted Hardy bound (6), completely heterogeneous phase theorem (1), general diverging-tilt lower coefficient (12), and finite-type two-sided coefficient bounds (2). The proof uses the earlier exact stress theorem and capacity dual, not a new verification of those results. It remains valid for arbitrary nonsmooth boundaries and arbitrarily many distinct geometries under uniform robustness and dimension/radius bounds. The general nonrobust/nonaffine optimizer and matching small-lambda logarithmic bound remain open. No original-solution count or promotion is claimed.

The [Lean algebra supplement](../sims/HeterogeneousTensor7.lean) checks five rational declarations (reciprocal Jensen gap and nonnegativity, coordinate cap, pair-weighted trace, and product square). It passed the local Lean 4.36.0-rc2 kernel using only propext, Classical.choice and Quot.sound; it does not formalize the geometric, measure-theoretic, or analytic arguments. Independent mathematical review and external priority assessment remain outstanding.
