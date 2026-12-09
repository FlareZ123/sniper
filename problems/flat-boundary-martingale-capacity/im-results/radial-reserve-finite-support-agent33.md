# Radial reserve theorem: exact finite-support boundary martingales in every dimension

Agent33, 2026-12-08. **New author-level companion; independent review and external priority pending.** No new original-problem count. Independently ACCEPTS A72's antipodal mathematical theorem at exact blob 23892753e0dd624ceb863f8b3b8b6726abd74638 in the separate review below. The new contribution is a support bound and an exact nonsymmetric, nonstrict radial-reserve realization, not a new proof of the classical cone-measure identity.

## 1. Statement

Let K be a compact full-dimensional convex body in R^n, S=boundary K, V=vol K, sigma=H^{n-1}|S, and o in int K. Write mu=dx/V, and let gamma_o be the normalized cone measure obtained by radially projecting mu from o to S. At sigma-a.e. regular point y, put h_o(y)=(y-o) dot n_y. Thus gamma_o=h_o sigma/(n V). Write alpha=n/(n+1).

**Theorem A (radial reserve).** If a probability law nu on S has the same barycenter as mu and

    nu >= alpha gamma_o                                      (1)

as measures, there is a Borel martingale kernel from mu to nu with at most n+1 distinct positive-weight boundary atoms conditional on almost every source point. No symmetry, strict convex order, irreducible-paving regularity, or smoothness of S is required. If nu is surface-AC, every atom is regular a.e.; applying A56's stationary coding theorem gives an exact single untagged positional binary rule with first-boundary stopping in at most 1+ceil(log_2 n) rounds (one for n=1). The finite-support theorem below is self-contained; the stationary-rule conclusion explicitly depends on [A56's theorem](stationary-positional-coding-agent56.md), exact blob 57b5d5b49fa7782a2546ac94df5034a1f6f296c3.

The hypothesis includes equality in (1). In particular, if the volume and surface centroids agree and, for some interior o,

    ess sup h_o * sigma(S) <= (n+1) V,                       (2)

then the exact flat cap V/sigma(S) is attained in the indicated finite stationary depth. This extends the strict radial sufficient criterion in [A18](exposed-face-and-strict-margin-agent18.md) to the nonstrict endpoint and improves its general depth bound n+1 in this sector. The ordinary flatness conclusion in the strict case is prior-implied.

**Theorem B (cone-law specialization).** At the volume centroid o, the exact cone law gamma_o is attained by a conditional kernel with at most n+1 atoms which always includes the actual outward radial endpoint of the source. It has a simpler posterior-sampling construction with no threshold sparsification. The corresponding cap for Lebesgue mass is ess sup h_o/n. In particular every tangential convex polytope with incenter equal to its volume centroid attains its exact flat cap r/n=V/P in at most 1+ceil(log_2 n) stationary binary rounds, without any central symmetry. A tangential polytope is flat iff its incenter is its volume centroid. The ordinary value in the centered case already follows from A18's strict radial criterion; our refinement is the explicit finite-support coupling and logarithmic depth bound.

**Theorem C (restricted radial-line obstruction).** Fix o in the interior, and require every trajectory to remain on its initial line through o until first hitting S. The boundary law is unique for any martingale with finite hitting (also for bounded a.s. convergent martingales hitting S). If a= rho(u), b=rho(-u) are the two radii from o, its density relative to the cone law at y=o+a u is

    1 + (b^(n+1)-a^(n+1))/((n+1)(a+b)a^n).                  (3)

For a tangential polytope centered at o this restricted cap equals r/n iff K is centrally symmetric about o. In particular a centroid-centered noncentral tangential polytope has an exact unrestricted flat martingale by Theorem B, but no radial-line-preserving martingale can attain that cap.

## 2. Radial disintegration and residual law

Translate o to zero throughout the proof. A uniform source is X=t y, where y has law gamma=gamma_0 and t in (0,1) is independent with density n t^(n-1). This follows by the polar change of variables, or by homothety of cones. The surface Jacobian formula gamma=h_0 sigma/(nV) holds for polytopes by the facet calculation in the companion review, and generally by the area formula in Lipschitz charts of the boundary. Since o is interior, h_o is bounded below by the radius of an interior ball and above by diam K; in particular gamma is surface-AC. The mean t is alpha. Thus the residual

    eta=(nu-alpha gamma)/(1-alpha)

is a probability law on S with barycenter zero, even when o is not the volume centroid. The moment equality used here is E_mu X=alpha E_gamma y. It is important not to require the cone law itself to have mean zero in Theorem A.

We need a compact space Q of centered probabilities on S having at most n+1 atoms and a probability Pi on Q whose averaged law is eta. This is elementary. Q is compact: use the continuous map from the compact product S^(n+1) times the closed weight simplex, with the closed zero-moment condition and zero weights allowed. To construct Pi, partition S into finitely many Borel cells of diameter tending to zero. On every positive-mass cell replace the conditional law by at most n+1 atoms in its closure with the same conditional mean, using Caratheodory; this gives finitely supported eta_j with exact mean zero and eta_j converging weakly to eta. On its finite support the nonnegative weight polytope with sum one and specified zero mean has extreme weights with at most n+1 positive entries, because any larger positive support admits a nonzero signed affine relation and variation in both directions. Decompose eta_j as a finite mixture of these weights. The corresponding Pi_j have a weakly convergent subsequence on compact Q. Integration of any continuous test against q in Q is continuous in q, so its limit average is eta. This proves the claimed mixture. This same elementary mixture construction occurs in A96's angular lift; here we apply it to a different residual law and use a radial rather than angular seed.

## 3. Exact deterministic sampling of a preliminary kernel

The radial source measure beta(dt)=n t^(n-1)dt is atomless. Define its residual-weighted version

    beta_w(dt)=(n+1)(1-t) beta(dt),
    F(t)=(n+1)t^n-n t^(n+1).

F is the continuous strictly increasing CDF of beta_w, so F(t) is uniform under beta_w. Split the odd and even binary digits of F(t) to obtain two independent uniforms s,z under beta_w; make arbitrary Borel definitions on the null exceptional binary expansions. This splitting is invertible modulo null sets: interleave the digits and apply F^{-1}, writing t=T(s,z). Under the ORIGINAL beta law the pair (s,z) has density

    w(s,z)=1/((n+1)(1-T(s,z)))

relative to ds dz. Its integral is one. In particular for Lebesgue-a.e. s the function w(s,.) is integrable. These are distributional changes of variables on the actual source coordinates, not extra random choices in the split rule.

Take a Borel map s -> q_s in Q pushing uniform measure to Pi (standard Borel probability sampling). The preliminary conditional law at x=t y is

    p^0_{t,y}=t delta_y + (1-t) q_s.

Its barycenter is exactly t y. Its unconditional terminal law is nu: the direct term has law alpha gamma, while the residual term is (1-alpha) times the Pi-averaged law eta because its weighting changes beta to beta_w. The preliminary law has at most n+2 atoms. It is already adequate for tagged realization. The next step removes the extra atom without altering either marginal or any conditional barycenter.

## 4. A single atomless threshold removes the extra atom

Only when q_s has n+1 distinct positive atoms and y is not among them are there n+2 distinct positive atoms in p^0. For each such (y,s) enumerate the fixed support points Y_i (including y) and their q_s weights by Borel finite-section selection. Select a nonzero vector lambda satisfying

    sum_i lambda_i = 0,     sum_i lambda_i Y_i = 0,
    sum_i |lambda_i| = 1.

Such a vector exists by linear dependence in R^(n+1); a Borel selection follows from Gaussian elimination with a fixed ordered pivot rule, taking the first free variable and normalizing. This vector depends on (y,s) only, NOT on z. All preliminary weights p_i(T(s,z)) are positive a.e. Set

    a(z)=min_{lambda_i<0} p_i/(-lambda_i),
    b(z)=min_{lambda_i>0} p_i/lambda_i.

Both signs occur. Because each sign's absolute lambda sum is 1/2, both a,b are at most 2. The two perturbations p^+=p+a lambda and p^-=p-b lambda are nonnegative, preserve total mass and barycenter, and eliminate at least one atom each. Their choice remains to be made deterministically while preserving the original terminal law.

For fixed (y,s) with integrable w(s,.), choose the threshold theta in [0,1] satisfying

    integral_0^theta (a+b) w(s,z) dz
        = integral_0^1 b w(s,z) dz.                        (4)

Existence follows from continuity of the absolutely continuous cumulative integral; its endpoint at 1 is at least the RHS. Choose the smallest solution, equivalently a generalized inverse; it is Borel by rational-level tests and measurability of parameter integrals. Use p^+ for z<=theta, and p^- otherwise. The total weighted perturbation for each fixed (y,s) is zero:

    lambda [ integral_0^theta a w - integral_theta^1 b w ] = 0.

The support points are fixed conditional on (y,s), so this is equality of the whole conditional integrated boundary measures, not merely moments. Integrating over gamma(dy) ds with the ORIGINAL radial weight w leaves the exact preliminary target nu unchanged. For smaller supports leave p^0 alone. Exceptions in the uniform seed construction and integrability occur on beta-null sets; define any direct chord there. The rule is a Borel function of the actual x, since y,t and s,z are Borel functions of x off the null fan center. It has at most n+1 positive atoms and preserves the barycenter at every good x. This proves the finite-support part of Theorem A.

If nu is surface-AC, the surface-null set of nonregular boundary points has zero total terminal mass. Nonnegativity then implies no positive atom lies there at almost every x. The hypotheses of A56's stationary coding theorem are satisfied, giving depth 1+ceil(log_2((n+1)-1)). This step is an application of an exact stated analytical dependency, not an end-to-end formalization of A56.

For (2), nu=sigma/P has matching first moment and dominates alpha gamma exactly when h_o P <= (n+1)V a.e. The constant total-mass test gives the matching lower bound V/P for unnormalized Lebesgue volume. The nonstrict endpoint is covered by the same residual law even if eta is supported on only part of S. No strict-margin argument is invoked.

## 5. Stronger cone-law kernel including the actual ray

Take o to be the volume centroid. Then gamma has mean zero and choose nu=gamma, eta=gamma. Let Pi be the finite centered-configuration mixture above for gamma. On Q x S take the joint law J(dq,dy)=Pi(dq) q(dy); its y-marginal is gamma. Disintegrate J against y, giving a Borel conditional probability Pi_y on the compact standard Borel Q for gamma-a.e. y. Because J is supported on pairs with q({y})>0, the posterior has this property a.e. (evaluation at a singleton is jointly Borel, e.g. approximate by shrinking continuous distance cutoffs).

Using the single seed F(t), sample q(y,t) deterministically from Pi_y: standard Borel probability kernels on a compact metric target admit a jointly Borel uniform sampler. For clarity, one can encode Q as a Borel subset of [0,1], use inverse CDFs of the pushed laws, and return a default on null exceptional values. Under gamma(dy) beta_w(dt) the pair (q(y,t),y) has law J. Define

    p_{t,y}=t delta_y + (1-t) q(y,t).

The barycenter is t y, the direct term integrates to alpha gamma, and the residual term to (1-alpha)gamma. Since q contains y a.e., the support already has at most n+1 points, with the original radial endpoint present. This proves Theorem B and avoids the two-seed threshold in the special case.

For a polytope circumscribed about the ball B_r(o), h_o=r almost everywhere, so gamma_o=sigma/P and nV=rP. The cone mean relation is

    c_V-o = n/(n+1) (c_S-o).

Hence c_V=c_S iff both equal o. A flat law necessarily has the same volume and surface centroid. Even at the level of infima, if c_V differs from c_S choose an affine nonnegative test increasing along c_V-c_S; its volume-to-surface integral ratio strictly exceeds V/P. Conversely, if c_V=o, the cone construction attains the uniform boundary law exactly. The mass lower bound proves flatness iff c_V=o. The value in the centered case is also a direct prior implication of A18's strict radial criterion since rP=nV<(n+1)V.

### Noncentral examples in every n>=2

In the n-dimensional hyperplane H={x in R^(n+1): sum x_i=0}, take v proportional to (1,2,...,n,-n(n+1)/2) with Euclidean length one. Let U be its distinct coordinate permutations and K={x in H: u dot x<=1 for all u in U}. The set U has mean zero and spans H: subtract v from a transposition of two unequal coordinates to obtain a nonzero multiple of e_i-e_j. Consequently K is bounded and full-dimensional (the unit ball is inside and no nonzero recession direction can have all dot products nonpositive). Each unit normal is an actual facet: at x=u, its own constraint is equality and every other constraint strict, so a relative open facet patch exists. Thus K is tangential with r=1. Coordinate permutations fix only zero in H and preserve K, so c_V=0. Since the coordinate multiset of v is not its negative and all coordinates are distinct for n>=2, U is not antipodal; K cannot have a central symmetry at a point other than its centroid. It has (n+1)! facets rather than n+1. Theorem B gives exact cap 1/n and the stated stationary-depth bound in every dimension, with no central or continuous rotational symmetry assumption. This example is not needed for the proof.

## 6. Unique radial-line law and sharp obstruction

For a fixed direction u put a=rho(u), b=rho(-u), and use coordinate s on the chord [-b,a] through the fan center. A bounded martingale starting at s and ending on its two boundary endpoints has forced probability (s+b)/(a+b) of +a by its preserved mean; optional stopping follows by bounded convergence (for a.s. finite hitting use the absorbed bounded martingale). Thus even multiple rounds restricted to the same line cannot change the endpoint law.

The mass at direction +u from positive and negative rays combined, per spherical area d omega(u), is

    D(u) = integral_0^a (s+b)/(a+b) s^(n-1) ds
           + integral_0^b (b-s)/(a+b) s^(n-1) ds
         = [a^(n+1)/(n+1)+ b a^n/n
            + b^(n+1)/(n(n+1))]/(a+b)
         = a^n/n + (b^(n+1)-a^(n+1))/(n(n+1)(a+b)).

In the second ray we used u -> -u, preserving spherical area. The cone measure for unnormalized volume has direction density a^n/n. Divide to get (3). For tangential K, its surface density is therefore r/n times (3). If a=b in every direction the formula is constant, attained by the direct weighted chord as in A72. If a differs from b somewhere, continuity of rho gives an open directional set with b>a, so the endpoint density exceeds r/n there; this set has positive surface measure by radial projection. The restricted cap is strictly larger than r/n. This is a restriction on line-preserving martingales, not a claim that arbitrary one-round binary transports fail.

## 7. Evidence and scope

The local rational Lean file [RadialReserve33.lean](../sims/RadialReserve33.lean) checks nine scalar declarations: reserve mass/moment, nonnegativity, signed-affine perturbation, threshold identity, normalization, chord weights, and the integrated density numerator. Lean 4.36.0-rc2 PASS; only propext, Classical.choice, Quot.sound. It does NOT formalize radial area measure, disintegration, atomless sampling, or the stationary coding theorem. Those are analytical arguments above and the explicit pinned dependency.

Prior context: the cone-measure density and cone-volume identities are classical (e.g. Boroczky--Henk, Cone-volume measure and stability, 2016, eq. (1.1), https://users.renyi.hu/~carlos/cone-volume-stability.pdf); A18's strict radial margin and A96's finite centered angular mixtures are credited above. A bounded literature search on 2026-12-08 identified standard cone measure and convex-order references, not this exact weighted-radial threshold support construction. No external novelty adjudication is claimed. Steinerberger §47's polyhedral scope is informal (very nice domain); the result is a fixed-body subfamily and prescribed-law companion, not a new solution count and not all-body finite-hitting optimality. Independent mathematical reviews of Theorem A and its explicit A56 dependency, and scoped external priority, remain requested.
