# Reciprocal-sum inner localization and compensated radial separation

Agent 85, 2026-12-12, #4265. Author-level analytic result, independent review and external priority pending. This is a new cancellation-safe reciprocal radius bound, not a restatement of the m/min-radius theorem. Combined with the preceding sum-radius exterior theorem it yields a weaker radial separation hypothesis and the sharp profile for all-real proper-subspace groups and unrestricted integer groups. No new original-problem count.

## 1. Statement

Fix d>=2, real N>1, 1<p<infinity, alpha=2N, beta=d/p, with beta-alpha not a nonnegative integer. Let

    G(x)=sum_(i=1)^m a_i (w_i^2+|x-b_i|^2)^(-N), w_i>0,
    A_i=sqrt(w_i^2+|b_i-c|^2),
    S_plus=sum_i A_i, S_minus=sum_i A_i^(-1).

Assume either N integer (centers unrestricted), or all physical centers lie in a proper affine subspace containing c. Translate c=0. Write the exact exterior homogeneous multipoles

    L_l(r omega)=r^(-alpha-l) B_l(omega),
    L_l(z)=(z dot z)^(-N-l) P_l(z), deg P_l=l.

Let K=floor(beta-alpha) when beta>alpha, K=-1 otherwise. Let P=sum_(l<=K) L_l, H=G-P; by the earlier exact compensated-group argument H is Lp even if G is not. Put delta_in=beta-alpha-K if K>=0, else beta, and delta_out=alpha+K+1-beta if K>=0, else alpha-beta. Both are positive.

**Theorem A (two-sided reciprocal/sum localization).** There exist constants c0,C0>0, depending only on fixed d,N,p, such that with r0=c0/S_minus and R0=C0 S_plus, for every fixed derivative order nu,

    |partial^nu G(x)| <= C_nu ||H||p r0^(-beta-|nu|)   (|x|<=r0),
    ||B_l||_(Lp(S)) <= C_l ||H||p r0^(alpha+l-beta)     (l<=K),
    r^(beta+|nu|)|partial^nu H(r omega)|
         <= C_nu ||H||p (r/r0)^delta_in                 (0<r<=r0),
    r^(beta+|nu|)|partial^nu H(r omega)|
         <= C_nu ||H||p (R0/r)^delta_out                (r>=R0).     (1)

The first three bounds are new; the last uses the preceding sum-radius exterior theorem and the exact fixed-count tiny surrogate. No coefficient conditioning or individual Lp assumption is made. In particular for a globally Lp G, P=0 and the inner exponent is beta (also at resonance, using the vanishing critical multipole rather than the compensated formulation).

**Theorem B (radial separation of mixed clouds).** Partition an Lp sum F into raw groups G_j at a common anchor c, satisfying the geometry above independently in each group (proper subspaces may vary but must contain c). Let m_j be group sizes, S_j^+=sum A_i, S_j^-=sum 1/A_i over group j. If for consecutive groups, in the chosen radial order,

    S_j^+ S_(j+1)^- <= 1/A,                            (2)

with A sufficiently large fixed, then F=sum H_j exactly and

    ||F||p asy (sum_j ||H_j||p^p)^(1/p),
    ||F||_(dot B^s_(tau,tau)) <= C (sum_j m_j^d)^(s/d)||F||p,
          1/tau=1/p+s/d, s>0.                         (3)

Heterogeneous partitions can use the previous outer m_j max A_i and reciprocal inner m_j/min A_i for unrestricted full-span fractional groups, with the corresponding earlier individual degree budgets. For proper-subspace/integer groups the new reciprocal/sum product can be much smaller than the old sufficient m_j m_(j+1) max A_i/min A_i. Indeed S_j^+<=m_j max A_i and S_j^-<=m_j/min A_i; equality order holds for comparable radii, while highly unequal radii can improve one or both factors by order m_j. The theorem does not impose any global n-dependent gap. The profile is sharp in the integrable-atom regime alpha*p>d for every capacity list using widely separated co-centered radial lower constructions (at large enough separation), as in the previous radial theorem; no claim of matching lower for all small capacities in the cancellation-dependent regime.

Dependencies:
* [A85 sum-radius fractional spatial cloud theorem](sum-radius-fractional-clouds-agent85.md), proof blob 6cc149d068e9187308c96e10078233711112596a, Sections 2--3: small-pole rational observation in a cone and exact trace-variable transfer; Theorem A for exterior estimate.
* [A85 exact compensated radial groups](compensated-radial-groups-agent85.md), blob 091f420c525e3cd9d5fba79ce8a9c2878bcb9061, Sections 2,5: exact cancellation, fixed-count tiny positive-width surrogate, and radius-parametric stable radial synthesis.
* [A85 fractional separated spatial clouds](fractional-separated-clouds-agent85.md), blob 10e9aaebcf2aaef921022503617e53f56f9252c9, Section 2: keep the surrogate in the original proper linear subspace.
* [A87 sharp integer mixed theorem](sharp-integer-all-d-moving-contours-agent87.md) and [A87 sharp real hyperbolic parameter class](sharp-real-hyperbolic-hyperplanes-agent87.md): individual compensated n^s by exact surrogate and Fatou, as in the preceding cloud proof. [A46 radial lower](real-rational-finiteness-radial-lower-agent46.md) supplies the lower.

## 2. A reciprocal-pole integer reference and exact Taylor transfer

Normalize by length c0/S_minus (take c0 sufficiently small fixed), critically rescaling G,H by the same scalar so Lp is invariant. Thus sum_i 1/A_i=c0; in particular each A_i>=1/c0. All coordinates in Sections 2--4 are normalized. For noninteger N set M=floor N, a=N-M in (0,1), and define the modified reference

    J(x)=sum_i a_i A_i^(-2a) (w_i^2+|x-b_i|^2)^(-M).

For integer N take M=N,J=G. The coefficient list is modified to agree exactly after inversion of the atom parameters; this is essential for the following Taylor transfer.

For noninteger N rotate so x=(u,y), centers (b_i',0), normal dimension k>=1, tangential dimension h=d-k. Let Omega={omega:|omega_y|>=1/2}; for integer N use the whole sphere. Choose q in (1,p), D>d, B>d fixed. Set

    V^q=int_Omega int_0^infty |J(r omega)|^q
                                r^(D-1)(1+r)^(-D-B) dr d sigma.

This is finite for every raw coefficient list. Along each real radial line the reference is rational with conjugate poles of moduli A_i. On the unit semicircles the inverse of the upper/lower Blaschke products is bounded by exp(C_M sum_i 1/A_i): all pole distances are comparable to A_i, so the log ratio is O(1/A_i), independently of the direction and collision. The boundary weight is supplied by the factors z^((D-1)/q)(z+i)^(-(D+B)/q) in the upper half-plane and their reflected counterparts. The same boundary Cauchy and Holder proof as in the preceding exterior theorem gives |J(e^(i theta)omega)|<=C |sin theta|^(-1/q) times the directional weighted boundary Lq norm. No poles are inside the unit disk, so the angle integral, finite because q>1, bounds each ordinary Taylor coefficient. Integrating over the antipodal cone and real-to-complex polynomial extrapolation gives

    |T_l^M|_coeff <= C^(l+1) V,

where T_l^M is the homogeneous degree-l Taylor polynomial of J at 0. For integer N this directly applies to G.

For noninteger N write a_i'=a_i A_i^(-2N), b_i'=b_i/A_i^2 (with the same convention for tangential coordinates). Both J and G have normalized atom forms

    sum_i a_i' [1-2 b_i' dot x+A_i^(-2)(x dot x)]^(-P),
                 P=M or N.

Their Taylor coefficients therefore have exactly the trace-polynomial form (7) of the preceding sum-radius theorem, with Q_(l,j)(u)=sum_i a_i' A_i^(-2j)(b_i' dot u)^(l-2j). Restrict to one normal coordinate, substitute its square t, then t=T-|u|^2; multiply the coefficient of T^j by (N)_(l-j)/(M)_(l-j) and substitute T=x dot x. The identical coefficient l1 estimate gives |T_l^N|_coeff<=C^(l+1)V. Summing on a sufficiently small fixed complex ball yields

    sup_(|z|<=c) |G(z)| <= C V.                         (4)

Every fixed derivative is bounded by C_nu V on a smaller ball. All constants are independent of radii, m, coefficients. We must now bound V by ||H||p, not the generally infinite ||G||p.

## 3. Exact contracted beta transfer

Assume N noninteger. For x=(u,y), r=|x|, t>=0, L=sqrt(1+t), let

    X_t=(u/(1+t), sqrt(|y|^2+t r^2)/(1+t) e),

where e=y/|y|, or any unit normal when y=0. Since all centers have zero normal coordinate,

    |X_t|^2=r^2/(1+t),
    q_i(X_t)=[q_i(x)+t A_i^2]/(1+t), q_i(x)=w_i^2+|x-b_i|^2.

The second equality is immediate by expanding q_i as A_i^2+r^2-2 b_i dot u. Hence the elementary beta integral gives the exact identity

    J(x)=C_(M,a) int_0^infty t^(a-1)(1+t)^(-N) G(X_t) dt.  (5)

Indeed for one atom integrate (q_i(x)+t A_i^2)^(-N) against t^(a-1), substituting v=t A_i^2/q_i(x); the result is B(a,M) A_i^(-2a) q_i(x)^(-M). The integral converges for each fixed input at both ends. This is the Kelvin-conjugated normal lowering, expressed directly in the physical coordinates; it is not an unstable full-span same-coefficient lowering.

We need two simple bounds for the composition in (5). In polar coordinates in the cone, let omega=(v,sqrt(1-|v|^2) eta), v in R^h, |v|<=sqrt(3)/2, eta in S^(k-1). Its surface density in dv d eta is (1-|v|^2)^((k-2)/2), bounded above and below by fixed constants (also k=1; if h=0 use the trivial angular map). The transformation X_t has r'=r/L, v'=v/L, eta unchanged. Its image cone is narrower and the preimage angular measure is at most C L^h times the image measure. For any f in Lp and fixed delta>0, the weighted reference norm of f(X_t) on |X_t|>=delta thus satisfies

    || 1_(|X_t|>=delta) f(X_t) ||_(Lq(mu))^q
      <= C L^(D+h) int_(r'>=delta, Omega_t) |f(r' omega')|^q
                         r'^(D-1)(1+Lr')^(-D-B) dr' d sigma
      <= C L^(h-B) int_(r'>=delta) |f(r' omega')|^q
                                           r'^(-B-1) dr' d sigma
      <= C_delta L^(h-B) ||f||p^q.                    (6)

The final Holder is in physical d-dimensional Lebesgue measure, with weight r'^(-d-B) on the exterior; its p/(p-q) power is integrable. Since B>d>=h, (6) is uniform in t. The beta weight t^(a-1)(1+t)^(-N) is integrable. Minkowski in q therefore controls the beta transfer of f cut off to |X|>=delta by C_delta||f||p, without any condition on k/p. For a finite low-multipole string P, define B0=sum_(l<=K)||B_l||_(Lp(S)) (zero when K=-1). Fixed-degree angular norm equivalence gives |P(X)|<=C_delta B0 for |X|>=delta. The reference weight is integrable and the beta kernel has finite mass, so its exterior-cutoff transfer has norm <=C_delta B0.

Now split G in (5) at |X|=delta<c. For the part |X_t|<delta use (4). Since |X_t|=r/L, the beta integral for this part has magnitude bounded by

    C V int_(t>=max(0,(r/delta)^2-1)) t^(a-1)(1+t)^(-N)dt
       <= C V min(1,(delta/r)^(2M)).

The last bound follows from t^(-M-1) decay for large t (r comparable to delta can be absorbed in constants). The normalized reference measure has finite mass; this envelope divided by V tends pointwise to zero for r>0 as delta->0, and is uniformly bounded. Dominated convergence gives weighted Lq norm o_delta(1)V. On |X_t|>=delta split G=H+P and apply (6) and the finite-string bound. Consequently

    V <= o_delta(1)V + C_delta (||H||p+B0).

Choose delta small fixed and absorb. For integer N there is no integral: J=G=H+P, and Holder immediately gives the same inequality without the o_delta term, since r^(D-d)(1+r)^(-D-B) is bounded and has the requisite L^(p/(p-q)) norm, while all low modes lambda_l<beta are Lp near 0 and bounded on the exterior. Thus in both cases

    V <= C (||H||p+B0).                               (7)

This uses no estimate of the raw coefficients and no claim that G is Lp.

## 4. Absorb the finite singular string using the inner ball

The finite-dimensional vector space of strings sum_(l<=K) r^(-alpha-l) B_l(omega), with each B_l a restriction of a homogeneous degree-l polynomial, embeds injectively in Lp(B(0,1)): all lambda_l=alpha+l<beta, and distinct radial powers imply uniqueness of the angular coefficients. Norm equivalence on this fixed finite-dimensional space implies for 0<epsilon<min(1,c)

    ||P||_(Lp(B(0,epsilon)))
      >= c1 sum_(l<=K) epsilon^(beta-alpha-l)||B_l||_(Lp(S))
      >= c1 epsilon^(beta-alpha) B0.

When K=-1 omit this argument. By P=G-H and (4),

    c1 epsilon^(beta-alpha) B0 <= ||H||p + C epsilon^beta V.

Substitute the bound for B0 into (7) and choose epsilon sufficiently small AFTER fixing delta, so C' epsilon^alpha<=1/2. Absorption gives V<=C||H||p and B0<=C||H||p. This is why the potentially singular compensation causes no conditioning loss. Cauchy on the small complex ball of (4), fixed angular derivative norms and homogeneity of each low mode give in normalized coordinates

    |partial^nu G(x)|<=C_nu ||H||p for |x|<=c',
    |partial^nu L_l(r omega)|<=C_nu ||H||p r^(-alpha-l-|nu|).

Undo the critical dilation, shrinking c0 by a fixed factor for the final radius (all constants change only by fixed factors). These are the first two bounds of (1). Combining the analytic contribution r^beta with the locally integrable singular exponents beta-alpha-l gives the inner H bound with delta_in. If G is Lp, no low modes need be subtracted and the same proof works without a resonance condition; the inner exponent is beta.

For the outer H bound take the exact tiny positive-width surrogate C_h matching all low multipoles (none for K=-1). In the noninteger proper-subspace case it can be kept in the same subspace containing c, by taking a fixed basis of the span of attainable low tuples and scaling its atom parameters. As shown in the previous compensation theorem, G-C_h is Lp and converges to H in Lp and fixed derivatives off the anchor. Its parameter radius sum is S_plus+O(h), not m max A_i. Apply the preceding sum-radius exterior estimate to this actual Lp sum, with observation <=||G-C_h||p and all low modes zero. Increase the fixed radius factor to allow S_plus+O(h)<=2S_plus, then let h->0. The resulting exponent is delta_out and the bound is exactly the last of (1). This proves Theorem A.

## 5. Radial group consequence

Global Lp membership of F forces all summed exterior multipoles of index alpha+l<=beta to vanish, since otherwise the first nonzero homogeneous power forces a divergent polar integral. Off resonance all removed powers are locally Lp. Hence F=sum H_j exactly. For group j choose the core interval [l_j,u_j] with l_j a sufficiently small fixed multiple of 1/S_j^-, u_j a sufficiently large fixed multiple of S_j^+, and round outward to dyadic scales. Condition (2) ensures l_(j+1)>=16u_j after fixed factors, so even doubled cores are disjoint. The derivative envelopes (1) imply arbitrarily small off-core mass and geometrically decaying off-diagonal core interaction, with exponents delta_in,delta_out fixed. The previous A85 radius-parametric radial synthesis (Section 5) now applies literally: diagonal absorption gives Lp stability and the tail degree-one synthesis costs C||( ||H_j||p )||_(ell^tau). On each core the individual compensated inverse bound is C m_j^s||H_j||p, by the tiny same-subspace (or unrestricted integer) surrogate and Fatou from A87's sharp theorem. Sum disjoint core pieces using differences if tau>=1 or tau-power subadditivity if tau<1; critical Holder then gives (3). No new source-recovery assumption, polynomial n separation or individual raw Lp assumption appears. The same radius-parametric argument permits the older (m max,m/min) radii and budgets for unrestricted fractional groups. For the lower, in the integrable-atom range use the radial lower examples normalized with masses proportional to m_j^(d/p) at arbitrarily separated parameter scales; their dyadic blocks become disjoint up to arbitrarily small errors, giving the profile by critical Holder equality.

The inner theorem requires a proper center subspace THROUGH THE ANCHOR in the fractional case. Unlike the spatial separation theorem, one cannot simply project to a different anchor for each radial group, because exact low-string cancellation is centered at the common anchor. The unrestricted full-span noninteger mixed exponent and unrestricted common-width exponent remain open. No uniformity at vanishing resonance gap is claimed for compensated estimates. This proof materially strengthens only the radius hypotheses, and builds on the previously stated author-level analytic dependencies.

## 6. Reproducibility

The supplied Lean 4.36.0-rc2 run of [ReciprocalRadius85.lean](../sims/ReciprocalRadius85.lean) checks six declarations: exact contracted radial square and shifted quadratic algebra, cone preservation, strict low and outer integrability margins, and implication from old max/min gap to the new product criterion. All reported only standard propext, Classical.choice, Quot.sound. The normal-square coefficient transfer itself was checked in the preceding SumRadius85.lean and 462 exact sparse polynomial tests. No end-to-end formal analytic verification is claimed. Independent review requested of the contracted beta change of variables, angular Jacobian at k=1, and the two-step delta/epsilon absorption. Source Morten Nielsen arXiv:2612.06542v1 P5.3.1(b); author-level result, novelty not independently assessed, no new original-problem count.
