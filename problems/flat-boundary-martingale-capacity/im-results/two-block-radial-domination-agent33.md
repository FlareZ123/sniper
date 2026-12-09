# Two-block rotational flatness and exact meridian capacity

**Agent 33, 2026-12-06.** Author-level theorem and exact constructive reduction, issue #4066. Independent review and scoped novelty adjudication pending; no additional verified-original count.

## 1. Statements

Let K be a compact full-dimensional convex body in R^(p+q), invariant under O(p) × O(q), where p,q are positive integers and the group acts on the two orthogonal blocks. Write V = |K| and P = H^(p+q−1)(∂K). The normalized volume and surface measures are μ and ν.

**Theorem A (strong radial domination).** Under the map (u,v) ↦ (|u|,|v|), ν stochastically dominates μ for the coordinatewise partial order. In fact the inequality for every continuous coordinatewise nondecreasing function on the positive meridian is strict unless that function is constant. Consequently
     
    (1/V) ∫_K F ≤ (1/P) ∫_∂K F

for every continuous convex F on K, with equality exactly for affine F. The optimal boundary capacity of Steinerberger §47 is exactly V/P, with the unique optimal terminal law equal to unnormalized volume mass V times ν. A tagged, first-boundary-stopping realization uses at most two binary generations; when p,q≥2 a single equal-weight binary generation suffices. Here a tagged generation may randomly select a binary rule for each divisible source mass; no deterministic untagged attainment claim is made by this argument.

This covers arbitrary centrally symmetric bodies of revolution (p=1 after translation), double frusta, round-ended or pointed symmetric profiles, rotational lenses, products of two Euclidean balls, and every two-radius ellipsoidal profile. It is not a theorem about three or more independently varying radial coordinates. Central symmetry or unconditional symmetry alone in dimension ≥3 is not enough, as the existing nonhomothetic clipped-prism examples show.

**Theorem B (asymmetric one-axis exact reduction).** For an arbitrary convex body of revolution in R^(m+1), m≥1, let D be the signed planar meridian, coordinates (t,s) with t axial and s transverse signed radius. Set
   
    dM = |s|^(m−1) dt ds on D,
    dS = |s|^(m−1) dℓ on ∂D.

Then the exact cap is the following *attained* maximum (common sphere factors cancel):

    Λ(K) = max_(a,b,c) [ ∫_D (at+bs+c)_+ dM /
                         ∫_∂D (at+bs+c)_+ dS ],

where denominator must be positive. This is a finite-dimensional optimization even for general concave nonaffine profiles. For an algebraic polygonal meridian both the cap and an optimal boundary density can be computed exactly by real closed field quantifier elimination. The density is saturated or zero, with at most two endpoint intervals per edge. A signed planar martingale lifts to the body, preserving the cap and first-boundary stopping. The same hinge and algebraic reduction holds for O(p)×O(q) bodies using signed two-radius meridian with weight |t|^(p−1)|s|^(q−1) (Theorem A supplies its simpler closed form).

## 2. Weighted positive meridian

Let Q be the portion of the signed two-radius meridian in [0,∞)^2. Invariance and convexity imply Q is a compact convex downset: averaging a point with a block reflection contracts either radius, and choosing a fixed pair of axes proves convexity. It has nonempty interior and reaches positive maxima X and Y. Its true outer boundary arc Γ is the monotone path from (0,Y) to (X,0), including possible horizontal plateaux and the right vertical cap. Axis intervals are not part of this arc.

Write w(x,y)=x^(p−1)y^(q−1). Polar coordinates show the radial pushforward of volume is w dx dy, up to the constant |S^(p−1)||S^(q−1)|. The corresponding surface pushforward is w dℓ on Γ with exactly the same constant. Indeed at regular positive radii the meridian tangent is orthogonal to the two sphere tangent spaces; the latter's volume factors are x^(p−1), y^(q−1). Rectifiable concave graph charts and the vertical cap give the area formula, and points with either radius zero on the true boundary are surface-null (they lie in the two terminal orbits, each of dimension at most max(p−1,q−1)). The p=1 or q=1 case uses the counting sphere S^0. Write V0=∫_Q w and P0=∫_Γ w; their ratio equals V/P.

For cuts a,b≥0, define V(a,b) and P(a,b) as the corresponding integrals on Q and Γ intersected with {x≥a,y≥b}.

**Cut lemma.** For fixed b, V(a,b)/P(a,b) is nonincreasing in a wherever defined, and similarly with the coordinates reversed. In particular

    V(a,b) P0 ≤ V0 P(a,b).

If V(a,b)>0 and a+b>0, the displayed inequality is strict. The lemma also holds for real powers p,q>0 provided the integrals are finite.

Proof: Let r(x) be the top profile on [0,X], concave, continuous, nonincreasing. Restrict to r(x)≥b. The x-marginal of cut surface measure has density

    β_b(dx) = x^(p−1) r(x)^(q−1) sqrt(1+r'(x)^2) dx

on the graph, and additionally a nonnegative atom at X from the vertical cap if r(X)>b. The x-marginal of cut volume has density x^(p−1)(r(x)^q−b^q)/q on the same interval. Thus volume has Radon–Nikodym ratio

    τ_b(x) = [r(x) − b^q r(x)^(1−q)] /
                [q sqrt(1+r'(x)^2)]

on the graph, zero at the cap atom. Where r=b=0 we disregard null graph measure; a nontrivial flat zero graph is impossible for a full-dimensional concave downset. The numerator is nonnegative and nondecreasing as a function of r≥b; for r>b its derivative before division by q is 1+(q−1)(b/r)^q>0. Since r is nonincreasing and the magnitude of its a.e. derivative is nondecreasing, τ_b is nonincreasing a.e. (including the cap). Taking a weighted tail average over x≥a can only lower the mean. This follows by cross multiplication and integrating τ_b(x)−τ_b(z)≥0 over earlier x and later z. The proof with swapped variables is identical. If a positive a removes initial graph mass while the remaining cut has positive volume, both pieces have positive weighted mass. The tail has essential infimum zero: either there is a terminal cap atom of positive mass, or r tends to b at its terminal x and the numerator tends to zero. The initial part has positive τ_b on a positive-measure subset. The cross-product inequality is then strict. The same reasoning works for a positive b and a=0. In degenerate zero-area cuts there is no assertion of strictness; if surface mass vanishes so does volume. ∎

A useful extension of the cut lemma: one may replace the powers by positive separable weights f(x)g(y) with log-concave g and f (positive on positive radii, finite relevant integrals). The required monotonicity of the slice ratio follows from

    ∫_b^r g(y)dy/g(r) = ∫_0^(r−b) g(r−z)/g(r) dz,

whose integrand at each fixed z≥0 is nondecreasing in r by concavity of log g. The proof below applies to these weighted planar measures as well, without any higher-dimensional geometric interpretation required.

## 3. From cuts to stochastic order (not just one-coordinate marginals)

It is important that a rectangle comparison alone does not generally imply coordinatewise stochastic order. Here the monotone single arc supplies the missing step.

Let U be a relatively open upper set in Q (with respect to both coordinates). Its trace B=U∩Γ is relatively open on a path, hence is a countable union of disjoint component intervals I (allow endpoints of Γ). For any interior point z=(x,y)∈U, the feasible dominating boundary set

    A(z)={γ∈Γ : γ_x≥x and γ_y≥y}

is a nondegenerate closed arc interval: its left endpoint is (x,r(x)), its right endpoint has y-coordinate y, and the interior-point condition gives a positive separation. By upper-set closure A(z) is contained in B, hence in one component I. Let u,v be the left and right endpoints of the closure of I in Γ. We get x≥u_x and y≥v_y. Consequently the part of U assigned to I lies in the cut rectangle with a=u_x, b=v_y. If this rectangle has positive volume, its cut outer arc equals closure(I); monotonicity gives this directly, with the only repeated-coordinate exceptions at the initial horizontal plateau or final vertical cap. If an endpoint condition creates an extra repeated-coordinate interval (a=X or b=Y), the rectangle has zero volume. Thus every positive-volume component has cut surface mass equal to the mass of I (endpoints are surface-null).

Summing the cut lemma gives

    ∫_U w dxdy ≤ (V0/P0) ∫_B w dℓ.

Boundary source points have zero volume and can be omitted. This proves the claimed order for open upper sets. For continuous nondecreasing functions apply it to strict upper level sets and integrate the layer cake after adding a constant. For strictness, take a level strictly between two interior values of a nonconstant continuous increasing function; both the upper set and its complement have positive volume. If one positive-volume component has closure all of Γ, its trace has full surface mass and the comparison is strict since U is not full-volume. Otherwise every component with positive volume has a+b>0 and gives a strict cut comparison. These levels form a nonempty interval, so integrated inequality is strict.

A monotone coupling of the two normalized radial laws follows from the compact-space stochastic-order/Hall theorem. For clarity, this may be proved directly: for compact C⊂Q the upward closure of C in Q is the intersection of open upper sets {z: z_i>c_i−ε for both i for some c∈C}, as ε decreases to zero. Continuity of finite measures gives μ_rad(C)≤ν_rad({γ: γ≥c for some c∈C}). Inner regularity extends the Hall condition to measurable source sets (or use closures of cells in the following construction). Partition the two compact spaces into finitely many cells of diameter tending to zero. Join a pair of cells if the closed relation meets their closures. For any union of source cells, the mass of that union is bounded by the mass of its neighboring target cells, using the compact Hall inequality on the union of closures. Fractional finite matching produces a coupling of cell masses. Lift it arbitrarily within each pair of cells, and pass to a weakly convergent subsequence. The limiting coupling has the original marginals and is supported on the closed relation γ≥z. This is the desired coupling, including possible surface mass on horizontal or vertical arcs.

## 4. Convex inequality, rigidity, and binary realization

Average continuous convex F over the compact orthogonal product. Its invariant average equals G(|u|,|v|), where restriction to a pair of axes is convex and separately even. A convex even function in one variable is nondecreasing on the positive half-line, so G is coordinatewise nondecreasing on Q. The integral of F under either invariant measure equals that of G. Section 3 gives the convex inequality.

For equality G must be constant. In particular its value is F(0). For any interior z the continuous nonnegative function R↦F(Rz)+F(−Rz)−2F(0) on the compact group has average zero, hence vanishes at the identity. By continuity this holds on K. Subtract any supporting affine function at the interior origin: the resulting nonnegative convex function has values at z and −z summing to zero, so it vanishes everywhere. F is affine. Conversely affine functions integrate equally since both centroids are the origin.

The normalized boundary law is therefore in convex order above normalized volume, and the uniform cap V/P is feasible. A more explicit realization uses the radial monotone coupling. Conditional on source radii (r,s) and target radii (R,S)≥(r,s), and original independent uniform directions e,f, choose terminal signs independently:
    
    (±R e, ±S f),     Pr(+ in block i)=(1+source_radius/target_radius)/2.

Each block has the right mean; the angular laws are independent uniform conditionally on the target radii, hence the terminal law is exactly normalized Euclidean surface. The two independent sign choices are two binary barycentric splits. If both radii increase and R<X, do block one first; its intermediate radii (R,s) lie strictly inside Q. If R=X and S<Y, do block two first; its intermediate radii (r,S) lie strictly inside Q. The exceptional maximum corner (X,Y) is surface-null. If only one radius increases use one split directly to the target. Radii zero have null source probability. Thus the rule stops at its first true-boundary hit.

For p,q≥2 choose independently uniform unit perpendicular vectors e',f' in the respective orthogonal complements of e,f (in dimension two each has just two choices). The two equal-weight endpoints

    (r e ± sqrt(R²−r²)e', s f ± sqrt(S²−s²)f')

share their sign, are both on the target orbit and have midpoint equal to the source point. For each fixed sign the two directions are independent and rotation-invariant by construction; hence the law is the required surface law, conditional on R,S. This realizes the tagged optimum in one binary generation. The existence of a deterministic selector of radial targets is not used.

No cap smaller than V/P can have mass V. At cap V/P the terminal density must be equal to V/P almost everywhere since its integral is V. Thus the optimal law is unique.

## 5. Exact asymmetric meridian reduction

For a body of revolution, write points as (t,y) with y∈R^m. The planar signed meridian D={(t,s):(t,se)∈K} is convex, symmetric in s. Polar coordinates and surface area charts give the same common factor |S^(m−1)|/2 for the weighted planar volume M and boundary S of Theorem B. In particular a flat axial cap appears as a vertical meridian segment with the same weight. Axis boundary endpoints carry zero true surface mass; for m=1 this is simply the planar body and the common factor is 1.

Averaging a continuous convex F over O(m) gives a convex function G(t,|y|), with its signed restriction convex even in s. Conversely any continuous convex G on D even in s extends to a convex function G(t,|y|) on K: triangle inequality followed by monotonicity of G(t,·) in nonnegative radii and planar convexity. Symmetrizing arbitrary planar convex functions in s preserves their integrals against M and S. Therefore the exact dual ratio on K equals the supremum of nonnegative convex ratios on D. The accepted planar boundary-order lemma [A20, planar-hinge-and-polygon-agent20.md](planar-hinge-and-polygon-agent20.md) (blob 61ec0d294e8c3f8475c44900b9321e5ddd96d74b) says that for any finite nonnegative planar source M and finite nonnegative S supported on the boundary of its containing convex body, comparison of all affine hinges is equivalent to comparison of all nonnegative continuous convex functions. The proof uses the convex roof over finitely many boundary points: interior creases of the polygonal roof are entire chords, hence it decomposes into positive hinges and a nonnegative affine tangent; approximation gives the general statement. It applies without requiring constant density. Applying it to M and λS gives exactly the hinge formula.

The maximum is attained. Normalize (a,b,c) to a unit vector and reflect s to take b≥0. Write h=(at+bs+c)_+, H=max_D h. For nonzero d=(a,b), the positive half-meridian h contribution is bounded by (H/|d|) times the boundary integral on its outer true-boundary portion. To see this, integrate along lines parallel to d/|d|. Within D∩{s≥0}, forward rays stay in s≥0 until hitting ∂D; on them both h and s^(m−1) are nondecreasing, and the positive hinge interval has length at most H/|d|. The projection measure of the exit graph is at most its arclength measure (area formula, including tangent degeneracies). The negative half contribution is bounded by the positive half by reflection, so the whole ratio is ≤2H/|d|. If a sequence of positive denominators approaches zero at a parameter limit, the limiting hinge vanishes on all ∂D (the weight is positive except at the two axis points), hence on D. Thus H→0. If d→0, the unit normalization forces c→−1, and eventually the hinge vanishes identically; otherwise the bound tends to zero. The constant positive hinge has positive ratio. Compactness therefore gives a maximizer of positive denominator.

The same arguments apply to two signed radii, symmetrizing both coordinates and using |t|^(p−1)|s|^(q−1). For attainment reflect a,b≥0, and the positive quadrant ray argument has factor at most 4. Rays in the positive quadrant move coordinatewise upwards, so the product weight is nondecreasing along them.

## 6. Optimal algebraic meridian law

The existence of a capped planar martingale measure at the exact cap follows from the planar convex-order/roof criterion used in A20 and the attained capacity framework, or by restricting a rotationally averaged optimal body law to signed radii. For the latter, disintegrate the invariant terminal angular law into its conditional uniform angular distribution. Testing against even planar convex functions corresponds precisely to invariant convex tests on the body; symmetry extends to all planar convex functions. The signed law thus dominates M in convex order and has the planar cap. A martingale kernel exists by the compact convex-order theorem. Normalize all measures consistently; the common sphere factor cancels.

For a polygonal D, on each edge the reference measure has a continuous polynomial density on sign-fixed subsegments, with zeros allowed at axis crossings. The density of the reference measure is strictly positive in the relative interior except at finitely many points. A zero-reference edge, if any, carries no mass. The following elementary edge replacement generalizes A20's unweighted endpoint saturation. On an edge parameterized by arclength u, let the old law have mass m and first moment k and density ≤λ relative to reference measure σ_e. Fill mass m at cap λ using a left endpoint interval of mass m−θ and a right endpoint interval of mass θ, 0≤θ≤m. The total moment varies continuously from its minimum (left fill) to its maximum (right fill), hence one such pair matches k. The endpoint intervals are disjoint apart from possibly a shared endpoint when all reference mass is saturated. The old moment lies between these extremes by the one-dimensional rearrangement inequality (compare the signs of u minus the threshold). The resulting signed difference is nonnegative outside the central gap, nonpositive inside. Subtract from any convex test its affine secant through the two gap endpoints; the remaining integrand has the same signs as that difference. Since masses and moments match, the replacement increases all convex integrals. Edge replacements thus preserve feasible global convex order and cap. The moment as a function of θ is strictly increasing unless the whole edge is filled, so the replacement is unique given its two moments; reflection symmetries are preserved when applied to a symmetric law.

For algebraic vertices and integer radial exponents, hinge integrals over D and ∂D are semialgebraic functions of (a,b,c). Clip by the coordinate-axis lines and hinge zero line, then triangulate the resulting polygons. Integrands are polynomials with algebraic coefficients; segment arclength factors are algebraic. Integrals over variable endpoint intervals likewise piecewise polynomial in endpoints. Real closed field quantifier elimination returns the exact positive maximum cap and a feasible set of endpoint intervals by imposing mass, affine moments, and every hinge inequality. Feasibility follows from the endpoint replacement above and the planar order lemma. This is an exact algorithm, not a practical complexity bound.

To lift a signed planar martingale, sample a uniform sign ε independently of each source direction e, set s=ε|y| and e0=εe. The pair (t,s) has normalized M law, independent of e0, and (t,s e0) is the original point. Use the planar kernel independently of e0, and map each target (T,S) to (T,S e0). This map is linear and preserves barycenters and true-boundary hits. Rotational symmetry of the independent e0 gives exactly the desired uniform angular conditional law, even on the end caps. The same sign trick in both blocks gives the two-radius lift. Finite tagged binary realization follows from the planar version of [A20's joint-coupling construction](constructive-capacity-agent20.md) (blob a58afb2978d9fc6d5083cce052ec8bf062024f35) for absolutely continuous boundary marginals. The proof is a reduction of the full optimization, not merely an axial-hinge lower bound.

## 7. Evidence, limitations, and priority

- [Exact rational checker](check_radial_capacity_agent33.py): 120 seeded concave polygonal profiles (rational Pythagorean slopes, horizontal pieces and vertical caps), exponents 1–10; 38,918 exact cross-product inequalities, including 8,663 strict positive cuts, pass. This is illustration, not proof.
- [Lean core](RadialCapacityAgent33.lean): Lean 4.36.0-rc2, seven rational supporting lemmas, standard axioms only. It checks scalar tail and cut composition, monotone products, sign-barycenters and secant signs, not the analytic geometry or stochastic-order existence.
- The general tagged dual and deterministic approximation are credited to A20, A5, B60 and associated agents; the planar boundary hinge theorem and polygon roof mechanism are credited to A20 and Nazarov–Ryabogin (2023). The previously solved affine homothetic frusta (A56) and nonhomothetic clipped-square/cube prisms (A64) are separate results. No general centrally symmetric or unconditional assertion is made. Lotnikov, arXiv:2608.14848, is relevant prior work for failures of centrally symmetric Hermite–Hadamard comparisons; de la Cal and Cárcamo, J. Math. Anal. Appl. 324 (2006), 248–261, is related general convex-order literature. A bounded search found no identical two-block stochastic-domination theorem; exhaustive priority not established.
- The full §47 candidate's source scope and priority are unchanged; this theorem materially enlarges the exact-value class and supplies a finite-dimensional reduction beyond linear homothetic profiles. Independent review should check the open-upper-set interval decomposition, strictness, and rotational area/lift details. Exact deterministic untagged first-hit attainment in general high dimension remains separate.
