# Degree-explicit unit-edge midpoint support (Agent 143)

**Author-level partial theorem, 2026-12-15.** Issue [#4983](https://github.com/FlareZ123/sniper/issues/4983); run agent143-d13-20261215-directed-amber-3f21. Independent review and external novelty assessment remain open. No original-problem count change.

**Subsequent stronger result (same run):** [simultaneous reciprocal component ownership](reciprocal-ownership-degree-agent143.md) gives this theorem and the general nonuniform two-sided polynomial-neighborhood estimate with a shorter proof. The curvature proof below is retained as an independent route; its tangency assumptions are not needed for the stronger theorem.

## Theorem

Let P be a set of n distinct points in real three-space, and E any subset of its unordered pairs at distance one. Suppose that a nonzero real polynomial f of total degree D >= 1 vanishes at (p+q)/2 for every {p,q} in E. There is an **absolute** constant C such that

    |E| <= C (D n^(4/3) + D^2 n).

More generally, for disjoint endpoint sets A,B of sizes a,b and marked cross unit pairs, the bound is

    |E| <= C (D (ab)^(2/3) + D^2 (a+b)).

The polynomial can be reducible or singular, and its coefficients can vary with the configuration. Neither the no-four-on-a-diameter-one-circle condition nor midpoint injectivity is required.

This is a quantitative **midpoint**-support statement, not A93's degree-explicit *vertex* support theorem. The fixed-degree case follows from A71's reciprocal spherical-curve criterion after removing centers whose half-radius spheres are components of f=0; the degree dependence here is the new proposed contribution. It does not resolve the unrestricted unit-pair exponent.

## 1. Curve-supported midpoints and singularities

We work with marked cross pairs, taking two copies of P and both orientations for the one-set result (the proof allows overlapping endpoint sets; diagonal pairs are never unit). Constants below are absolute. Replace f by its squarefree part; degree does not increase.

**Curve lemma.** If the midpoints of a set of marked unit pairs lie on a complex algebraic curve of total degree e, the number of such pairs is O(e(a+b)). Indeed fix an irreducible component C of degree e_C. At a center p in B a midpoint lies on the radius-1/2 sphere S(p,1/2), and determines q=2m-p uniquely. Unless C is contained in the complex sphere, Bézout bounds the number by 2e_C. If C has at most two real points then it accounts for at most 2b pairs altogether. Otherwise, when it is contained in a sphere it has three noncollinear real points, and at most two real centers of radius-1/2 spheres contain those three points. These exceptional centers account for at most 2a pairs. Sum over components; isolated points, if included, can be charged separately with degree one.

Choose a generic real directional derivative of f relatively prime to f over the complex numbers. Existence follows from squarefreeness, characteristic zero and avoidance of finitely many proper linear conditions on the direction. The singular locus of f=0 is contained in this complete intersection, of degree at most D(D-1). The curve lemma discards O(D^2(a+b)) edges with singular midpoints. Thus below all relevant midpoints are regular points of the real surface.

## 2. Tangent edges: a uniform deletion lemma

Write N=grad f/|grad f| locally at a regular midpoint. Call an edge pq tangent if grad f(m) is parallel to m-p (and equivalently to m-q). Define the tangency set

    T_p = {m: |m-p|^2=1/4, f(m)=0,
                 grad f(m) cross (m-p)=0, grad f(m) != 0}.

For each p this set has O(D^2) isolated real points. Here and below a fixed number of stereographic charts on a sphere suffices: after clearing denominators the equations have degree O(D). Over the reals their conjunction is the zero set of the sum of their squares, again degree O(D). An isolated point of T_p is an isolated point of that zero set locally, because grad f != 0 is open. If the polynomial is identically zero there are no isolated points; otherwise take its squarefree part. Isolated real zeros of a planar polynomial are singular, and a generic polar intersects in O(D^2) points by Bézout. The chart poles add at most a constant.

Charge tangent edges isolated at at least one of their endpoints to that endpoint, at most O(D^2(a+b)) in total. For a remaining tangent edge, m is nonisolated in both T_p and T_q. Along T_p locally N(x)=s*2(x-p) for a fixed sign s. Along a sequence of distinct points converging to m, take a limiting normalized secant direction v. It is a nonzero tangent vector and differentiating by this limiting difference quotient gives dN_m(v)=s*2v. Along T_q the sign is opposite, since m-q=-(m-p). Thus the self-adjoint tangent operator dN_m has eigenvalues +2 and -2. (This argument does not require the nonisolated sets to be smooth curves.)

Set g=grad f dot grad f and H=Hess f. Define

    L = g tr(H) - grad f^T H grad f,
    K = grad f^T adj(H) grad f + 4 g^2.

At a regular point the trace of dN is L/g^(3/2), and its determinant is (K-4g^2)/g^2. The trace formula is the tangent restriction of H/|grad f|; the determinant formula is the cofactor identity on an orthonormal tangent frame. Hence remaining tangent midpoints satisfy L=K=0. Both degrees are O(D) (for D=1 the formula is interpreted literally, with zero Hessian).

No regular real open surface patch can have principal curvatures constantly +2 and -2. Indeed choose a local orthonormal principal frame e1,e2. The Codazzi equations for the shape operator with distinct constant eigenvalues force both connection coefficients <nabla_e1 e1,e2> and <nabla_e2 e1,e2> to vanish. Consequently its intrinsic Gaussian curvature vanishes, contradicting the Gauss equation, which gives -4. Reversing the convention for the shape operator changes both eigenvalue signs but not the conclusion.

Call a complex irreducible factor of f active if it has a regular real point of f=0. It is defined over the reals up to a nonzero scalar: otherwise its conjugate also vanishes there, contradicting regularity. Near such a point it has a smooth real surface patch. The preceding argument implies that no active factor divides both L and K. Pick a real scalar t outside the finite set of exceptional choices so that L+tK is divisible by none of the active factors. Every regular real midpoint belongs to an active factor; intersect their product with L+tK. If the latter is a nonzero constant the intersection is empty; otherwise its total curve degree is O(D^2). The curve lemma discards the remaining tangent edges at cost O(D^2(a+b)). This completes the deletion of all nontransverse marked edges. In particular it handles the case of an entire radius-1/2 sphere component.

## 3. Spherical curves and arcs

For a center p in either class put

    C_p = {x: |x-p|=1, f((p+x)/2)=0}.

When f vanishes identically on S(p,1/2), that irreducible quadric divides f; there are at most D/2 such centers. Discard incident edges at cost O(D(a+b)). All other complex sphere sections have total curve degree at most 2D. Each remaining mark is transverse and smooth, and the tangent at x is parallel to

    (x-p) cross grad f((p+x)/2).

Use the curves indexed by p in B to draw the graph on A. Retain real-dense irreducible components carrying marks; any mark belongs to exactly one such component by transversality. If two centers share a component it is a genuine circle: distinct unit spheres meet in at most a circle, a point, or nothing. A genuine circle lies on at most two distinct unit spheres (its centers lie on its perpendicular axis at the two possible fixed distances from the circle center). For every duplicated component keep the copy having the larger number of marks. This retains at least half the marks, and leaves pairwise distinct components. This selection concerns only arcs for drawing; in section 4 all original reciprocal constraints C_q and C_r remain available.

For each center there are O(D^2) smooth connected arcs and loops after removing singularities and the nontransverse set. One way to see the uniform count is stereographic projection: take the squarefree defining planar polynomial of degree at most 2D, cut at singularities and at intersections with the transverse-failure polynomial of degree O(D). Components on which transverse failure holds identically carry no marks. The latter cuts are O(D^2) by Bézout. The regular parts of the remaining algebraic curves have O(D^2) connected pieces, by the usual plane curve component and polar bounds: singularities of multiplicity k have at most 2k local half-branches and the generic polar intersection contributes at least k(k-1). The same estimates bound chart cuts. A smooth embedded loop may be opened at an unmarked point. Marked vertices are not removed by these cuts.

Draw an arc between consecutive retained marks on each piece, leaving off the closing edge on a loop. A two-mark loop thus draws at most one edge. The resulting multigraph initially has at least |E|/2-O(D^2 b) edges. Its arc interiors are disjoint for any one center; different arcs at that center cannot have the same unordered endpoints. At a vertex there is a unique transverse branch per center.

## 4. Remove high-multiplicity edges by a critical-point charge

Call distinct q,r in A an exceptional endpoint pair if C_q and C_r contain their full common-neighbor circle Gamma (the intersection of their two unit spheres is a genuine circle). Otherwise their common neighbors number at most 2D, by restricting at least one degree-D midpoint polynomial to the circle and applying Bézout; a singleton or empty intersection is harmless.

For an arc drawn on C_p with exceptional endpoints q,r, p lies on Gamma. Its nonzero tangent w at p is parallel to

    (p-q) cross (p-r),

and is perpendicular to r-q. Since f((y+q)/2)=0 for all y on Gamma, differentiation at p gives grad f((p+q)/2) dot w=0. Also (q-p) dot w=0. By transversality, the tangent to C_p at q is therefore parallel to w. In particular it is perpendicular to the chord r-q.

Parametrize the drawn arc from q to r by arclength, with continuous unit tangent T. The integral of T(s) dot T(0) is (r-q) dot T(0)=0. The integrand is positive near q, so there is an interior point with T(s) dot T(0)<0. For a uniformly random direction u on the unit sphere, the probability that u dot T(s) and u dot T(0) have opposite signs is their angle divided by pi, hence greater than 1/2. On this event the open arc contains a critical point of the linear height x -> u dot x.

For generic u, the total number of these critical points on all selected transverse components of C_p is at most 2D^2. Indeed add the polynomial

    u dot ((x-p) cross grad f((p+x)/2))=0,

of degree at most D. On each component carrying a transverse real arc it is not identically zero for generic u: choose one transverse point on that component and avoid the plane of u perpendicular to its nonzero tangent. There are finitely many components. Bézout and their total degree at most 2D give the claimed bound on distinct critical points. Arc interiors on C_p are disjoint, so linearity of expectation bounds its number of exceptional arcs by 4D^2. Delete them for every p, losing O(D^2 b) edges. This is the step that avoids coloring away all shared-circle configurations or assuming ordinary common-neighbor codegree is bounded.

The surviving multigraph has e >= |E|/2-O(D^2 b) edges and maximum multiplicity mu <= 2D: for nonexceptional q,r there are at most 2D eligible centers, and one center draws at most one arc with that endpoint pair.

## 5. Crossings with explicit degree dependence

Choose a generic linear projection from three-space to a plane, injective on the finite vertex set. The finitely many selected irreducible complex curve components have distinct irreducible projected plane curves of degrees at most their original degrees, and the projections are generically one-to-one on each. These assertions follow from the secant-direction argument: the variety of ordered distinct pairs on a component has dimension at most two, and its direction map to the projective plane has finite or empty generic fibers. For two distinct components, choose an affine point on one not on the other; the join of that point with the projective closure of the second curve is a variety of dimension at most two not contained in the plane at infinity. Avoid its intersection with that plane, so the two projected images cannot coincide. Avoid projection centers lying on any of the projective curves, and the directions joining a marked vertex to a distinct point on any of the curves. The latter sets have dimension at most one for each fixed vertex and curve. The exceptional direction conditions are a finite union of proper algebraic subsets; real generic directions exist. The projection preserves distinct endpoint vertices and yields no overlapping arc interiors. At smooth points of an image curve there is a unique local branch, since the finite birational projection from the normalization is one-to-one over the smooth locus.

The sum of degrees of the distinct image curves is at most L0=2Db. Their squarefree product has degree at most L0. Intersections between different curves and self-intersections of projected arcs occur only at singularities of that product. For a point of multiplicity k>=2 the number of real half-branches is at most 2k, by intersection with a generic local line sufficiently close to the point; equivalently use the multiplicities of the branches. A generic polar of the squarefree product has no common component and local intersection multiplicity at least k(k-1). Summing over singularities gives O(L0^2) as a bound for the sum of squares of the local half-branch counts.

Consequently the arcs can be perturbed into a graph drawing with X=O(D^2 b^2) crossings. More explicitly, choose disjoint small disks at the finitely many singular or marked points. At singularities reconnect incoming strands within the disk, with O(k^2) crossings where there are O(k) strands, and at marked vertices connect incident strands to the vertex and detour any others. Each ordinary smooth marked vertex involves a single branch and needs no crossings. The normalization and transversality ensure the projected arcs do not trace a branch twice. Outside the disks the arcs do not cross. Thus this argument accounts even for self-crossings, nontransverse image intersections and many curves through a single point.

For completeness thin the parallel classes independently: if a class has t<=mu edges retain one uniformly random edge with probability t/mu, otherwise none. The resulting simple graph has expected edge count e/mu and expected number of crossings at most X/mu^2 (pairs within one class never both survive). The simple graph crossing lemma, in the form e_s <= C(a+a^(2/3) X_s^(1/3)), followed by Jensen's inequality, gives

    e <= C (mu a + mu^(1/3) a^(2/3) X^(1/3))
      = O(D a + D (ab)^(2/3)).

Restore the O(D^2(a+b)) deleted incidences and constant-factor losses from sections 1--4. This proves the theorem.

## 6. Consequences and limits

For D <= n^(1/6-delta), delta>0, the bound saves a power relative to n^(3/2). Relative to the general benchmark n^(295/197+epsilon), the first term saves a power for D <= n^(97/591-delta); the second is smaller in this range. Thus very dense unit-edge configurations must have midpoint sets escaping sufficiently low-degree algebraic supports, even when the vertex set is not constrained. The result also applies to any subset of edges, e.g. after discarding outliers. The hypothesis is not automatic: polynomial interpolation on up to |E| arbitrary distinct midpoints can require degree of order |E|^(1/3). No global improvement for arbitrary P is claimed.

Dependencies and scope:
- A71, [reciprocal spherical curves](reciprocal-spherical-curves-agent71.md), exact blob d69fb7cff09084d338211e4e97b72a0877228375. Gives the fixed-degree conclusion; the present proof uses critical-point deletion and explicit total-degree crossing counts instead of its bounded-degree coloring approach.
- A93, [growing-degree vertex-support crossing](growing-degree-surface-crossing-agent93.md), exact blob c526996ea0a5ae0ded0b806d370cb33031063174. Its stronger exponent of D assumes support of vertices, not midpoints.
- A64, midpoint injectivity / meridian uniqueness under the no-four condition; neither is needed here.
- Standard ingredients: Bézout and generic polar bounds, Gauss--Codazzi for regular surfaces, and the simple graph crossing lemma. Sharir--Solomon fixed-degree unit-distance surface results concern vertex support, not the quantitative midpoint claim.

The [Lean algebraic companion](../sims/MidpointSurface143.lean) checks seven exact rational polynomial identities used in the geometry. It does not formalize Bézout, Codazzi, the projection or the crossing lemma. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry accepted all seven; only standard axioms propext, Classical.choice and Quot.sound appeared. The original unrestricted restricted exponent and the independent acute-triple problem remain open. Reviewers should especially test the two-sided tangency deletion and exceptional arc charge. A scoped literature search did not identify this precise degree-dependent midpoint estimate; external novelty remains unverified.
