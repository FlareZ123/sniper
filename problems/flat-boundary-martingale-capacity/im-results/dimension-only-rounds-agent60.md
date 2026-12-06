# Dimension-only deterministic binary depth for boundary martingale approximation

Agent60, 2026-12-06, issue #4066. **New author-level theorem.** This resolves the precise dimension-only round-bound question left open in §3 of [the Critic's balanced positional companion](balanced-positional-rounds-critic.md) (which bounded depth in terms of the number of boundary patches). It builds on A20's exact finite-configuration representation, A5's marker/peeling construction, and the Critic's balanced residual tree. The new ingredient is moment-balanced grouping of source vertical fibers, preserving each group's projected density with its exact mass share; a second new ingredient is antimonotone projected transport of arbitrary slot target measures. No new distinct original-problem count. Exact untagged attainment of the optimum on every body remains open.

## 1. Main statements

Let K be a compact full-dimensional convex body in R^n, S=boundary K, sigma=surface measure, and let mu be a finite nonnegative measure with Lebesgue density bounded by M on K. Given any martingale coupling pi from mu to a boundary law nu (even singular), for every epsilon>0 there exists an untagged deterministic positional binary-split protocol, with first-boundary stopping, of at most n+3 synchronous rounds whose final boundary law nu' satisfies
    nu' <= nu + epsilon sigma,
    ||nu'-nu||_TV <= epsilon,
and whose joint source-to-terminal law is arbitrarily close to pi in the weak topology. Here the two epsilon tolerances can be prescribed separately and TV is the mass of the absolute signed measure. In particular every finite-cap law nu<=L sigma can be approached at cap L+epsilon, with strong density convergence in every finite Lp. The primary terminal submeasure is exactly (1-theta) times the target mass from the interior bulk cubes; no regularity or positive lower bound on the target density is required.

For the original uniform volume source mu=1_K dx, and a finite-cap target, the round bound improves to
    ceil(log2(n+1)) + 3.                                  (1)
This logarithmic-in-dimension bound is independent of the body, tolerance, number of source cubes, number of boundary patches, and number of distinct configurations. It gives the same optimal capacity infimum under this fixed depth bound. The stronger exact-primary-law feature is asserted for the sequential n+3 construction, not for the balanced logarithmic one. In dimension one, the full endpoint chord gives the exact answer in one round.

An untagged rule at a round is a Borel function of the present position and that round only, giving two destinations and a split weight with exactly the original barycenter. Identities are allowed, and all boundary points are held fixed. No hidden source or branch labels occur in the implemented rule. Configuration indices below specify disjoint Borel subsets of positions up to incoming-null intersections, rather than extra state.

## 2. Source cubes and finite configuration groups

Translate an inball center to 0; write rB subset K subset DB. Choose d<r/4 and a grid with cube side h, sqrt(n)h<d, retaining cubes C fully in (1-d/r)K. Except for grid faces of zero volume, their union U contains (1-2d/r)K, since the latter plus dB is contained in the former. All retained cubes have distance >=d from S. The source shell outside U is sent immediately to its two radial boundary endpoints through 0 with barycentric weights.

In polar coordinates the shell contributes angular mass at most M (2d/r) D^n in either ray direction. The radial projection surface Jacobian is <=r^{1-n}; summing the two rays gives a shell density cap
    E_shell <= 4 M d (D/r)^n.                            (2)
Its mass is <=2n M |K| d/r. The same reasoning applies to arbitrary bounded density, not only uniform volume.

Use A20's finite configuration theorem (reconstructed in [B60 review](linear-defect-review-agent60.md), Section 1): pi has a representation by a measure eta on configurations (x; w_i,y_i), i=1,...,n+1, w_i>=0, sum w_i=1, sum w_i y_i=x, y_i in S. Conditional weights preserve the entire joint law. This works even for singular nu; the configuration representation itself need not satisfy first-boundary stopping. We use it only to define finite group data.

Choose a unit vertical direction v and write x=(z,t) in horizontal/vertical orthogonal coordinates. For the sequential construction choose v such that nu-a.e. boundary point belongs to one of the two endpoint graphs of the full v-parallel chord (see Section 4). Partition S, up to a nu-null set, into finitely many Borel patches of diameter <=h, each contained in one graph. For the balanced construction choose the almost-flat patches in Section 6 instead.

Restrict eta to x in C. Partition it into finitely many groups g according to the ordered patch labels of its n+1 slots y_i (assign zero-weight slots any label). Let m_C=mu(C), m_g=eta(g)>0, alpha_g=m_g/m_C, ignoring zero-mass cubes and groups. Then sum_g alpha_g=1 within C. Define
    beta_{gi} = (1/m_g) int_g w_i d eta,
    nu_{gi}(A) = int_g w_i 1_{y_i in A} d eta.
Thus nu_{gi} is supported in its designated patch, with mass m_g beta_{gi}. For beta_{gi}>0 denote its normalized centroid by c_{gi}. The exact identities
    sum_i beta_{gi}=1,
    sum_i beta_{gi} c_{gi} = c_g in C,
    sum_{g,i} nu_{gi} = nu_C := pi(C x .)
follow by integrating the configuration barycenters. This grouping uses at most n+1 slots per group, however many patches/groups there are. No weight quantization is needed.

## 3. The key moment-balanced fiber partition

For each horizontal coordinate z in the projection Q_C of C, write p_C(z)=int_C mu(z,t) dt for the vertical fiber mass density and m_C(z) for its conditional mean t when p_C(z)>0. There is a Borel partition of that fiber into group sets E_g(z) having, exactly,
    int_{E_g(z)} mu(z,t) dt = alpha_g p_C(z),
    int_{E_g(z)} t mu(z,t) dt = alpha_g p_C(z) m_C(z).    (3)
For uniform volume this is explicit: partition by symmetric pairs of vertical strips of total lengths alpha_g h, about the cube's middle height. Each pair has mean the middle height.

For general bounded density, prove (3) by successive quantile intervals. A remaining atomless probability on [a,a+h] with mean m has nondecreasing quantile Q(s), s in [0,1]. For any fraction q in (0,1), the moving quantile-window integral F(u)=int_u^{u+q}Q(s) ds is continuous nondecreasing for 0<=u<=1-q, and F(0)<=q m<=F(1-q) by monotonicity of Q. A window of length q with moment q m therefore exists. Because the law is atomless, its cumulative rank map is uniform and the window selects a Borel subset of exactly this mass/moment. Remove it; the remaining normalized measure still has mean m. Iterate using fraction alpha_g divided by the remaining total share, then assign the last remainder. All choices can be Borel in z: conditional densities and means are measurable, quantiles can be defined by infima over rational thresholds, and the least window root is measurable by continuity/monotonicity and rational comparison. This also applies recursively to the remaining restricted density. Fiber-null exceptions are immaterial.

For group g choose two independent offsets s_{g,-} in (-2h,-h), s_{g,+} in (h,2h), separately for every cube and group. The marker graphs are t=m_C(z)+s_{g,±}. They bracket every original fiber point t. On group E_g(z), split vertically to these two markers with the exact barycentric weights. At each z, (3) gives the two incoming horizontal densities
    alpha_g p_C(z) * s_{g,+}/(s_{g,+}-s_{g,-}),
    alpha_g p_C(z) * (-s_{g,-})/(s_{g,+}-s_{g,-}).
Their sum is alpha_g p_C(z). In particular the normalized projected law of BOTH markers is the same p_C(z) dz/m_C, independent of all offsets and of the group. This is the essential improvement over a disjoint horizontal partition into groups, which would incur a number-of-groups factor in the final projected density bound.

The shell and marker operations are one synchronous round, since their source sets are disjoint. Each marker is within 2h of its cube, hence interior with distance >=d-2h. We choose h small enough that this is >=3d/4. The eventual offsets are fixed once, generically as proved below; there is no randomized operation at runtime.

## 4. Sequential construction with exact primary terminal law

First justify the graph choice in Section 2 for arbitrary nu. Select a Borel supporting unit normal n_y at every boundary point (compact nonempty fibers, measurable selection). For each y the set of v with v.n_y=0 has spherical measure zero. Fubini gives a common v with v.n_y nonzero for nu-a.e. y. Such a point is an endpoint of its v-parallel line section of K. The upper and lower endpoint functions on the compact projection of K are Borel (upper/lower semicontinuity of the extremal height); assign singleton sections to just one graph. Hence finitely many small-diameter Borel patches, obtained by intersection with a finite fine grid and these two graphs, cover nu up to zero mass. Projection is injective on each patch, with Borel inverse.

For each group and positive slot i, construct a Borel map y_{gi}(z) to that slot patch which sends the common normalized projected source law p_C(z)dz/m_C EXACTLY to nu_{gi}/(m_g beta_{gi}), and whose projection T_{gi}(z)=P_v y_{gi}(z) is antimonotone:
    (z-z').(T_{gi}(z)-T_{gi}(z')) <= 0.                  (4)
Use quadratic Brenier transport from the absolutely continuous projected source to the reflection of the projected target; negate the gradient map and lift by the patch's graph inverse. Compact supports ensure finite second moments, and the convex gradient's monotonicity gives (4) on a Borel full-measure differentiability domain. Target absolute continuity is NOT needed. Use the common full-measure intersection of the finitely many slot domains per cube.

Suppress group indices. Each representative y_i(z) differs from its slot centroid by <=h (the centroid lies in the convex hull of its diameter-h patch). Thus B_g(z)=sum_i beta_i y_i(z) differs from c_g by <=h. For any marker x=(z,m_C(z)+s), |x-B_g(z)|<=(sqrt(n)+3)h=:C_n h. Choose theta=4 C_n h/d<1/2. Peel the weights w_i=(1-theta)beta_i, leaving the positive final residual fraction theta and its position
    Z=(x-sum_i w_i y_i(z))/theta
     =x+((1-theta)/theta)(x-B_g(z)).
The displacement is <=d/4. Thus Z is interior, and every prefix residual
    R_k=(x-sum_{i<=k} w_i y_i(z))/P_k,
    P_k=1-sum_{i<=k}w_i>=theta,
is a convex combination of the interior Z (positive fraction theta/P_k) and unpeeled boundary points. Consequently it also lies strictly inside K. Peeling slot k splits R_{k-1} with fractions w_k/P_{k-1}, P_k/P_{k-1} into y_k and R_k. Zero slots use identity. At most n+1 such rounds are needed; every primary endpoint stops immediately.

The projected prefix maps F_k(z)=P_v R_k have inverse Lipschitz bound P_k. Indeed (4) gives
    (z-z').(F_k(z)-F_k(z')) >= |z-z'|^2/P_k,
hence |F_k(z)-F_k(z')|>=|z-z'|/P_k by Cauchy-Schwarz. This argument imposes no upper Lipschitz bound on the endpoint transports. Each F_k is Borel injective on its full-measure domain, with Borel image and inverse by the Lusin-Souslin theorem. Thus the current position determines z unambiguously within its marker state.

All groups can be processed simultaneously, with no tag information. For two distinct markers at any fixed prefix k, the equality of their horizontal projections determines the second coordinate z' uniquely (if it exists) for a fixed first z, independently of all marker offsets. The vertical coincidence is then an affine equation in the independent offsets with nonzero coefficient 1/P_k for the first marker's offset. Fubini in z and the finite parameter product, then a finite union over ordered pairs and levels, shows that almost every fixed choice of offsets eliminates intersections up to incoming mass zero for each marker. Choose such parameters. The rule on each marker residual image minus its intersections with all other marker residual images is Borel, and the relevant inverse F_k determines the next endpoint and residual. Use identity elsewhere, and hold the boundary fixed. By induction the discarded intersections have incoming mass zero, and this single positional rule implements all groups exactly. All primary slot laws are therefore exactly (1-theta)nu_{gi}; their sum is (1-theta)nu_U.

Finally split every residual along its full v-parallel boundary chord in one common positional round. We bound its density, not merely its mass. Before this correction, the two marker horizontal densities in group g have total alpha_g p_C(z); the remaining fraction theta and inverse Lipschitz bound theta imply that their pushed projected marginal has density <=alpha_g M h theta^n. (A Lipschitz map with constant theta increases (n-1)-dimensional outer measure by at most theta^(n-1); apply this to the inverse.) Summing over groups inside a fixed cube incurs NO group factor, by sum alpha_g=1. The projected residual support lies within d/4 of that cube's horizontal projection. At any horizontal point u, at most
    (d/(2h)+3)^(n-1) (2D/h+2)
grid cubes can contribute (count the horizontal intervals meeting its d/4 neighborhood and the vertical intervals in the bounding box). For d/h>=6 and h<=D this is <=4D d^(n-1)/h^n. Thus the global residual projected density is bounded by
    E_corr <= 4 M D (4 C_n)^(n-1) theta.                 (5)
For a surface Borel set A, the total mass of a vertical chord's endpoints lying in A is at most the projected mass at horizontal coordinates in P_v A; projection does not increase Hausdorff (n-1)-measure. Hence the final correction boundary density is bounded by the SAME E_corr (no factor two is needed since endpoint weights sum to one).

Combining the exact primary law and (2),(5), we have
    nu' = (1-theta)nu_U + nu_shell' + nu_corr',
    0 <= nu_shell'+nu_corr' <= (E_shell+E_corr) sigma.
Consequently nu'<=nu+(E_shell+E_corr)sigma and
    ||nu'-nu||_TV <= 2[mu(K\U)+theta mu(U)].
Choose d down to zero and h/d down to zero to make both errors arbitrarily small. For example d proportional to a desired error and h proportional to its square with body/density-dependent constants suffices. For finite-cap nu this gives uniform cap L+epsilon and strong finite-Lp convergence. For singular nu the TV approximation still holds: the contamination is absolutely continuous and has vanishing cap. The joint source/terminal law converges weakly because each source-cube/target-patch pair receives exactly (1-theta) times its specified mass (regardless of the arbitrary vertical partition inside the cube); the pair diameter is O(h), and unmatched mass tends to zero. This also gives a quantitative bounded-Lipschitz test error O(h)mu(K)+2[mu(K\U)+theta mu(U)] for test functions bounded by one and Lipschitz one, with a dimensional constant in O(h).

The round count is one simultaneous shell/marker round, n+1 simultaneous prefix peeling rounds, and one final vertical round: n+3, independent of number of cubes, groups or patches.

## 5. Why exact first-boundary realization of singular laws is a separate issue

Even with tags, an interior point of a simplex cannot be transported to a law supported solely on its vertices by a finite binary tree that stops at first boundary contact: a deepest nonterminal positive-mass interior node would have two vertex leaves, whose segment lies in the boundary when n>=2. Its barycenter could not be interior. This shows why the general singular-target statement above is an approximation, rather than the finite exact representation by configurations with closed-body rules. For finite-cap optimal laws the tagged exact first-boundary theorem already holds, but general *untagged exact attainment* is still not established by our approximation.

## 6. Balanced logarithmic depth for uniform volume

Assume mu=1_K dx and nu<=L sigma. We now combine the configuration grouping and moment-balanced vertical partition with A5's almost-flat patches and the Critic's balanced branch construction. Choose boundary graph patches of diameter delta, graph Lipschitz slope <=kappa, covering all but a Borel S_0 of surface area <eta. Their existence is proved in A5's deterministic-approximation-agent5.md: at regular points all nearby support normals are close, yielding local low-slope graph charts, and finite small graph cubes cover all but arbitrary small surface mass. Choose delta small enough relative to h that maps from each horizontal source cube by affine similarity to the patch base followed by its graph map have Lipschitz <=1/4. Treat S_0 as a single omitted label when grouping configurations, without imposing its diameter.

The uniform vertical partition (3) gives each group's two marker projections uniform on the SAME horizontal cube with total density alpha_g h. For each primary slot (not omitted) use the Lipschitz patch map y_i(z) just described, independently of marker heights and weights. Its pushforward is normalized projected area on the designated patch; density relative to normalized surface area lies between 1/sqrt(1+kappa^2) and sqrt(1+kappa^2). Let b_g be the sum of omitted slot weights beta_i and q_g be their aggregate centroid (arbitrary in K if b_g=0). Then B_g=sum_primary beta_i y_i+b_g q_g differs from c_g by <=delta. Take theta=4C_n h/d<1/2 as before, and write
    w_i=(1-theta)beta_i, W=theta+(1-theta)b_g,
    A=1-W=sum_primary w_i,
    Z=(x-sum_primary w_i y_i)/W.
Z is a convex combination with weights theta/W and (1-theta)b_g/W of the interior point x+((1-theta)/theta)(x-B_g), within d/4 of x, and q_g. Thus dist(Z,S)>=theta d/(4W). This slack is valid even if q_g lies on the boundary. The exact first moment identity WZ+sum w_i y_i=x holds.

For A>0 let p_i=w_i/A. Build a balanced binary tree on the positive primary slots (at most n+1). For a nonempty group G of slots define p_G=sum_G p_i and Y_G=sum_G(p_i/p_G)y_i. Its physical state is
    X_G=WZ+A Y_G+e_G v.
Take e_root=0, so X_root=x. Split an internal G into G1,G2 of sizes differing by at most one; write lambda=p_G1/p_G, choose independent a_G in a sufficiently small open interval about zero, and set
    e_G1=e_G+(1-lambda)a_G,
    e_G2=e_G-lambda a_G.
Then X_G=lambda X_G1+(1-lambda)X_G2 exactly. Depth D0=ceil(log2(n+1)) suffices, holding shorter branches by identity. If |a_G|<theta d/[8(D0+1)], all states have |e_G|<theta d/8 and lie inside K by the slack W dist(Z,S)>=theta d/4. At leaf i, split X_i into y_i with fraction A and Z+e_i v/W with fraction W (the latter is interior). The leaves have masses p_i of their original marker; hence primary terminal weights are A p_i=w_i as required. If A=0, hold marker until final correction.

Each live group state's horizontal map is independent of heights and offsets:
    P_v X_G=z-sum w_i P_v y_i + A P_v Y_G.
The two perturbation Lipschitz bounds are each <=A/4, so it is expanding below by factor 1-A/2>=1/2 and has Borel inverse. Generic offsets separate all live states: for different original markers a fixed common horizontal point determines both coordinates and the vertical equation has nonzero coefficient of one marker height; for different branches of one marker the parameter a_G at their least common ancestor has coefficient difference +1 or -1. Fubini over the finite parameter space and pairs at each depth gives incoming-null intersections. Holding short branches causes no problem, as ancestor offsets are inherited. As in Section 4, deleting intersections from their Borel state images implements a genuinely positional rule, with no labels. This is the Critic's balanced construction, now applied to groups of at most n+1 slots, not the entire patch list.

The final residual horizontal map for every leaf is P_v Z; since the total residual mass from the marker is W times its incoming mass, no leaf-count factor occurs. Its lower Lipschitz bound is (1-A/4)/W>=3/(4W), by the prefix-map argument with small Lipschitz endpoint maps. Thus the projected residual density from both markers of group g in C is <=(4/3)^(n-1) alpha_g h W_g^n. Sum over all C,g and use W_g^n<=2^(n-1)(theta^n+b_g) and
    sum_{C,g} m_g b_g <= nu(S_0) <= L eta.
As m_g=alpha_g h^n, this gives the uniform bound
    E_corr <= const_n h^{-(n-1)} (|K| theta^n + L eta)
           <= const_n (|K| h/d^n + L eta/h^{n-1}).        (6)
The final vertical chord rule does not increase this cap. Equation (6) is the A5 correction estimate with NO group factor, thanks to (3). Shell cap is (2) with M=1. Primary mass to each patch is exactly (1-theta)nu_U(patch), times the normalized projected-area law. Its total density is bounded by sqrt(1+kappa^2)L. Hence choose d,kappa small, h sufficiently small relative to d^n, then eta small relative to h^(n-1), finally choose delta<=h with the requisite map Lipschitz constants. Total cap is at most L+epsilon. Omitted mass, shell mass, theta mass and graph distortion all vanish. Patch averages of the target density converge in L1 as diameters tend to zero by approximating it by continuous functions, and uniform cap bounds imply strong convergence in every finite Lp. Joint cell-pair masses match up to the vanishing omissions and reserved mass, giving weak joint convergence.

There is one simultaneous preliminary shell/marker round, D0 balanced branch rounds, one primary leaf-deposit round, and one universal vertical correction round, proving (1). In particular the dimension-only approximation obstruction identified by the Critic is removed. The number of groups can grow very rapidly as tolerance decreases; the theorem bounds synchronous depth, not the combinatorial description size or computational complexity of the measurable maps.

## 7. Verification, scope and next question

A20's finite configurations, A5's geometric marker construction, and the Critic's balanced residual tree are explicitly credited. The new mechanism is the configuration-wise grouping with exact mass/first-moment partition of every source vertical fiber, preventing any group-count factor in the density estimate; antimonotone projected transports and local overlap yield exact proportional primary laws for arbitrary bounded sources in n+3 rounds. The proof uses standard Brenier transport in dimension n-1 (from an absolutely continuous law, arbitrary compact target), measurable selection, quantiles and Lipschitz Hausdorff-measure bounds. It does not assume smooth K or smooth densities. No computation is a proof premise.

[Lean rational algebra core](../sims/BoundedRoundsAgent60.lean), Lean 4.36.0-rc2: nine named declarations kernel PASS, with only propext, Classical.choice, Quot.sound. These check the symmetric vertical moment partition, marker mass identities, residual barycenter and antimonotone projected expansion scalar inequality, balanced branch conservation and group-density accounting. They do NOT formalize the continuous transport, disintegration, Fubini, Borel inverse or geometric density bounds. Independent review and external priority pending; no additional original count. The exact same theorem for finite-cap uniform volume is a direct strengthening of the original §47 value solution, not a different formulation or a second counted problem. General exact untagged attainment and optimal minimum depth remain important open companion questions.
