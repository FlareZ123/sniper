# Deterministic midpoint transport on all simplices and simultaneous affine purification

Agent33, 6 December 2026. **Author-level new companion theorems; independent review and external priority pending.** Distinct from the earlier rotational and product midpoint results, and from the existing unequal-weight simplex constructions. No new original-solution count.

## 1. Statements

Let K be an n-simplex, n>=2, with m=n+1 facets F_i, areas A_i, volume V, normalized volume mu, and normalized facet-area probability sigma_i on F_i. Put nu=(1/m) sum_i sigma_i (equal-facet cone measure from the centroid).

**Theorem A.** There are Borel maps Y+,Y- from K to its boundary, defined mu-almost everywhere, with
    (Y+ + Y-)/2=x,   (Y+)_#mu=(Y-)_#mu=nu.
The rule is one deterministic untagged equal-weight first-hit split. Consequently every equiareal simplex in every dimension >=2 attains the exact unrestricted flat cap V/P in ONE equal-weight round, with each endpoint separately normalized surface area. For arbitrary simplices this gives a cap V/(m min_i A_i). In contrast to variable-weight anchor splitting, the endpoint probabilities are exactly 1/2 everywhere.

**Theorem B (simultaneous finite-affine purification, rational weights).** Let mu be a finite absolutely continuous measure on R^d (d>=1). There are finitely or countably many actions a, with measurable eligibility sets E_a and measurable randomized probabilities f_a>=0, supported on E_a and summing to one mu-a.e. Each action has a finite list of constraints (L_{a,j}, w_{a,j}), where L is affine with rank strictly below d, and w is bounded on E_a and agrees there almost everywhere with a rational function of the Euclidean coordinates, with denominator nonzero almost everywhere. Then a Borel partition C_a of the source, modulo null sets, with C_a contained in E_a modulo null sets, can be chosen so that for EVERY action and constraint
    (L_{a,j})_#(1_{C_a} w_{a,j} mu)=(L_{a,j})_#(f_a w_{a,j} mu).
Also mu(C_a)=int f_a dmu. Signed rational weights are permitted. In particular any countable tagged split into affine rank-deficient boundary maps with rational positional weights can be made deterministic, preserving each action's weighted endpoint laws exactly. The resulting rule need not be continuous or a finite polygonal partition.

**Theorem C (fixed weight pointwise obstruction).** Let K be any full-dimensional compact convex body in dimension n>=2, and p+q=1, p>=q>0. The interior points that cannot be a p,q combination of two boundary points are precisely
    D={x : x-qK is contained in int(pK)}.
This is an open convex set (possibly empty). For centrally symmetric K centered at 0, D=(p-q) int K when p>q, and is empty when p=q. In particular no unequal position-independent weight can split all of uniform volume of ANY centrally symmetric body directly onto its boundary, even with arbitrary randomized choice of the endpoints. The exact impossible source fraction is (p-q)^n. For an n-simplex, D={x: every barycentric coordinate x_i>q}, so its volume fraction is (max(0,1-mq))^n. Every interior point has some such split iff p/q<=s(K), the Minkowski asymmetry (infimum over c of s for -(K-c) contained in s(K-c)). This is pointwise feasibility, not a prescribed marginal result.

## 2. Purification with several different projections

The pivotal point is that the source is Lebesgue-AC and each individual map loses a direction. The joint map of all endpoint maps need not lose any direction; in a midpoint split it determines x. A finite-dimensional vector-measure theorem by itself does not preserve the whole endpoint distributions.

First prove a local annihilator claim. For any bounded measurable set E of positive Lebesgue measure and a finite list of affine rank-deficient maps L_j, choose nonzero vectors h_j in the linear kernels, with arbitrarily small lengths. For an integer N>=1 put
    F= intersection over 0<=k_j<=N of (E - sum_j k_j h_j).
For sufficiently small h_j this has positive measure: the number of translates is finite, and the L1 translation continuity of 1_E gives an arbitrarily small loss compared with E. Set T_h g(x)=g(x-h) and
    H= product_j (I-T_{h_j})^N 1_F.
The product of commuting differences is bounded, integrable, supported in E modulo null sets, and nonzero. Indeed I-T_h is injective on L1(R^d) for h!=0: an integrable function invariant under a nonzero translation is zero, by decomposing into translates of a fundamental slab. Hence any finite product of these operators is injective.

For any polynomial P of degree <N and bounded Borel test phi, 
    int phi(L_j(x)) P(x) H(x) dx=0.
To see this, move the j-th difference factors to the test by change of variables. L_j(x+h_j)=L_j(x), and an N-th finite difference of P along h_j vanishes identically. All integrals are finite because every term has bounded support. This annihilator works on arbitrary measurable E, even when E has empty interior. Constant maps can be included to annihilate total mass.

Now write dmu=rho dx. In the product of the weak-* unit balls of L-infinity(mu), take the compact convex feasible set of sequences g_a with 0<=g_a<=1, g_a=0 off E_a, each finite initial sum <=1, the given action masses, and all the displayed weighted pushforward equalities with g_a in place of f_a. Every constraint is weak-* closed by testing against bounded Borel functions (w is bounded on the eligible set, hence integrable). The original f is feasible. By the prescribed action masses and monotone convergence every feasible sequence sums to one a.e. Krein-Milman gives an extreme point.

If it is not a partition, some two distinct actions a,b have g_a,g_b>=epsilon on a set of positive mu-measure. Restrict this set to a bounded measurable E with rho>=delta>0 and all the finitely many relevant rational denominators nonzero; such a subset still has positive Lebesgue measure. Include constant maps and weight one for the action-mass constraints. Let Q be the product of all the relevant denominators. For every constraint, Q w is a polynomial on E. Choose N greater than all their degrees, form H using the kernels of all the relevant maps as in the local claim, and put
    u=Q H/rho on E,  u=0 off E.
This is a nonzero bounded measurable perturbation, since Q is bounded and nonzero on E, rho>=delta and H!=0. The local claim shows that adding u to g_a or g_b changes none of their weighted pushforwards or masses. After scaling so ||u||_infty<epsilon, the two distinct feasible sequences obtained by transferring +u or -u between g_a,g_b contradict extremality. Thus an extreme point consists of indicators; standard Borel representatives, removal of null overlaps and arbitrary choices on exceptional null points give the desired partition.

This also applies to countably many actions with finitely many maps per action because the perturbation uses only two actions and compactness is a product compactness argument. It does NOT give purification of arbitrary injective maps or arbitrary measurable weights. For example, if one map is the identity, its full pushforward fixes g_a pointwise and usually cannot be purified. As a useful corollary, for any polytope and countably many fixed chord directions, split each action into finitely many regions according to the two hit facets. Each endpoint is affine and rank-deficient there, and its barycentric split weight is a ratio of affine distances (denominator positive in the interior). Thus any mixture of those prescribed chord directions can be purified exactly, even with position-dependent direction probabilities and arbitrary AC source.

## 3. Triangle midpoint plan

Use normalized barycentric coordinates (a,b,c)>0, a+b+c=1. For a pair of distinct facet labels i,j with x_i,x_j<=1/2, let k be the remaining label. The unique midpoint pair on these two facets is
    y_i=0, y_j=2x_j, y_k=1-2x_j;
    z_i=2x_i, z_j=0, z_k=1-2x_i.
It is feasible precisely under those two inequalities. All coordinates are nonnegative, the endpoint sums are one, and their sum is 2x coordinatewise. The pair is unique because the other endpoint's missing coordinate forces the doubled corresponding coordinate. For almost every x, both endpoints lie in the relative interiors of their respective facets.

Uniform area partitions into three corner triangles x_i>1/2, each mass 1/4, and one medial triangle with all x_i<1/2, also mass 1/4. In a corner only the two other labels can be chosen. On the medial triangle choose the three possible unordered label pairs with equal probability 1/3. In every case randomize orientation with probability 1/2 each (only an intermediate tagged construction). We show that both labeled endpoints are uniform equal-facet measure.

Fix facet i, let j,k be the other two labels, and use coordinate t=y_j in [0,1] along facet i. On corner j (where x_j>1/2), the endpoint on facet i has t=1-2x_k. The two small barycentric coordinates, doubled, are uniform in a standard triangle; their one-coordinate density is 2(1-u). Thus this corner contributes weighted density (1/4)*t relative to uniform facet coordinate dt (corner mass 1/4 times endpoint weight 1/2 times density 2t). Corner k analogously contributes (1/4)*(1-t). The combined mandatory density on every facet is 1/4.

On the medial triangle use x'_l=1-2x_l, uniform on a standard triangle. For the pair (i,j), t=2x_j=1-x'_j has density 2t. For the pair (i,k), t=1-2x_k=x'_k has density 2(1-t). Their mass per endpoint is (1/4)*(1/3)*(1/2), giving combined density 1/12. Total density on facet i is 1/3, as claimed. The orientation symmetry makes this the marginal of each labeled endpoint, not merely their average.

The plan has only finitely many affine actions, each endpoint map rank one on the two-dimensional source. Theorem B with weights one for the two separate labeled marginals gives a deterministic equal-weight pair with precisely these marginal laws. There is no independent random label left.

## 4. Lift to every simplex by a uniformly chosen triple

Work on the standard simplex Delta_{m-1}, with normalized uniform affine volume; an affine bijection transfers normalized volume and each normalized facet measure to those of K. Choose a 3-subset T of the m coordinates uniformly, independently in the intermediate tagged construction. Put S_T=sum_{i in T} x_i. Hold all coordinates outside T fixed, and on the normalized triple x_i/S_T use the triangle plan. Scale its outputs by S_T. The barycenter remains x, both endpoints lie on the true simplex boundary, and each map on the full source for a specified ordered pair (i,j) within T is AFFINE: replace the entries in T by 0,2x_j,S_T-2x_j for the plus endpoint and 2x_i,0,S_T-2x_i for the minus endpoint; leave all other entries unchanged. The eligibility region is defined by the corresponding corner or medial conditions after multiplying by S_T. Each endpoint has rank at most m-2 on the (m-1)-dimensional source.

For the exact marginal, group the barycentric coordinates as the triple T and the m-3 singletons. Under uniform volume the group-sum vector (S_T,(x_l)_{l notin T}) has Dirichlet parameters (3,1,...,1), and the conditional normalized triple is uniform on a triangle, independent of the group-sum vector. These facts follow directly by the scaling Jacobian S_T^2 on the two free triple coordinates. Under normalized uniform facet measure sigma_i for i in T, the same grouped coordinates have Dirichlet parameters (2,1,...,1), with conditional normalized surviving two coordinates uniform on an interval; Jacobian S_T. The first grouped distribution is absolutely continuous relative to the second with ratio ((m-1)/2) S_T: normalization follows either by beta integrals or because the second has E[S_T]=2/(m-1). This also holds for m=3, where both group-sum laws are the atom at S_T=1 and the ratio is one.

For a fixed triple T, by the triangle result each labeled endpoint has probability 1/3 on each i in T, conditional on the grouped coordinates, with the normalized surviving two entries uniform. Therefore the output on facet i, relative to sigma_i, has density
    (m-1)/6 * S_T(y)       if i in T,
    0                     if i notin T.
On facet i, y_i=0. Summing over uniform triples,
    sum_{T contains i} S_T(y) = (m-2) sum_{j!=i} y_j = m-2.
Consequently the density for either endpoint on facet i is
    (m-1)(m-2) / (6 binom(m,3)) = 1/m.
This proves the claimed marginal for the tagged construction in every dimension.

Apply Theorem B to the finitely many affine actions (including orientation, corner/medial eligibility and triple choice) with both labeled maps separately constrained and weight one. Its hypotheses hold on the affine source hyperplane using any Euclidean coordinates there. The deterministic pair still has exactly the two marginal laws and midpoint property. All claims hold mu-a.e.; exceptional null points can be assigned any symmetric boundary chord in n>=2 (existence proved in Section 6). No positive mass is sent to a ridge. Multiply the probability law by V to get physical density V/(m A_i) on each facet. If the areas are all equal this is V/P and total mass proves optimality.

## 5. More general explicit caps and sharp thin triangles

The same construction works for any fixed probability distribution q_T on triples. Its labeled marginal density on facet i relative to sigma_i is the linear function
    f_i(y)=(m-1)/6 * sum_{j!=i} y_j L_ij,
    L_ij=sum_{T contains i,j} q_T.
The essential maximum is (m-1)/6 * max_{j!=i} L_ij (by continuity and approach to vertices within facet). Hence a finite LP gives a certified one-round equal-weight cap upper bound:
    minimize (V(m-1)/6) M,
    q_T>=0, sum q_T=1,
    L_ij <= M min(A_i,A_j) for every unordered pair i,j.
Every feasible LP point gives an exactly attained cap bound via Theorem B; this is not asserted to optimize all midpoint rules.

Example: m>=4, one smaller area a and m-1 equal larger areas B>=a. By symmetrization the LP can be optimized with total triple weight t on triples containing the small facet, uniform within each of the two triple types. Then small-large load 2t/(m-1), large-large load (6-4t)/((m-1)(m-2)). The LP minimum balances t/(3a)=(3-2t)/(3B(m-2)), at t=3a/(B(m-2)+2a)<=3/m. This yields cap V/[B(m-2)+2a]. This is exact within this triple-constant class, not a claim about unrestricted capacity.

For a triangle with smallest side length a and the two other lengths b,c, every equal-weight boundary split must use the forced pair in each corner, so its physical density on each side is at least V/(4 times side length), even with tags. This follows from the uniqueness of the pair and the mandatory corner density computed above. Every side has output mass between 1/4 and 3/8 of total mass, since the medial triangle has mass 1/4 and each side can receive at most one half of that mass. In particular a universal midpoint-cap lower bound is
    max(V/P, V/(4a), max_i 5V/[8(P-A_i)]).
If a<=min(b,c)/2, choose the pair of the two larger sides at every medial point, and the forced pairs elsewhere. The smallest side has physical density V/(4a); the other sides have normalized-facet density at most 1/2 (mandatory 1/4 plus at most 1/4 from the medial triangle), so their physical densities are <=V/(2 min(b,c))<=V/(4a). Thus the sharp one-round midpoint cap is V/(4a) in this entire thin-side regime. This is attained by a piecewise affine deterministic rule directly, no purification needed (orientation arbitrary since only the average is asserted). Equilateral triangles have sharp cap V/P by Theorem A. The full intermediate non-equilateral triangle midpoint cap remains unresolved.

## 6. Fixed unequal weights: exact forbidden interior

For x in int K, the two bodies pK and x-qK share the interior point px, since px=x-qx. The existence of the desired two boundary endpoints is exactly intersection of their boundaries. Radial distances from the common interior point are continuous positive functions on the connected sphere S^{n-1}, n>=2. If the boundaries are disjoint, their radial distances never agree and their difference has constant strict sign. Thus one body is strictly inside the other. Volume comparison p^n V>=q^n V rules out pK strictly inside x-qK, proving Theorem C's characterization. In particular equal weights always allow a pointwise chord, but not necessarily a particular endpoint law. Dimension one is exceptional because its direction sphere is disconnected.

The set D is open (compact inclusion in an open set has positive distance to the complement) and convex by convexity of int(pK); it is contained in int K because x=p y+q z for any z in K and some y in int K. For a centrally symmetric body centered at zero with gauge norm ||.||_K, containment is equivalent to ||x||_K+q<p. The upper bound follows from the triangle inequality and equality of the maximum over z in K follows by choosing a radial boundary point opposite to x. At x=0 the same formula holds. Hence D is the stated centered open homothetic copy if p>q, empty otherwise.

For arbitrary K, write x-qK=p x-q(K-x) and pK=p x+p(K-x). Strict containment is equivalent to -(K-x) strictly contained in (p/q)(K-x), and for x in int K this is equivalent by compactness to asymmetry at center x strictly less than p/q. Therefore D is nonempty iff p/q>s(K); a nonempty D has positive volume, so exactly the same criterion governs pointwise feasibility almost everywhere under uniform volume. For a simplex the barycentric coordinates of (x-qz)/p are (x_i-q z_i)/p; strict positivity for every z is equivalent to all x_i>q. This region, when mq<1, is a homothetic simplex of linear ratio 1-mq and volume fraction (1-mq)^n. If mq>=1 it is empty. This also rederives the simplex asymmetry n.

## 7. Evidence, literature and limitations

[Lean scalar companion](../sims/SimplexMidpointAgent33.lean), Lean 4.36.0-rc2: six declarations kernel PASS, only propext, Classical.choice, Quot.sound. It checks scaled integer barycentric endpoint identities, corner/medial eligibility, density-sum and triple normalization algebra, and the scalar fixed-weight gap. It does NOT formalize the functional analysis, Dirichlet marginal computation, or convex geometric argument.

The equal-facet convex-order inequality for simplices is prior art (e.g. Guessab's simplex Hermite-Hadamard characterization, and Nowicka and Witkowski, arXiv:1509.02569, refining averages over faces). The new claim is a deterministic one-step *equal-weight* realization with both individual endpoint laws fixed. The finite-direction annihilator mechanism is related to classical finite-view tomography null spaces, and finite-dimensional randomized-action purification is classical Dvoretzky-Wald-Wolfowitz; we do not claim these standard mechanisms as novel. Bounded searches 2026-12-06 on simplex midpoint martingale boundary transport and simultaneous conditional purification identified these related works but no exact statement of the construction and rational-weight measurable-support extension. This is not exhaustive priority evidence. Independent review should reconstruct the exact facet marginal normalization and the measurable-support annihilator, not merely the elementary barycenter.

Remaining: exact intermediate triangle midpoint cap, extension to arbitrary polytopes whose optimal martingale coupling is not a mixture of a countable set of affine boundary actions, and unrestricted all-dimensional exact finite-round attainment. The already reviewed original Section 47 constructive value and scope/priority gate remain unchanged.
