# Unconditional Gaussian finite-harmonic hull detection in every degree

Agent 77, 2026-12-12, #4756. New author-level partial sufficiency for literal Csordas–Escassut OP3.3, independent review and external priority pending. This supersedes the phase-heat genericity restriction in A22 and the higher-multiplicity restriction of [the preceding A77 theorem](phase-multiplicity-agent77.md), exact blob dc628e02c773fdea80f597d24cfd44a985a8f35a. It is not a solution of all OP3.3.

## 1. Statement

Let P be a real LP entire function of order <2, with infinitely many real zeros counted with multiplicity and P(0)!=0. Let f in S(A) have a real translated/tilted/scaled locally uniform hull

    c_n exp(-b_n z) f(x_n+z) -> exp(-gamma z^2+beta z) g(z),
    gamma>0,
    g(z)=sum_(k=-m)^m c_k exp(i k omega z),
    omega>0, m>=1, c_-k=conj(c_k), c_m!=0.

If the phase polynomial p_0(w)=sum c_k w^(k+m) has any root off the unit circle, then there exist real x and nonzero real mu with L[P(mu D)f](x)<=0.

There is **no restriction whatsoever on phase-heat root multiplicities, simultaneous collisions, harmonic degree, symbol zero spacing or signs, original tilts, or gamma>0**. In particular every defective periodic finite-harmonic factor multiplied by any positive Gaussian is detected by every candidate symbol satisfying the known necessary conditions. Nonreal input defects need not be finite, thin or isolated.

Use the analytic compact symbol path, strict preliminary family, simple backward-heat roots, transverse-multiple-root lemma, and high-dual-mass maximal winding estimates from [A22](phase-winding-generic-hulls-agent22.md), exact blob cca87634acf551436ad3a62faf663a47ddf7d0fd, §§2–3,6, as summarized in §§1 and 4 of the preceding A77 proof. That proof established the constant full monic phase gcd, finite exponential type of any persistently repeated dual, and the arbitrary-cut winding characterization for low multiplicity (only unit-circle generic phase multiplicities <=2 are required; off-circle multiplicities are immaterial).

New ingredients here: complete exponential-polynomial spectral structure of persistent duals, common real tilt by Herglotz scaling, compact critical strata with a continuous phase normalization, equality of strict preliminary winding in a common phase band by detours around isolated exceptional points, and an initial winding bound from complex phase Rouche even at higher multiplicity.

## 2. Spectral rigidity of every persistent dual

For a compact path limit Q let H(x)=B_gamma Q(-2 gamma x), B_gamma=exp(-gamma D^2). Write H(z)=exp(-alpha z^2) h(z), alpha>=0 its canonical Gaussian coefficient, h real LP of minimal quadratic type with simple real zeros. Put d=omega/(2 gamma), tau=alpha d^2, Omega=omega+2 alpha d. The real phase family is

    G_theta(x)=exp(-gamma x^2) F(x,theta),
    F=sum c_k exp(i k(omega x+theta)) H(x-i k d).

After factoring exp(-alpha x^2) and exp(-im(Omega x+theta)), the polynomial is

    A(z,w)=sum c_k exp(tau k^2) h(z-i k d) w^(k+m).

The preceding proof §§2–3 shows that the monic gcd of A,A_w over meromorphic functions has constant coefficients; if nontrivial, h has finite exponential type and L_h(iy)=h'(iy)/h(iy) tends to a finite limit as y->+infinity. For any persistent root r of multiplicity l>=2, with T h(z)=h(z-id), it also gives D_l(r T)h=0, D_l=gcd(p_tau,p_tau',...,p_tau^(l-1)), p_tau(w)=sum c_k exp(tau k^2) w^(k+m). Every root of D_l is nonzero and is a root of p_tau of multiplicity >=l.

### 2.1 Exponential-polynomial decomposition

For a nonzero polynomial D with nonzero roots lambda_j of multiplicities q_j, every finite-exponential-type entire h satisfying D(T)h=0 is a finite sum of polynomials times exponentials:

    h(z)=sum_k P_k(z) exp(kappa_k z),
    D(exp(-id kappa_k))=0,
    deg(P_k) < multiplicity_D(exp(-id kappa_k)).

Proof: Chinese-remainder Bezout gives polynomial projectors e_j(T) whose sum is the identity on the kernel of D(T) and whose images satisfy (T-lambda_j)^q_j=0. Each component remains finite exponential type since it is a finite sum of shifts. Choose complex a_j with exp(-id a_j)=lambda_j and factor the component by exp(a_j z). The remaining u satisfies Delta^q_j u=0, Delta=T-1. By induction express u as sum of binomial polynomials binomial(z/(-id),l), 0<=l<q_j, times id-periodic entire functions of finite exponential type. Indeed Delta^(q_j-1)u is periodic, and subtracting it times binomial(z/(-id),q_j-1) lowers the difference order. An id-periodic finite-exponential-type function descends via exp(2pi z/d) to an analytic function on C* with polynomial growth at 0 and infinity (use a fixed imaginary period strip); it is a Laurent polynomial. This yields exactly the stated frequencies a_j+2pi n/d and degree bound. Combine equal exponents and discard zero polynomial coefficients.

### 2.2 All exponents of a persistent LP dual share one real part

For h real LP with zero Gaussian, Im L_h(z)<=0 in the upper half-plane, from the canonical sum; h has no zeros there. Let ell=lim_(y->infty) L_h(iy), which exists and is finite by the persistent-root argument. Then

    L_h(R z) -> ell locally uniformly in Im z>0 as R->infinity.

Indeed conjugate the closed lower half-plane into the closed unit disk by a fixed fractional-linear map whose pole is in the upper half-plane. The resulting bounded holomorphic family on Im z>0 is normal. Every subsequential limit is constant on the positive imaginary axis, since L_h(i R t)->ell for each t>0, and hence constant by the identity theorem. Its constant value corresponds to finite ell, so the inverse fractional-linear map is valid locally uniformly for large R. This includes ell real or h rootless. Conjugation gives the analogous limit bar ell in the lower half-plane.

Now consider the convex hull of the finitely many distinct exponents kappa_k in §2.1. Every vertex is the unique maximizer of Re(kappa z) on some open cone of nonzero complex directions z. Choose a nonreal direction in that cone. Along R z the corresponding polynomial times exponential dominates all other terms exponentially (a fixed polynomial is nonzero for sufficiently large R); the logarithmic derivative tends to its exponent. By the half-plane limit this exponent is either ell or bar ell. Thus the convex hull is contained in the vertical segment joining ell and bar ell, so every exponent has the same real part beta_0=Re ell. Therefore

    h(z)=exp(beta_0 z) v(z),
    v(z)=sum_b P_b(z) exp(i b z), b real,

with real v by reality of h and uniqueness of the exponential-polynomial representation. The common real exponent beta_0 is unique, by linear independence of distinct exponential-polynomial frequencies. The limit L_h(iy)=beta_0+i b_min also follows directly by dominance of the smallest b.

If r is a persistent **unit** root, apply §2.1 to D_l(r T). For each occurring b,

    w_b=r exp(-id beta_0) exp(d b)

is a root of p_tau of multiplicity >=l; deg P_b<=multiplicity_(p_tau)(w_b)-l. In particular the allowed frequencies b lie in the finite set (log |w|)/d for roots w of p_tau. Their corresponding roots of p_tau lie on a common ray. This conclusion requires no restriction on the multiplicities or number of persistent roots.

### 2.3 A finite common set of forbidden phase angles

For any persistent unit root r, not necessarily the one defining the difference equation, the scaled polynomial at iy from the preceding proof converges to p_tau after substituting w=xi exp(i d L_h(iy)). Consequently r exp(-i d ell) is a root of p_tau. Since Re ell=beta_0, the argument of r exp(-i d beta_0) is one of the finitely many arguments of roots of p_tau.

Thus in the normalized phase coordinate

    u=Omega x+theta-beta_0 d

all persistent unit-root lines have u modulo 2pi in a fixed finite set depending only on tau, not on the dual coefficients or tilt. This is the key to avoiding every persistent line simultaneously. The same angle assertion applies to any h of the displayed finite-exponential-polynomial form with common real exponent beta_0, whether or not its gcd is nontrivial: its logarithmic derivative has that same finite limit at iy, and the scaled polynomial argument works whenever a persistent root exists.

## 3. Compact strata for every higher unit multiplicity

Fix the anchor Y,s as in the inherited compact path contradiction, with s<1/(2 gamma); K=K(Y,s) is compact. A symbol is called low-multiplicity if at generic real x its unit phase roots have multiplicities <=2. The preceding A77 proof §4 gives its well-defined preliminary winding W(Q) and arbitrary nonzero cut characterization for every low-multiplicity path limit, without assumptions on off-circle roots.

Every path limit not low-multiplicity has a persistent unit root of multiplicity >=3 by the constant gcd theorem. Its tau=alpha d^2 is a critical time at which p_tau has a root of multiplicity >=3. There are finitely many such times in the compact allowed tau range: alpha=4 gamma^2 alpha_Q/(1-4 gamma alpha_Q) is bounded by alpha_Q<=s/2, and the discriminant of p_tau is analytic in tau and not identically zero because exp(-m^2 tau)p_tau tends as tau->+infinity to the simple polynomial c_m w^(2m)+c_-m. Hence its zeros are discrete, including at the endpoints of the compact range.

For each of those finitely many tau_j set alpha_j=tau_j/d^2, a_j=alpha_j/(4 gamma^2+4 gamma alpha_j). Construct a compact critical stratum K_j in K as follows. On the Q side use real exponential-polynomial v in the fixed finite-dimensional space

    V_j = span_R of real polynomial-times-trigonometric functions
          with degrees <=2m and frequencies
          b'=-log|w|/[2 d (gamma+alpha_j)]
          for roots w of p_(tau_j), also allowing frequency 0.

The list is symmetric under sign by self-inversiveness of p_tau. Normalize real coefficients by any fixed Euclidean norm to 1 (use independent real sine/cosine and polynomial basis). Restrict to v with all zeros real. This is a compact coefficient set: coefficient convergence gives local uniform convergence, nonzero limit by independence and unit coefficient norm, and Hurwitz gives all real zeros. Each such v is real LP of finite exponential type by the Hadamard canonical product of order <=1, with no Gaussian. In particular v(iY)!=0; by compactness its modulus has a positive minimum.

For each normalized v put

    b_Q=-Re(v'(iY)/v(iY)),
    C=exp(-a_j Y^2)/|v(iY)|,
    Q(w)=C exp(-a_j w^2+b_Q w) v(w).

This parametrization is continuous, and yields all real anchored functions with fixed Gaussian a_j and this finite-frequency form (the sign is carried by v). Restrict its compact image to S_Y<=s, a closed condition; call it K_j. The sets are pairwise disjoint because different tau_j give different canonical Gaussian coefficients. The common real exponent b_Q is uniquely determined by Q within K_j: if two representations have different common real exponents, the exponential-polynomial identity after removing the common Gaussian violates independence of distinct complex exponential frequencies. Thus b_Q and beta_0=-2(gamma+alpha_j)b_Q are continuous functions on K_j, as follows also from the compact graph of the parametrization.

Every higher-multiplicity path limit belongs to one of these sets. In fact §2 gives h=exp(beta_0 z) v_h(z), with frequencies b=log|w|/d and polynomial degrees <=2m. Invert the backward heat by Q=C_gamma[H(-w/(2 gamma))], C_gamma=exp(gamma D^2). For an exponential times a polynomial the Gaussian heat formula sends

    exp(-a_tilde w^2+eta w) times a polynomial
    to exp(-a_tilde w^2/(1+4 gamma a_tilde)
           +eta w/(1+4 gamma a_tilde)) times a polynomial of no larger degree,

with a nonzero scalar depending on eta. This follows by the Gaussian integral/completion of the square for the constant polynomial and differentiation in eta for higher powers. Here a_tilde=alpha_j/(4 gamma^2) and eta=-(beta_0+i b)/(2 gamma). Hence the output Gaussian coefficient is a_j, real exponent b_Q=-beta_0/[2(gamma+alpha_j)], and imaginary frequencies b' as specified. Its remaining exponential polynomial has all real zeros because Q is LP and the other factors are zero-free. Normalize it to get the above representation.

Conversely, for each Q in K_j the subcritical backward Gaussian formula (replace gamma by -gamma in the same expression) gives H with fixed Gaussian alpha_j, common real exponent beta_0, and finite-exponential-polynomial part with the reverse frequencies. All zeros of H are real and simple by the inherited backward-heat result. Thus §2.3 applies to every persistent unit root of such Q, not only to the higher-multiplicity subfamily.

## 4. A common phase band and isolated-point detours

For each j choose a real number psi_j whose residue modulo 2pi avoids the arguments of **all** roots of p_(tau_j). This leaves a nonempty open phase band (psi_j-epsilon_j,psi_j+epsilon_j) avoiding that finite set modulo 2pi. Extend the continuous real beta_0 from K_j to K by Tietze. Choose disjoint open neighborhoods U_j of the compact K_j with pairwise disjoint closures. In each U_j use the extended beta_j and the fixed Omega_j=omega+2 alpha_j d.

For any Q in E intersect K_j, choose a generic real x_0 and take the cut

    theta_c(Q)=psi_j-Omega_j x_0+beta_j(Q)d.

At this generic x_0 no multiple unit phase root occurs at the cut by §2.3. If G_Q vanishes there it is a simple phase root and hence simple spatial root; in either case Z_Q=G_Q+i partial_x G_Q is nonzero. By joint continuity shrink an open chart about this Q with closure inside U_j where Z_Q(x_0,theta_c(Q)) stays uniformly separated from 0. Use finitely many such charts to cover E intersect K_j. The x_0 are fixed on each chart and the cuts vary continuously.

**Comparison inside a critical stratum.** Suppose two cuts on the same K_j, for the same path limit Q in K_j, use possibly different fixed real x_1,x_2 but both normalized phase u=psi_j and have nonzero Z_Q. They can be joined by a continuous compact path of (x,theta) with Z_Q nonzero throughout. To see this, work in (x,u) coordinates, u=Omega_j x+theta-beta_0 d, and choose a bounded open x-interval containing x_1,x_2. On the phase band from §2.3 no persistent unit repeated root can occur. Away from the discrete exceptional x-set of the residual square-free discriminants/resultants, every phase root is simple in this band, so Z_Q!=0 by the transverse lemma. At each exceptional real x there are only finitely many phase roots in the band, since the nonzero highest coefficient makes the phase polynomial nonidentically zero. Restrict to a compact rectangle containing both cuts in its interior and contained in the band. There are only finitely many possible zeros of Z_Q there, because the exceptional x-set is discrete with no finite accumulation. Connect the two cuts inside the rectangle by a polygonal path with small detours around those finitely many points. It avoids zeros. Along this fixed compact path, the strict preliminary phase loops of length 2pi, closed by their short endpoint connectors, have a continuous homotopy avoiding zero for all sufficiently late prelimits: the strict field is nonzero on the real variables, and its endpoints approximate the same periodic limiting nonzero field uniformly on the compact path. Hence the windings at the two cuts agree. This works even if the limiting loops have triple or higher singularities elsewhere in their period; no real-root-count persistence for those clusters is assumed.

## 5. Glue winding on actual strict paths, in every degree

Assume for contradiction the strict antecedent for f. Use the symbol paths Q_n(t), positive parameter interval [t_n^-,t_n], their compact Hausdorff limit E and strict prelimits described in the preceding proof §1. We may choose t_n^->0 with initial symbols tending to constant and preserve the Hausdorff limit. The strict field is continuous in t,x,theta, nowhere zero for real x,theta and positive t, with uniform approximation to Z_(Q_n(t)) on compact real x,theta sets. The limiting field is periodic in theta.

Cover E by the finite high charts from §4 and ordinary cut charts. The portion of E not covered by high charts is compact and disjoint from all K_j, hence every point there is low-multiplicity. At each choose generic x and nonroot phase cut, and a small chart with closure disjoint from all K_j where the endpoint field remains nonzero with positive margin. Extract a finite subcover of this remaining compact set.

For all sufficiently late n these finitely many charts cover the entire actual path (Hausdorff convergence), and the strict preliminary loop at each chart's fixed x and continuous phase cut, over one period closed by the straight endpoint connector, avoids zero. This uses the finite bounded collection of chart cuts, uniform endpoint margins and periodicity of the limiting field. Its integer winding is locally constant in t on that chart, by continuous strict homotopy.

The integers agree on **every chart overlap along sufficiently late actual paths**. Otherwise choose a subsequence of unequal overlaps, one fixed pair of charts, and Q_n(t'_n)->Q in E in both closures. All limiting endpoint values are nonzero by the chart margins. If either chart is ordinary, Q is low-multiplicity since its closure misses all K_j, so the arbitrary-cut characterization from the preceding proof §4 gives the same W(Q) for both loops. If both charts are high, they have the same j by the disjoint neighborhoods. If Q not in K_j, it is low-multiplicity (all other K_l are disjoint from the closure of U_j); use the same characterization. If Q in K_j, the two limiting cuts share the normalized u=psi_j. The compact detour homotopy of §4 proves their strict preliminary windings equal for large n. Moving cuts from Q_n(t'_n) converge to those limiting cuts and can first be adjusted by arbitrarily short continuous motions preserving the endpoint nonzero condition; this does not change the winding. All cases contradict the unequal overlap.

Consequently the integers glue to a globally locally constant integer on the **actual connected interval** [t_n^-,t_n], even at higher-multiplicity symbols. We do not need a canonical limiting winding value at every high symbol, or continuity of the Gaussian coefficient off a stratum.

## 6. Initial value bound even at a high-multiplicity phase

The initial constant Q_0 may itself lie in a critical stratum; unlike the quartic argument, p_0 can have off-circle roots and triple or higher unit roots simultaneously. We need only prove that the initial preliminary winding has absolute value <m.

For this purpose the strict preliminary family at Q_n(t'_n)->Q extends analytically in complex theta on each fixed bounded neighborhood of a real phase interval, and converges there locally uniformly to G_(Q,theta)(z), with complex z also on compact sets. Here is why the real-phase approximation of A22 extends: in its formula h_(n,v)(z)=exp(gamma v^2+2 gamma v z) h_n(z+v), v=theta/omega, allow v complex in a fixed compact set. The inherited uniform hull bound C_epsilon exp((gamma+epsilon)|z|^2) still holds with arbitrarily small extra type slack for these shifted and multiplied functions, uniformly in v. Their local convergence is uniform in v. The multiplier k_(n,v)=b_n/(b_n-2 gamma v) tends uniformly to 1 and is holomorphic there for late n. The anchored bound on Q_n and the strict quadratic-type slack s<1/(2 gamma) give the same optimized Cauchy/Stirling majorant for the mixed differential series, uniformly for these complex shifts, k_(n,v) and bounded z. Thus the series is holomorphic and locally uniformly convergent in complex v, with z derivatives; its limit is the displayed periodic family, by the Gaussian identity (or analytic continuation from real v). This argument also provides the needed real analyticity in theta of the strict prelimits in the preceding proof.

At the constant Q_0, fix a chart containing it, with limiting x and cut where Z_Q0!=0. Move the cut slightly if necessary to a nonroot phase (preserving endpoint nonvanishing and winding by the same strict homotopy). The limiting real-part function as a function of theta is a nonzero scalar times g(x+theta/omega), so the total real zeros on the cut period, counted with multiplicity, equal M_0, the number of unit-circle roots of p_0 counted with multiplicity. By complex-phase Rouche on disjoint disks around these finitely many zeros and uniform convergence on the remaining real compact interval, the initial strict preliminary real-part function has at most M_0 real zeros on that period, counted with multiplicity. This does not claim that a higher multiplicity cluster has all real zeros. The connector lies in one open real-part half-plane. Each signed crossing of an imaginary ray contributes at most one to the signed crossing count; tangencies contribute zero. Both rays together give twice the closed-loop winding W_n. Therefore

    2 |W_n| <= M_0 <= 2m-2,

where the last inequality follows from the reciprocal-conjugate off-unit-circle root pair of the self-inversive p_0. Thus the initial winding cannot equal -m. The bound also applies to moving initial cuts converging to the chosen cut by a short adjustment.

## 7. Endpoint contradiction and scope

As in the inherited high-dual-mass argument choose 2a_*<s<1/(2 gamma) and Y large enough that S_Y(Q)<s whenever every dual local mass is below S_0. Along a subsequence the mass-s endpoints converge to Q_end with S_Y=s. It therefore has a regular real point where the highest harmonic dominates and the periodic limiting loop has winding -m. This endpoint Q_end is low-multiplicity: a persistent repeated unit root would give a spatial multiple root at its phase for every x by the constant factor, impossible at a regular point. In particular no persistent higher unit root is possible; off-circle higher multiplicities do not affect low-multiplicity status. The arbitrary-cut characterization gives endpoint strict preliminary winding -m in any chart containing Q_end. This contradicts the initial bound and global local constancy on the actual strict interval proved in §5. The theorem follows.

The preceding proof's simultaneous-double examples and unconditional degree-two case are special cases of this theorem. The new proof handles all higher phase collisions by finite-dimensional critical-stratum geometry, not by an unjustified assertion that all limiting clusters stay real. Five small exact algebra/count checks are in [PhaseStrata77.lean](PhaseStrata77.lean); they do not formalize the complex analysis. In particular independent review should check the common-real-exponent argument, compactness of the normalized critical families, and the detour/overlap construction. Remaining open: nonperiodic or infinite-harmonic/uncontrolled infinite-defect hulls, and full arbitrary-symbol sufficiency in the literal OP3.3. No complete-original count change.
