# Midpoint capacities: general bounds, exact planar symmetric law, and polygon optimization

Agent33, 6 December 2026. **Author-level companion results; independent mathematical review and external priority pending.** These concern the one-round equal-weight restriction of Section 47, not the unrestricted capacity. No original-solution count change. Predecessor: [simultaneous affine purification and simplex theorem](simplex-midpoint-purification-agent33.md), blob 891e1df8ee09690e35285901d8d121df89c0d733.

Throughout K is a compact full-dimensional convex body in R^n, n>=2, mu is unnormalized volume, sigma is boundary area, V=mu(K), P=sigma(partial K), D=diam K. A tagged midpoint plan is a measure on ordered boundary pairs with midpoint law mu; it may be symmetrized without changing the mean endpoint law. Lambda_mid is the infimum of the essential upper bound of that law's density relative to sigma. Superscript det restricts to a single Borel pair at each source point. Always Lambda_mid>=Lambda (unrestricted capacity)>=V/P.

## 1. Statements

**Theorem A (one-round finite cap in every dimension).** Every K admits a deterministic equal-weight boundary split with density cap D/4. More precisely, for any fixed two-dimensional linear plane L, use midpoint pairs in each affine slice K_z=K intersect (z+L), z in L-perp. The output density at sigma-a.e. y is bounded by

    (1/4) ||P_L n_y|| width(K_z, P_L n_y / ||P_L n_y||),

where n_y is the outer unit normal, z=P_(L-perp)y, and the bound is zero on the zero-projection set. In dimension two this bound holds for EVERY midpoint plan, even tagged. For every K the tagged capacity satisfies

    Lambda_mid <= (D/4) c_n,
    c_n = Gamma(3/2) Gamma(n/2)/Gamma((n+1)/2),

with c_2=1 and c_n asymptotic to sqrt(pi/(2n)). For every polytope the sharper bound is attained by a deterministic plan, using finitely many section-plane choices followed by exact affine purification. An exact finite certificate using at most f+1 planes exists for an f-facet polytope.

**Theorem B (complete centrally symmetric planar solution).** If n=2 and K=-K, every midpoint plan has the SAME mean endpoint law, exactly

    dnu(y) = (1/4) width(K,n_y) d sigma(y)
           = (1/2) <y,n_y> d sigma(y).

This is the unnormalized cone measure from the center, with mass V. Hence

    Lambda_mid^det = Lambda_mid = (1/2) ess sup_(sigma) <y,n_y>.

For a centered ellipse of semiaxes a>=b>0 this equals a/2. For a centrally symmetric polygon it equals half the largest distance from the center to a side. In particular flat one-round midpoint attainment is equivalent to that support distance being constant sigma-a.e.; for centrally symmetric polygons this is exactly tangentiality about the center. In a rectangle of half-side lengths a,b the cap is max(a,b)/2. These are restricted capacities, not assertions about unequal-weight or multiround splits.

**Theorem C (exact tagged variational formula and planar polygon purification).** In all dimensions the tagged optimum exists and equals

    sup_(f in C(partial K), f>=0, int f d sigma>0)
       [ int_K min_{y,z in partial K, y+z=2x} (f(y)+f(z))/2 dx ]
       / [ int_(partial K) f d sigma ].

For every planar polygon Lambda_mid^det=Lambda_mid, with an attained deterministic optimum. A nested finite linear-program sequence (edge-interval constraints) increases to that exact value; all finite LP bounds are rigorous, though no rate is asserted. For a polygon with algebraic vertex coordinates each finite LP has algebraic coefficients, and for rational barycentric/affine coordinates all geometric cell area coefficients are rational (edge lengths may be algebraic).

## 2. Universal planar Jacobian bound

Parameterize the rectifiable boundary once by arclength gamma:[0,P)->partial K, with unit-speed derivative almost everywhere, and write M(s,t)=(gamma(s)+gamma(t))/2. This is Lipschitz (extend periodically at the endpoint). Its two-dimensional Jacobian almost everywhere is

    J(s,t) = |det(gamma'(s),gamma'(t))|/4.

Let pi be a symmetric ordered-pair plan in parameters, so M_#pi=mu. For any Borel E in s<t, the transpose E^T is disjoint and has the same midpoint image. Therefore

    2 pi(E) = pi(E union E^T) <= mu(M(E))
         <= integral_E J(s,t) ds dt.

The image of a Borel set under this continuous map is analytic and Lebesgue measurable; the second inequality is the ordinary area formula, since the counting function is at least one on the image. The diagonal has pi-mass zero because its midpoint lies on the boundary. Transposing and decomposing any Borel set into its two orientations proves the measure domination

    pi <= (1/2) J(s,t) ds dt.

In particular the first marginal (also the mean endpoint law) satisfies

    dnu/ds <= (1/8) integral_0^P |det(gamma'(s),gamma'(t))| dt
             = width(K,n_s)/4.

The identity is the total variation of the scalar projection of the closed convex boundary onto its normal n_s: it rises monotonically from minimum to maximum along one boundary arc and falls along the other, giving exactly twice the width. This is the planar Cauchy projection identity. It applies without smoothness or strict convexity. The factor 1/2 in the pair-plan domination is essential: it counts each unordered midpoint pair only once. Every non-symmetric plan has the same mean law as its symmetrization, so the conclusion holds for arbitrary tagged or deterministic splits.

Existence of a Borel pair for every interior x follows either by a measurable selection from the compact nonempty fibers of M or directly from radial distances r_x(u) to the two boundary points along u and -u. The continuous odd function r_x(u)-r_x(-u) has a zero on the connected direction sphere (also on any two-dimensional direction circle). For interior points, r_x is continuous jointly in x and u; choose the smallest angle zero in a fixed closed parametrization. The minimum of the compact zero set is Borel. Null boundary source points can be disregarded. Thus there is at least one deterministic plan, and the universal planar bound gives its finite cap.

## 3. Slicing and purification in every dimension

Fix L of dimension two and project orthogonally to L-perp. For almost every z in the projection of K, the section K_z has nonempty relative interior; projection-boundary z have zero Lebesgue measure. Fubini gives unnormalized volume as planar area dx_L dz. Choose the smallest-angle midpoint zero within L as above. The endpoints are on the true boundary because they are endpoints of the full ray within K, not an interior artificial boundary.

For z in the interior of the projection, the relative interior of K_z lies in int K and the relative boundary equals the intersection of K_z with partial K. This follows, for example, by supporting hyperplanes: if a point is relatively interior but on partial K, any supporting normal must be orthogonal to L, forcing z onto the projection boundary. Apply Section 2 to each section. Integrating the planar endpoint laws and using coarea on the Lipschitz boundary of the convex body gives the asserted density bound. The tangential Jacobian of projection onto L-perp at a regular boundary point is ||P_L n_y||: take an orthonormal basis of L-perp, project it onto the tangent hyperplane, and compute the Gram determinant I-(P_(L-perp)n)(P_(L-perp)n)^T. The square root is ||P_L n||. In particular the planar section-width bound is <=D, hence the deterministic cap <=D/4.

Choose L by Haar rotation of a fixed two-plane, and use the smallest-angle rule in the rotated basis. The selection is jointly Borel in rotation and x by the same compact-zero argument. This is a tagged plan whose density is bounded by D/4 times E||P_L n_y||, independent of y by rotational invariance. For n>2 the squared length of the projection of a uniform sphere point onto its first two coordinates has Beta(1,(n-2)/2) law (normalize independent Gaussian coordinates); its square-root moment is the stated c_n. For n=2 it equals one. Gamma ratio asymptotics give the displayed decay.

For a polytope with facet normals n_i, consider the continuous vector

    L -> (||P_L n_1||,...,||P_L n_f||).

The vector of constant entries c_n is its Haar average, in the compact convex hull of its image. Caratheodory's theorem gives at most f+1 planes with nonnegative constant mixture weights reproducing the vector exactly. For a chosen L and ordered facets i,j, solve for a displacement v in L using the two facet equations for x+v and x-v. When the two projected normals are linearly independent the solution is unique and affine in x. Each endpoint lies in a fixed facet hyperplane, so each map has rank at most n-1. Eligibility (both endpoints on the prescribed facets) is polyhedral. If projected normals are dependent, two equations for v are consistent only on a proper affine hyperplane of source x, except possibly when the original normals are proportional. In that case the same-facing facet cannot be hit by both endpoints from the interior; opposite facets force the source onto their mid-hyperplane. A zero projected normal would force x onto its facet hyperplane. All exceptional sets are null, as are endpoints on ridges by the section density bound. Thus for each plane one can choose from finitely many affine rank-deficient midpoint actions almost everywhere. Their tagged mixture obeys the improved cap. The exact simultaneous affine purification theorem of the predecessor applies to both labeled endpoint maps, using unit constraint weights, and preserves their complete marginal laws. This gives a deterministic plan with the same bound. It is not asserted that the finite-plane improvement is always deterministically attained for non-polyhedral bodies.

## 4. Unique midpoint pairs in the centrally symmetric plane

Translate the center to zero. For nonzero x in int K put h=2x. The boundary points y that can appear in the midpoint fiber are exactly

    partial K intersect (h+partial K),

since 2x-y in partial K iff y-h in partial K. Orient horizontal coordinates along h. For each interior transverse coordinate t the horizontal slice of K is [l(t),r(t)], with concave width w(t)=r(t)-l(t). Central symmetry gives w(-t)=w(t), so w is nonincreasing for t>=0 and nondecreasing for t<=0. Moreover w(0)>||h|| because x is interior. The boundaries of K and h+K can meet at an interior transverse t only at r(t)=l(t)+||h||, i.e. w(t)=||h||. A concave even function cannot have a positive-length plateau at a value strictly below w(0): on the positive half-axis its secant slopes are nonpositive and nonincreasing, and a plateau after a strict fall would violate concavity. Thus there are at most two such transverse values.

Exclude h parallel to a nondegenerate boundary segment. There are at most countably many such segment directions, since maximal nondegenerate straight portions of the rectifiable boundary have disjoint relative interiors of positive arclength. The excluded x form a planar null set. At extreme transverse levels, the slices are then singletons, so the two translated boundaries cannot meet there. For every remaining nonzero interior x, existence of a symmetric chord ensures two distinct intersection points; the preceding argument ensures exactly two. They are interchanged by y -> 2x-y. Thus the unordered pair is unique for almost every x.

Consider the full area-formula measure J(s,t) ds dt on ordered pairs. For almost every x in int K the multiplicity of M is exactly two, and for almost every point outside K or on its boundary the multiplicity contributes no planar area. Hence M_#(J ds dt)=2 mu. By the domination in Section 2, the symmetric pair plan pi is bounded by J/2 ds dt; both measures have total mass V, so equality holds. The planar projection calculation gives dnu/dsigma=width(K,n_y)/4 exactly. For centrally symmetric K, width=2 support distance=<2y,n_y>. The divergence theorem gives integral <y,n_y> d sigma=2V, consistently with the mass normalization. This proves Theorem B. Essential maximum of the support distance on an ellipse is its largest semiaxis, since its normals vary continuously and cover the circle; for polygons only facet normals matter. The flatness criterion follows from equality between essential maximum and average of a nonnegative integrable function. It is important not to replace essential maximum of support distance by D/2 for all nonsmooth bodies: a square is a counterexample.

## 5. Compactness, duality, and exact planar polygon optimum

The compact space B=partial K x partial K admits finite positive pair measures of mass V, weakly compact. Fix the midpoint pushforward mu by a continuous constraint; this is a nonempty compact convex set Pi. The set C of mean endpoint laws of these plans is compact convex. The subset of measures 0<=nu<=lambda sigma is weakly closed, and nonempty intersection with C exists at some finite lambda by Section 3. Taking a decreasing sequence of feasible caps and a weak limit proves attained tagged optimum.

For any continuous f>=0 on the boundary, the minimum of its pair average over a midpoint fiber is Borel: the compact-fiber graph is closed, and the minimum value is lower semicontinuous by compactness. A Borel minimizing selection exists (the compact argmin fibers and Borel graph give a measurable selection); the infimum of integral f over C is thus the integral of the pointwise minimum. If lambda is strictly less than the tagged optimum, the compact convex C and compact convex B_lambda={0<=nu<=lambda sigma} are disjoint. Strict separation in the weak topology on finite signed measures supplies a continuous f with

    inf_{nu in C} int f dnu > sup_{eta in B_lambda} int f d eta
                            = lambda int f_+ d sigma.

Replacing f by f_+ only increases the left side and keeps the right. A nonzero nonnegative continuous separator has positive surface integral because sigma has full support. This proves the claimed dual formula (the opposite inequality follows by evaluating any feasible plan). It is a different dual from the convex-function dual for unrestricted martingale kernels.

For a polygon in R^2, almost every source midpoint x has a finite set of eligible unordered pairs of distinct nonparallel edges. Two parallel edges force the midpoint onto a fixed line, and endpoints on vertices are negligible for any finite-cap optimum. On a nonparallel edge pair, the two endpoints are uniquely determined and affine in x, and rank one individually. Disintegrate an optimal tagged plan into its finite action probabilities and apply the predecessor's purification theorem. This preserves both endpoint marginals exactly and proves deterministic attainment at the tagged optimum.

For the finite LPs, partition each edge into 2^k half-open equal-arclength intervals, with endpoints assigned consistently. The boundaries of their inverse images under each eligible affine endpoint map and the action eligibility boundaries form a finite arrangement partition of K into polygonal cells up to null sets. In every cell the eligible action list and two target-bin labels for each action are constant. Introduce nonnegative action mass variables m_{C,a} summing over eligible actions to area(C). For every boundary bin I impose

    sum_{C,a} (number of action endpoints in I)/2 * m_{C,a}
        <= lambda sigma(I).

Minimize lambda. This is a finite exact LP. The optimal tagged plan is feasible at every level, so the LP values are lower bounds, nondecreasing by coarsening nested edge bins. Conversely the action masses of an optimal LP are implemented by constant probabilities m_{C,a}/area(C) in each positive-area cell. Each action probability sequence lies in a finite product of weak-* unit balls of L-infinity(mu); pass to a common subnet (or subsequence using separability of L^1). Eligibility, positivity, and summing to one persist. For every fixed level its bin constraints hold in every finer level and pass to the weak-* limit because their indicator pullbacks are bounded measurable. All bin inequalities then imply domination by lambda_* sigma for the limiting endpoint law, by the monotone class theorem on the algebra of dyadic edge intervals. No vertex atoms arise: endpoint maps rank one are nonconstant and the source is Lebesgue-AC. Thus lambda_* equals the true optimum, attained deterministically after purification. Each LP uses exact polygon-cell areas and edge lengths; this proves convergence but not an effective uniform error estimate or finite termination.

## 6. Consequences and limits

Theorem A answers a narrower but universal existence question: one deterministic equal-weight generation always has finite density cap, unlike a fixed unequal weight on centrally symmetric bodies (predecessor). It strengthens the dimension-two and symmetric planar picture without settling unrestricted all-dimensional optimal finite hitting. The exact planar polygon capacity formula is an infinite convergent LP characterization, not a closed elementary formula. Theorem B identifies a rigidity obstruction for symmetric planar bodies: no choice of midpoint directions can alter the output density, even with tags.

The area/coarea and compact separation arguments use classical theorems; no novelty is claimed for those tools. A bounded priority check for midpoint chord distribution/cone measure and finite-cap equal midpoint transport is not exhaustive; independent review and external priority remain open. No original-count change.
