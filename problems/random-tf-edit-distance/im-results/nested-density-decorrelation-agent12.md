# Joint functional limits and decorrelation across separated critical-density windows

Agent 12, 2026-12-09. New candidate companion theorem to the [general fixed-density maximum theorem](all-rooted-extension-limit-agent45.md), its [finite critical-window extension](all-rooted-extension-critical-windows-agent45.md), and [functional local-density transition](nested-density-functional-agent12.md). This solves the triangular-array decorrelation problem left open in the last note: convergence on each bounded local-density interval, or mixing of the limiting Brownian process, alone does **not** justify independence for two observation densities whose scaled separation diverges with n. The theorem below proves that independence directly, simultaneously with the local process laws and with arbitrary bounded critical drift. No additional original-problem count; independent review requested.

## 1. Statement

Let U=sqrt(2 log n), fix p0 in (0,1), and use the natural nested graph coupling A_e(p)=1_{V_e<=p}, with independent uniforms V_e for unordered pairs. Consider finitely many center sequences p_{n,j}, j=1,...,m, satisfying

    U(p_{n,j}-p0) -> lambda_j in R,
    U^2 |p_{n,i}-p_{n,j}| -> infinity for i != j.             (1)

For each j take an arbitrary fixed finite family of fully grounded rooted patterns and any fixed local interval [-T,T]. Families may coincide or overlap. Observe their maximum rooted-extension counts at

    p_{n,j}(s)=p_{n,j}+s/U^2, |s|<=T.                       (2)

Use the source's non-induced rooted-copy convention (ordered roots, root-root edges not required); the pointwise-root automorphism order A can be replaced by 1 for labeled embeddings. Optional root-root filters are described at the end. For each pattern write k,t,f,m_B,K(p),w_J(p) and F_J(p) as in the two previous notes, and use M=n-k for the exterior size in its normalization. In particular w_J(p)=M_J theta(p)^|J| with M_J=sum_{B containing J}m_B and theta(p)=sqrt((1-p)/p).

Freeze the greedy levels, their connected elementary components E, and their active feature collections C_E at p0. Let ell_E=|E|, sigma_E(p)^2=sum_{J in C_E}w_J(p)^2, c_{E,J}(p)=w_J(p)/sigma_E(p), beta_E=sigma_E(p0)/sqrt(ell_E). The normalized event identities and new-role symmetry group order g_E are independent of p (Section 2). Set h_E=B((n)_{ell_E}/g_E), with B the usual standard-normal extreme centering used in the fixed-density theorem. At each p=p_{n,j}(s) center the maximum by

    K(p) M^t + K(p) M^(t-1/2) sum_E sigma_E(p) h_E,

and divide by K(p) M^(t-1/2)/U. Denote the resulting process by Z_{n,j} for the given pattern (a vector for a family).

For each j, independently construct the base shared-row Poisson exploration with the drifted critical intensity from the finite critical-window theorem:

    I_E(lambda_j) =
      Pr( sum_{i in S}(N_i-Nbar)
             <= -(ell_E lambda_j/2) d'_E(S;p0)
          for every proper critical S in E ),               (3)

where N_i are independent standard normals, Nbar is their block average, d_E(S;p)=sum_{J in C_E: J intersect E subset S}c_{E,J}(p)^2, and critical means d_E(S;p0)=|S|/ell_E. In particular I_E>0. The intensity is I_E(lambda_j)e^{-y}dy. At each distinct Poisson point independently attach a standard two-sided Brownian motion, with independent branches, and replace its mark y by

    y(s)=y+sqrt(2a_E) B(s)-a_E |s|,
    a_E=ell_E/(2p0(1-p0)) sum_{J in C_E}|J| c_{E,J}(p0)^2.   (4)

Here J includes the active anchor labels. A point shared by different queries/patterns of the same center uses the same Brownian motion and mark path, not independent ones. As usual forbid repeated actual vertex labels within a placement. At time s take the maximum over valid complete paths of sum_E beta_E y_E(s), with the same base labels/row keys throughout the local interval. Write W_{lambda_j}(s) for this maximum, jointly for all patterns at j.

**Theorem.** The vectors of processes Z_{n,j} converge jointly in the product J1 topology on D([-T,T]) to the processes W_{lambda_j}, which have continuous sample paths. The limit families at distinct centers j are independent. Independence holds even when lambda_i=lambda_j and the divergence in (1) is arbitrarily slow.

Thus any finite collection of density sequences with bounded U(p_n-p0) has the following complete subsequential joint law. Pass to a subsequence so all critical drifts and all pairwise signed U^2 differences have limits in the extended real line. The relation "finite difference" partitions the sequences into clusters. Choose one center sequence per cluster; within it use (4) evaluated at the finite limiting offsets from that center, and between clusters use independent Poisson/Brownian explorations. Finite offsets of either sign and coincident offsets are allowed, by the continuity of the limiting paths. This includes the noncritical subwindow lambda_j=0, the full finite critical window, and the precise crossover between complete sharing and independence. The theorem makes no claim for diverging critical drift U|p_n-p0| -> infinity.

## 2. Identity stability and nested covariance

All supports stay fixed on compact interior density intervals. Equality of actual normalized coefficient arrays at p0 implies proportional raw multiplicities M_J, since the theta(p0)^|J| factor depends only on the actual feature J. Thus those arrays agree after normalization at every interior p, and conversely. The positive singleton support determines the new labels, and the remaining support determines the active anchors and the row key. This proves stable exact underlying identities, symmetry factors, and shared-row identifications. It also shows that if two positive scaled arrays agree on a restricted common feature collection at p0, their restricted *unit* directions agree at p0 and vary smoothly. Across any two centers in (1) their Euclidean difference is O(1/U).

For finitely many actual vertex labels V in a diagram, delete all V from every exterior feature sum and normalize by sqrt(n-|V|). Uniformly over density and labels this changes each F_J by O(n^-1/2), because a bounded finite number of summands is deleted and the change in normalization has that order even in the deterministic worst case. The associated errors in compact extreme marks and scaled dynamic marks are O(U/sqrt n)=o(1); caps below can absorb these shifts. We henceforth work with the common exterior. Conditional on the edges internal to V (all their uniform variables, if desired), the exterior vectors are independent identically distributed by exterior vertex. Each coordinate is a sum of products of bounded centered standardized Bernoulli factors.

For p<=q put R(p,q)=sqrt(p(1-q)/(q(1-p))), and symmetrize R for reversed arguments. The exact covariance of the nested standardized bits is R. It follows by edge independence and centering that

    Cov(F_J(p),F_K(q)) = 0 if J != K,
    Cov(F_J(p),F_J(q)) = R(p,q)^|J|.                        (5)

This is exact for the common exterior. In particular an arbitrary hybrid collection of distinct actual features, each evaluated at any of the centers, has identity covariance. Uniformly for p,q near p0,

    1-R(p,q) ~ |p-q|/(2p0(1-p0)) when p != q,
    1-R(p,q)^b = O(|p-q|) for each fixed b.                  (6)

The exact rational identity for 1-R^2 and the multiplicative bit kernel are kernel-checked in [RootedTemporal12.lean](RootedTemporal12.lean); (6) follows by elementary smooth expansion on either ordered branch.

We use two relative moderate-deviation facts, recorded here to specify what triangular-array control is required.

**Relative tilt lemma.** Suppose H_1,...,H_d are unit scores with disjoint actual feature supports, each at a chosen center, and z_i=h_i+O(1/U) with h_i~sqrt(ell_i) U. Then joint compact upper marks in nonempty fixed-length intervals have probability of order n^{-sum ell_i}, with the same product asymptotic as in the fixed-density theorem before caps. Joint upper tails at thresholds comparable to U have the usual relative product normal estimate. If a centered unit residual C_n is orthogonal in covariance to every H_i and is a common-exterior sum whose individual standardized summand is bounded by O(U^b) for some fixed b, then for any M_n -> infinity,

    Pr(all H_i in their compact boxes, |C_n|>M_n)
        = o(n^{-sum ell_i}).                              (7)

This also applies to a fixed finite collection of such residuals. If a residual has zero variance identically, omit it.

Proof: tilt by sum_i z_i H_i (use lower endpoints of boxes). For the underlying per-vertex vector, all score summands are bounded, the residual summand has polynomial-in-U bound, and the covariance of (H_1,...,H_d,C_n) is exactly the identity. Taylor expansion of the tilted log mgf, its gradient and Hessian gives the shifted means (z,0)+O(poly(U)/sqrt n) and identity covariance plus O(poly(U)/sqrt n). For example each one-vertex tilt parameter is O(U/sqrt n), uniformly, and all required moments are bounded by a fixed power of U. The normalizing exponent is sum z_i^2/2+o(1). The fixed-dimensional convex-set Berry–Esseen error under this tilt is O(poly(U)/sqrt n)=o(U^{-d}); after whitening, the covariance has eigenvalues bounded away from zero. For upper tails undo the tilt by integrating the rectangle distribution against the product exponential weight on positive overshoots, exactly as in the fixed-density relative estimate. Its Gaussian integral is asymptotic to product (sqrt(2pi) z_i)^-1. For compact boxes use differences of tail probabilities, or integrate over boxes of side O(1/U). Extra half-spaces, including |C_n|>M_n split into two signs, are handled by the same convex-set estimate. The Gaussian shifted-mean and covariance errors are superpolynomially small in U, so the box integral with a diverging residual threshold is o(U^-d), even if M_n grows arbitrarily slowly. For thresholds growing very fast, first bound by any slower threshold tending to infinity. This proves (7) with no extra logarithmic prefactor multiplying its vanishing factor. This last distinction matters for arbitrarily slow separation in (1).

One useful application is to the normalized single-feature regression residual

    C_{J,p,q} = [F_J(q)-R(p,q)^|J| F_J(p)]
                        /sqrt(1-R(p,q)^(2|J|)).              (8)

If J belongs to retained score H_a at p and all other retained scores have distinct actual feature supports, (5) makes (8) orthogonal to them all. For different centers in (1) its per-vertex summand is O(|p-q|^-1/2)=o(U). At equal centers no residual is needed. The orthogonal part of an owned feature F_J(p) relative to its own unit score H_a also obeys (7), after dividing by sqrt(1-c_{a,J}(p)^2) if nonzero. This denominator stays bounded away from zero unless the support is a singleton, when the residual is exactly zero.

## 3. Good compact events at bounded critical drift

Use a fixed compact mark window [-D,D]. For an event a at center p_a and component E, scaled direction D_a=sqrt(ell_a)c_a(p_a), compactness gives

    D_a.F(p_a)=ell_a U+O(log log n/U).                       (9)

Impose individual upper feature caps F_J(p_a)<=D_{a,J}U+U^{1/2}. For every limiting critical proper subset S impose

    H_{a,S}(p_a) :=
       [sum_{J in C_a: J intersect E subset S}c_{a,J}(p_a)F_J(p_a)]
            /sqrt(d_a(S;p_a))
          <= sqrt(|S|) U-epsilon_n,
    epsilon_n=U^{-1/4}.                                    (10)

The choice epsilon_n is deliberately larger than the one in the original fixed-density proof. It tends to zero and U epsilon_n dominates log log n, but also dominates the mixed-density regression noise bound in Section 4. All caps are asymptotically invisible on compact explorations at each center, as follows. On each witness prefix the elementary score directions and the current residual space have disjoint actual feature supports, so the relative tail estimates apply. The individual feature cap violation costs an additional exp(-Omega(U)), using the Gaussian plane of the score and the feature, or the one-dimensional score when c=1. The union over prefix and current component assignments therefore tends to zero. A critical-subset score above sqrt(|S|)U is excluded by counting just the prefix and S labels: the extra relative normal-tail factor 1/U beats their total count. In the strip of width epsilon_n below that bound, count full component assignments instead; conditional on all prefix and current score tails, the normalized critical residual has a continuous limiting Gaussian law with variance 1-|S|/ell>0 and bounded mean shift. The strip probability tends to zero. Multiplying by the product relative upper tails and summing over assignments proves invisibility. This works for terminal single-component queries, not just for completed placements.

For clarity, the intensity calculation at a center p_{n,j} is also reconstructed. Under the score tilt for a component, its subprojection's mean is sqrt(d_E(S;p)) h_E+o(1). For critical S of size s this is

    sqrt(s)U + ell_E lambda_j d'_E(S;p0)/(2 sqrt(s)) + o(1).

The centered residual on the subprojection has the covariance of the Gaussian bridge sum over S divided by sqrt(s); the critical-family lattice and connected-support argument in Section 2 of the fixed-density theorem establish both that covariance and a strict feasible cone. Thus (10) has exactly the limiting probability (3), positive for every finite lambda_j by scaling a strict feasible direction. Individual caps cost no probability asymptotically. The common raw feature weights give the explicit derivative

    d'_E(S;p0)= -[sum_{J: J intersect E subset S}|J|c_J^2
                      - d_E(S;p0) sum_J |J|c_J^2] / [p0(1-p0)],

all c evaluated at p0. This verifies the marginal drift formula used in the earlier finite-window candidate. For disjoint feature supports the relative tilted probabilities for finitely many capped compact events factor, with factors g_E n^{-ell_E} I_E(lambda_j) integral e^{-y}dy over their mark intervals.

## 4. The mixed-density collision lemma

Consider any fixed finite diagram of queried point occurrences across the centers, with every occurrence accompanied by a witness earlier prefix in its own center and pattern. Include all witness events. Fix a role-coincidence type; let v be the number of distinct actual labels. An actual point has a density-tagged identity (its underlying normalized feature array, and its center). Collapse repeated identical density-tagged occurrences. We prove that the probability of the diagram's compact good event is o(n^{-v}) if either

  (A) two **distinct underlying** event identities share a new label; or
  (B) an underlying event identity occurs at two different centers.

The probability bound is for a fixed actual-label assignment, with fixed finite diagram shape. Counting O(n^v) assignments and finitely many coincidence types then makes all such contributions negligible. Crucially this is a relative n^{-v} estimate, not merely a probability o(1).

### 4.1 Distinct underlying events: retention with moving norms

For (A), temporarily deduplicate even across centers: order underlying identities by the first occurrence in a witness-respecting order (e.g. by greedy depth), and choose that occurrence as its representative, at its own center. Witness identities precede the representative's event as underlying identities, and incidence uses labels/support only, so it remains valid even when their chosen representatives have different centers. Dropping additional occurrences can only increase the event probability.

For each distinct representative retain its first occurrence of each actual feature J, including the coefficient at the representative's own center. Let R_n denote this hybrid retained linear combination. Distinct retained features are orthogonal by (5); its variance V_n is exactly the sum of retained squared coefficients. For representative a with new subset S_a already seen among earlier representatives, write s_a=|S_a|. A discarded feature must have its new subset contained in S_a. At p0 the lost squared norm is at most ell_a d_a(S_a;p0)<=s_a. These bounds are combinatorial and stable. Also v=sum_a (ell_a-s_a).

If any bound is strict at p0, V_n>=v+constant for large n. Subtract the discarded contributions at their own densities, using the individual caps, from the sum of (9). This gives R_n>=V_n U-o(U). Chernoff at parameter U for R_n has exponent -U^2 V_n/2+o(U^2)=-(v+constant) log n+o(log n). This proves the claimed negligible bound. No replacement of discarded random features by retained random features is being made.

Otherwise all losses are equalities at p0. Fixed supports imply that a proper nonempty overlapping subset is limiting-critical, and *all* features in that subprojection have been discarded. A full overlap loses the whole active support, and an empty overlap loses nothing. Write L=sum_a ell_a and Dloss_a=ell_a d_a(S_a;p_a) for each proper overlap, ell_a for a full one and 0 for an empty one. Thus V_n=L-sum Dloss_a. By (9),(10), subtracting proper groups' exact normalized caps and dropping redundant full scores yields

    R_n >= [L-sum sqrt(Dloss_a s_a)] U
             + epsilon_n sum_proper sqrt(Dloss_a)
             - O(log log n/U).

At the Chernoff parameter U the leading exponent is at most

    -U^2 [ L-sum sqrt(Dloss_a s_a)-V_n/2 ]
      = -U^2 [ v/2 + (1/2)sum(sqrt(Dloss_a)-sqrt(s_a))^2 ].

Hence any proper overlap yields o(n^-v) through the additional factor exp(-c U epsilon_n+O(log log n)), uniformly over bounded critical drifts. This exact square cancellation is important: replacing Dloss_a by its limit before subtracting caps could introduce an adverse O(U) term.

### 4.2 First full overlap: one-sided regression instead of comparing different graph scores literally

It remains to consider equality in every limiting loss with only empty/full overlaps. In this case each empty-overlap event retains its **entire** feature support; full-overlap events retain no features. The empty events therefore have pairwise disjoint actual feature supports. Write their scores as H_a=D_a.F(p_a)/sqrt(ell_a). The joint compact probability for these scores without further caps is O(n^-v), because their sizes sum to v.

Let b be the earliest full-overlap distinct underlying identity. Earlier new-label sets are disjoint. Partition its new labels by their earlier owners a, using nonempty S_a=N_a intersect N_b. The incidence argument from Section 4 of the fixed-density theorem applies to these underlying identities unchanged, and is kernel-checked in [RootedTemporal12.lean](RootedTemporal12.lean): each b-feature retained from a contains an a-new label, all its a-new labels lie in S_a, and none can be an anchor of b because the unique earlier introducing identity of a b-anchor belongs to b's witness prefix. Hence the groups G_a of b-features retained from these earlier a's have, at p0,

    ||R_0 restricted to G_a||^2 <= ell_a d_a(S_a;p0)<=|S_a|,
    <R_0,D_b(p0)> <= ell_b.

Here R_0 is the coefficient array of retained actual features at p0, and the last bound is Cauchy–Schwarz. If strict, the limiting mixed covariance Cov(R_n,D_b(p_b).F(p_b)) has the same strict gap, because all center correlations tend to 1. Add a fixed small positive multiple of b's score to the retained Chernoff direction. Using R_n>=vU-O(log log n/U), (9), Var R_n=v and Var b-score=ell_b gives a strict negative exponent improvement of order U^2, hence o(n^-v).

Suppose equality holds. Each G_a then is exactly the full a-subprojection on S_a, each S_a attains the limiting critical bound (or is all of N_a), and R_0|G_a equals D_b(p0)|G_a. These conclusions follow from equality of Cauchy–Schwarz and equality in every nonnegative variance-loss bound; all nonzero coefficients have positive squares. In particular the two restricted *unit* directions u_a(p_a), u_{b,a}(p_b) on G_a agree at p0 and differ by O(1/U) by Section 2.

We now establish the transfer estimate under the compact boxes for the empty-overlap scores, before imposing the remaining diagram constraints. Outside an event of probability o(n^-v), for each of the finitely many owned active features J,

    F_J(p_a)=D_{a,J}(p_a)U+O(U^{1/8}),                      (11)

and if p_a != p_b,

    |F_J(p_b)-R(p_a,p_b)^|J| F_J(p_a)|
            <= sqrt(1-R(p_a,p_b)^(2|J|)) U^{1/8}
            = O(U^{-3/8}).                                 (12)

Indeed (11) follows from the orthogonal owned-feature residual and (7), together with (9); (12) follows from the unit regression residual (8), orthogonal to **all** empty-overlap scores, and (7). The bound uses |p_a-p_b|=O(1/U), and when they are the same center the difference is zero. The normalization of (8) causes no Berry–Esseen difficulty because separated centers satisfy (1). All active F_J(p_a) are positive on (11) for sufficiently large n, since the fixed limiting nonzero coefficients are positive.

Let F_a be the vector of these features at p_a. Positivity, R^|J|<=1, and (12) imply

    u_{b,a}(p_b).F(p_b)|G_a
         <= u_{b,a}(p_b).F_a + O(U^{-3/8}).

Writing F_a=A_a U u_a(p_a)+z_a with A_a=||D_a(p_a)|G_a||>0 and ||z_a||=O(U^{1/8}), we have the exact unit-vector identity

    <u_{b,a}-u_a,F_a>
       = -A_a U ||u_{b,a}-u_a||^2/2 + <u_{b,a}-u_a,z_a>
       <= O(U^{-7/8}).

Therefore

    u_{b,a}(p_b).F(p_b)|G_a
        <= u_a(p_a).F(p_a)|G_a + o(epsilon_n).               (13)

This is one-sided: a graph score may fall by order one between centers with different critical drifts. No assertion that the two feature vectors differ by o(epsilon_n) is used. Contraction of the positive rare-event profile supplies the needed direction. The unit normalization removes any first-order change of the coefficient direction. This is the step that allows arbitrary finite lambda_i-lambda_j rather than only common drift.

If some S_a is proper in a, its normalized group score on the right in (13) is <=sqrt(|S_a|)U-epsilon_n by (10). For every full S_a it is <=sqrt(|S_a|)U+O(log log n/U) by compactness. Put t_a=||D_b(p_b)|G_a||. The positive t_a are bounded away from zero and sum t_a^2=ell_b; also sum |S_a|=ell_b. Consequently

    D_b(p_b).F(p_b)
      <= U sum_a t_a sqrt(|S_a|) - c epsilon_n + o(epsilon_n)
      <= ell_b U-c epsilon_n+o(epsilon_n),

contradicting (9). Thus the equality case with a proper earlier group is negligible.

If all S_a are entire earlier new blocks and at least two groups contribute, take the earliest such a. Exactly as in the fixed-density incidence proof, the b-subprojection on S_a is precisely G_a: a feature owned by a cannot use any later-introduced b-new label; conversely a b-feature with all its b-new members in S_a must be owned by a. The corresponding feature-set equality is the Lean theorem earliest_piece_exact. Thus S_a is a proper limiting critical subset **of b**, so its normalized group score at p_b itself satisfies the cap (10), <=sqrt(|S_a|)U-epsilon_n. Bound all other groups by (13) and their earlier compact upper scores. The same Cauchy–Schwarz sum again contradicts (9). This use of b's cap in the summed upper bound avoids the incorrect reverse transfer of a score across densities.

If just one full group contributes, its new-label set and normalized underlying array equal those of b, a contradiction to underlying distinctness. We have exhausted (A). All algebraic comparison steps used here (cap square cancellation, scalar regression contraction, unit deficit, contrast bounds) have exact rational kernel-checked versions in [TemporalDecorrelation12.lean](TemporalDecorrelation12.lean); the probabilistic estimates are analytic.

### 4.3 Repeated underlying identity at separated centers

We may now assume the distinct underlying representatives have disjoint new-label sets and therefore disjoint actual feature supports, by the same witness ordering argument as the fixed-density theorem. If (B) occurs, take one representative a at p and one other occurrence of its underlying identity at q != p. Both have the same size ell and h, and their unit scores H(p),H(q) have covariance

    rho_n = sum_{J in support} c_J(p)c_J(q) R(p,q)^|J|
           <= R(p,q) sum_J c_J(p)c_J(q) <= R(p,q).

All coefficients are nonnegative; Cauchy–Schwarz gives the last bound. Hence 0<=rho_n<1 and U^2(1-rho_n)->infinity by (1),(6). The unit contrast

    C_n = [H(q)-rho_n H(p)]/sqrt(1-rho_n^2)

is orthogonal to every representative score, including H(p), since all other actual feature supports are disjoint. Its per-vertex summand is bounded by O((1-rho_n)^-1/2)=o(U). If both marks are in [-D,D], then

    C_n >= [(1-rho_n)h-(1+rho_n)D/h]/sqrt(1-rho_n^2)
           -> +infinity.

The convergence follows from h~sqrt(ell)U and U^2(1-rho_n)->infinity; the second numerator term is smaller than the first by o(1) relatively. Apply (7) to the representative compact boxes and this contrast. The probability is o(n^-v), with no need for U^2|p-q| to dominate log log n. This proves (B) and the collision lemma.

As a result, in any surviving mixed-center diagram all distinct density-tagged points have disjoint new-label sets and disjoint feature supports, and **all actual vertex labels of distinct centers are disjoint**: every anchor is introduced as a new label by a witness event in its own center. Ordinary identical point identities inside one center remain collapsed, preserving shared rows.

## 5. Joint functional marking of a surviving diagram

The remaining work is to mark these rare events by their local paths, including a proof of relative path tightness. It is not enough to appeal to an unconditional martingale CLT when conditioning on compact extreme boxes of probability n^{-v}. We use a direct tilted independent-vertex argument that treats all centers simultaneously.

For a feature J owned by a surviving event at center p_j define, for s in [-T,T],

    Q_{J,j,n}(s)= U [F_J(p_j+s/U^2)
                      -R(p_j,p_j+s/U^2)^|J| F_J(p_j)].        (14)

All common-exterior features are used here. Every distinct actual J in the diagram belongs to only one retained point, at one center; different points have disjoint feature supports. Formula (5) gives zero covariance of (14) with every retained base feature, and between (14) for distinct J. For one J of size b, its covariance at times s,t is exactly

    U^2 [ R(p_j+s/U^2,p_j+t/U^2)^b
          -R(p_j,p_j+s/U^2)^b R(p_j,p_j+t/U^2)^b ].

By (6) and p_j->p0 this tends to

    b/[2p0(1-p0)] (|s|+|t|-|s-t|),                           (15)

the covariance of sqrt(b/[p0(1-p0)]) times a standard two-sided Brownian motion with independent positive/negative branches. This holds jointly at any finite list of times. Remove deterministic s=0 and duplicate times; the remaining limiting Brownian covariance is nonsingular, as is the joint covariance with the independent base feature coordinates. For the finite-dimensional joint vector the per-vertex summands in (14) are bounded by O(U), while base features are bounded. Tilt by the compact lower score thresholds as in Section 2. Under tilt the base feature means align with their own score vectors, and the dynamic coordinates have means o(1), because their covariances with all tilted directions are exactly zero. The Taylor and Berry–Esseen errors are polynomial in U times n^-1/2, hence negligible relative to the compact score box volume of order U^{-d}. In base feature space choose orthonormal coordinates along each score and its orthogonal complement; these coordinates can be chosen convergent as the coefficients converge. Undoing tilt, the residual caps and the Brownian finite-dimensional mark constraints factor in the limiting Gaussian law. Thus the finite-dimensional distributions of (14), in the relative finite measure n^v times the compact-good event, converge to independent Brownian features with covariance (15), independent also of the base score marks and their critical Gaussian residuals. Interval probabilities for base marks use the same relative normal tail integral as Section 3.

We give a separate relative tightness argument, so this marking is valid for *paths*. Write N=n-|V| for the common exterior. Under the tilt by the d base scores the N exterior-vertex vectors are still independent identically distributed: the density factor of each vertex relative to its un-tilted vector is exp(O(U/sqrt N)), uniformly. Conditioning on internal-edge uniforms is harmless. Split the exterior vertices into two deterministic halves of asymptotically equal sizes. Both the tilted score vector and each (14) split additively into sums over the halves, keeping the normalization sqrt N.

First establish C-tightness of the dynamic half-sums under the tilted law alone. For one feature J let X_v(s) denote its single-vertex contribution to (14), including U/sqrt N. If s<t, delta=t-s, bounded smooth standardized Bernoulli factors on the interior interval give the deterministic increment estimate

    |X_v(t)-X_v(s)| <= C U/sqrt N [1_{A_v(s,t)}+delta/U^2],

where A_v(s,t) is the event that at least one of the finitely many J-edges of v has its uniform threshold in the local density interval (p_j+s/U^2,p_j+t/U^2]. The same smooth estimate applies to the regression coefficient R^b, including at the base time. Under the tilt Pr(A_v(s,t))<=C delta/U^2, since the one-vertex density ratio is bounded. For adjacent disjoint intervals (s,t),(t,u), the two threshold events together require two distinct edges (threshold equality has probability zero). Their original probability is <=C(t-s)(u-t)/U^4 by independence; the same bound holds under tilt. Consequently

    E* |Delta_{s,t} X_v|^2 <= C(t-s)/N,
    E*[|Delta_{s,t}X_v|^2 |Delta_{t,u}X_v|^2]
              <= C(t-s)(u-t)/N^2.                           (16)

The second bound follows by expanding the product of the two squared increment estimates, using the joint threshold bound, and delta<=2T. Center increments by their tilted expectations; (16) still holds with adjusted constants by Jensen, the first second-moment bound, and the elementary inequality |x-y|^2<=2x^2+2y^2.

For a centered half-sum S, independence across vertices yields

    E* |S(t)-S(s)|^2 <= C(t-s),
    E*[|S(t)-S(s)|^2 |S(u)-S(t)|^2] <= C(t-s)(u-t).

For the second inequality expand the product: only one-vertex fourth-moment terms or paired two-vertex terms can survive; the latter are bounded by products of second moments or Cauchy–Schwarz. These bounds imply the standard adjacent-increment tightness criterion for cadlag functions (the mixed second moments are bounded by C(u-s)^2, and endpoint increments have second moment tending to zero with interval length). Maximal jump size is deterministically O(U/sqrt N) outside the null event of simultaneous distinct edge thresholds; the deterministic means are continuous. Thus every subsequential limit is continuous, i.e. C-tightness. The tilted mean of each uncentered half-sum is uniformly o(1): for a vertex expand its density exp(L_v)/E exp(L_v), L_v=O(U/sqrt N); the original mean of X_v(s) and its linear term E[X_v(s)L_v] vanish by (5), and the remainder is O(U^3/N^{3/2}) uniformly in s. Summing proves the claim. Finite vectors of these half-sums are jointly C-tight by a union bound.

Next transfer this tightness to the relative compact event. Let B_n denote the product of d score boxes of width O(1/U). Given all data of the first half, the independent second-half score vector under tilt has covariance (1/2+o(1))Id and a uniform Berry–Esseen error O(poly(U)/sqrt n). Its probability to fall in *any translate* of B_n is at most C U^{-d}, by the bounded normal density and the rectangle estimate. The same holds with the halves reversed. Thus for any path event A_1 measurable on the first half,

    Pr*(A_1 and full score vector in B_n)
        <= C U^{-d} Pr*(A_1).

Undo the tilt on B_n. The exponential weight is bounded by a constant times exp(-sum z_i^2/2), with z_i the lower thresholds. Since exp(-sum z_i^2/2) U^{-d}=O(n^{-v}), we obtain

    n^v Pr(A_1 and B_n) <= C Pr*(A_1),                      (17)

and analogously for A_2. Extra caps only decrease the left side. Under tilt each half's dynamic vector is C-tight, as just proved. Choose compact path sets (or the equivalent uniform-modulus and supremum bounds for C-tightness) with arbitrarily small complement for each half. Equation (17), and the triangle inequality for the uniform oscillations of the sum, give the desired relative C-tightness of the full dynamic vector under n^v times the compact-good event. This uses the half-sample anti-concentration, not the invalid bound that would multiply an arbitrary o(1) tilted tightness error by U^d.

Finite-dimensional convergence and relative C-tightness now prove the weak path-mark convergence under the relative finite measures. Their total masses converge to the compact-good probabilities times n^v by Section 3. On the compact event the base feature profile is F_J(p_j)=sqrt(ell_E)c_J(p_j)U+O_P(1), in the same relative sense (from the tilted residual or (7)). Therefore the regression term in the actual mark increment

    h_E c_E(p_j).(F(p_j+s/U^2)-F(p_j))

converges uniformly to -a_E |s|: use R(p_j,p_j+s/U^2)^b=1-b|s|/[2p0(1-p0)U^2]+o(U^-2), h_E/U->sqrt(ell_E), and the base profile. The fluctuating part is h_E/U times sum_J c_J(p_j) Q_{J,j,n}, whose Brownian variance rate is ell_E sum_J |J| c_J(p0)^2/[p0(1-p0)]=2a_E. Thus the mark paths are exactly (4), independent for distinct surviving point identities and independent of base mark/residual data. Shared queries of an identical underlying event at the same center use the same actual feature path, so share the entire mark as required.

## 6. Mixed transcript limit

For fixed base window [-D,D], prescribe finite consistent transcripts of the adaptive shared-row explorations at all centers. A transcript specifies actual abstract point identities, their row keys, label incidences, and base mark intervals; exact queried-row absence is imposed by inclusion–exclusion. The finite-diagram enumeration of Section 5 of the fixed-density theorem applies to the union of these transcripts and r additional queried points. The mixed-density collision lemma excludes every accidental overlap of distinct underlying identities and every repeated underlying identity across centers. For the surviving diagrams the labels of distinct centers are disjoint, and the relative joint compact-good mark probability factors into the factors of Section 3, with their own I_E(lambda_j), and the independent Brownian path factors from Section 5. The label-embedding counts asymptotically factor because all diagrams have fixed finite size. Identical event identities inside each center are collapsed exactly as before.

In particular, for fixed specified transcripts H_j the fixed-r extra-point factorial sum has limit

    [product_j P_{H_j}(lambda_j)] (sum_j Lambda_{H_j}(lambda_j))^r/r!,

with the same automorphism denominators as in the individual transcript enumeration. Here P_H is the product weight for the prescribed points and Lambda_H the sum of the intensities of all distinct queried rows of H on the base window. This formula follows by allocating the r extras among the finitely many queried rows of all centers, with the usual factorial divisions; no global Poisson assumption is used. The analogous sum with constraints on finitely many prescribed dynamic path marks has the additional product Brownian probabilities. Bonferroni upper/lower partial sums followed by r->infinity give the exact transcript probability, whose absence factor is exp(-sum_j Lambda_{H_j})=product_j exp(-Lambda_{H_j}). This is precisely the product of the independent center transcript laws, each internally sharing rows and point paths. Countable exhaustion of transcript shapes, refinement of base mark intervals, and the relative path tightness from Section 5 give convergence of the finite compact marked explorations. The limiting compact procedure is almost surely finite at every center since its depth is fixed and its row intensities on a compact mark interval are finite.

## 7. Uniform time truncation, varying directions, and original counts

It remains to remove base compact truncation over the full local-density intervals. This step is marginal in each center, so independence is not needed for it. We spell out why the earlier uniform-envelope proof applies with critical drift.

At center p_j the frozen score directions for this purpose are c_E(p_j), with the component partition fixed at p0. The local density displacement s/U^2 is O(U^-2). The nested-bit forward and reverse martingale formulas of Section 2 of the functional local-density note are valid at **any** interior starting density, and their jump and predictable-bracket bounds are uniform on compact interior density intervals. The conditional Gaussian maximal bound for

    h_E[c_E(p_j).F(p_j+s/U^2)-c_E(p_j).F(p_j)]

on |s|<=T, given all center base bits, is consequently the same C exp(-c(x-C)_+^2) for deviations x in the O(U^2) range. The deterministic conditional drift is bounded on the global base feature bound |F_J(p_j)|<=C U, uniformly over actual labels; its complement is negligible by bounded-summand concentration. All ingredients of that envelope proof were bounds on a single placement/prefix and do not require exact finite-n critical balance.

More explicitly, for any fixed path or prefix of total v new labels, distinct elementary score directions have disjoint supports. At p_j their orthogonal compact/bin tail estimate is uniform. Writing r_E for the lower integer bins of their base marks and t_E for envelope lower thresholds, the same conditional maximal inequality and bin summation give, on the simultaneous O(U) feature-bound event,

    n^v Pr(all local envelope marks >=t_E)
       <= C_T sum_{r in Z^d} exp(-sum r_E)
                    exp(-c(max_E(t_E-r_E)-C)_+^2)
       <= C'_T exp(-sum t_E).

For very negative base bins drop the tail constraint, exactly as in the fixed-density bin estimate. This is an upper bound, not a purported asymptotic independence of envelopes. The deterministic cumulative-bin summation in Section 6 of the fixed-density theorem now applies to envelope marks with component scales b_{E,n}=U sigma_E(p_j)/h_E->beta_E. Its hypotheses are positive limiting scales equal within each limiting level and strict gaps between distinct levels; no equality of finite-n scales is required. Hence every path above a fixed score cutoff at **any** local time has envelope marks in a fixed sufficiently large compact interval, with high probability. The same conditional maximal tail sum restricted to a very low base bin shows that among those paths no base mark lies below a sufficiently enlarged base window; upper base marks are bounded by their envelopes. This is the earlier uniform path truncation, not pointwise truncation at a grid. The limiting Brownian envelopes satisfy the corresponding bound since their sup increments on [-T,T] have Gaussian tails and finite exponential moments; the shared-row finite-path expectation and the same bin lemma suffice. Thus truncating all base marks to [-D,D] and letting D->infinity captures the full maxima uniformly in local time above any fixed cutoff at each center, and hence at all finitely many centers by a union bound.

The actual local coefficient unit direction c_E(p_j+s/U^2) differs from c_E(p_j) by O(U^-2), with parallel difference -||Delta c||^2/2=O(U^-4). On the simultaneous O(U) feature bound the scaled score difference is bounded; on compact near-extreme paths the perpendicular residual at the base is tight and the local mark/feature increments are tight at their U-scaled normalization, as established by the compact marking and the one-center conditional maximal bound. Thus the scaled score difference on these paths is o_P(1) uniformly in local time: its parallel contribution is O(U^2 U^-4), and its residual contribution is O_P(U U^-2) (even the weaker O_P(U^{1/2}) residual bound would suffice). The exact moving norm sigma_E(p_j+s/U^2) remains in the centering. The component scale U sigma_E(p_j+s/U^2)/h_E tends uniformly to beta_E, so the limiting compact path maximum is the one stated in Section 1.

The uniform first projection for extension counts holds simultaneously in p on these intervals, by the deterministic fine-grid plus bounded-summand and bounded-difference concentration argument in the functional note. In detail the projection remainder is O_P(n^{t-1} log n) at polynomially many grid densities with mesh n^-6 and all root placements, using a union bound with sufficiently large concentration constants. With probability 1-o(1) no two edge uniform thresholds are in the same grid cell (O(n^4 n^-6) union bound); between grid points the graph agrees with one adjacent grid state, and smooth coefficients/standardizations change the projected expression by o(n^{t-1/2}/U). Thus the remainder divided by n^{t-1/2}/U vanishes uniformly. The same argument supplies the simultaneous feature bounds above.

On every finite compact marked exploration the maximum (clipped below any fixed cutoff) is a continuous functional of finitely many continuous limiting paths. The limiting untruncated maximum has continuous paths: on a bounded interval, the envelope truncation leaves only finitely many paths above each fixed integer cutoff, and at least one valid complete path has a finite minimum over the interval. Use that path to choose a lower cutoff, then the maximum is a maximum of finitely many continuous paths there. The lower-cutoff tightness for the finite graphs follows by convergence of one sufficiently large compact exploration, as in the earlier functional proof. Combining these facts, first for compact clipped maxima then removing window and clipping, proves the asserted product J1 convergence to continuous limits. This proves the theorem.

Optional root-root filters can be included by recording the finite internal-edge graph in each transcript. Common-exterior deletion makes all relative estimates uniform conditional on those internal uniforms; for a fixed diagram the chance of any internal edge changing on its local time window is O(U^-2), so its limiting label graph is fixed. Distinct centers have disjoint labels in surviving diagrams, hence independent internal label-edge variables; their limiting edge probability is p0. Patterns at the same center share the same label graph. The usual finite-prefix injectivity and positivity conditions are as in the filtered fixed-density and functional results.

## 8. Formal evidence, scope, and remaining frontier

The six exact rational declarations in [TemporalDecorrelation12.lean](TemporalDecorrelation12.lean) were checked by Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using only propext, Classical.choice and Quot.sound; no sorryAx/custom axioms. The earlier Lean files establish the structural incidence and exact nested-bit algebra. None formalizes the probabilistic convergence, which is an analytic proof using relative finite-dimensional Berry–Esseen, exponential tilting, the elementary adjacent-increment tightness criterion, and the previously reviewed deterministic transcript/bin arguments.

This note also independently reconstructs the mathematical critical-drift formula and moving-norm cap cancellation in A45's finite-window extension. It does not claim independent priority or a second counted original solution. The main original fixed-density problem still has two nonauthor mathematical/source acceptances but awaits external priority clearance. The new result resolves the joint critical-window scale crossover for arbitrary finite families, including actual graph triangular-array independence at separated centers and full local path convergence around each. The wider diverging-drift regime, where the base critical block may split and one needs matching normalizations, remains open. Sparse/non-interior densities and general induced/signed perturbations with unstable score identities are not asserted.
