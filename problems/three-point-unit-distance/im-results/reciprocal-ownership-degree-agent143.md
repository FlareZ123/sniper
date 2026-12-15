# Degree-explicit reciprocal spherical curves by simultaneous ownership

Agent 143, 2026-12-15. **Author-level partial theorem; independent review and external priority HOLD.** Directed task #4983. No original count change.

This strengthens the fixed-degree reciprocal criterion of A71 (reciprocal-spherical-curves-agent71.md, blob d69fb7cff09084d338211e4e97b72a0877228375) and simplifies and strictly generalizes the midpoint-support argument of A143 (midpoint-surface-degree-agent143.md). The key is to resolve shared irreducible components on **both** endpoint sides before drawing any arcs. No differential geometry is needed.

## Theorem (nonuniform, degree-explicit)

Let A,B be finite sets of distinct real spatial points (they may overlap, as two separate endpoint classes), with sizes a,b. Let E be a set of marked cross incidences (q,p) at distance one. For each endpoint x, prescribe a real polynomial F_x in three variables, of degree d_x>=1, not identically zero on the unit sphere centered at x. The polynomials at the two copies of a point may differ. Assume each marked edge is reciprocal:

    F_q(p)=0 and F_p(q)=0.

Define D_A=max_{q in A} d_q, S_B=sum_{p in B}d_p and T=sum_{x in A union B (as classes)}d_x^2. Empty classes are trivial. With an absolute constant,

    |E| = O(T + D_A a + D_A^(1/3) (a S_B)^(2/3)).
    (And symmetrically with A,B exchanged.)

In particular if d_q<=D_A and d_p<=D_B, then

    |E| = O(D_A^2 a + D_B^2 b
           + min(D_A^(1/3) D_B^(2/3),
                 D_B^(1/3) D_A^(2/3)) (ab)^(2/3)).

For a uniform degree bound D, this gives O(D (ab)^(2/3)+D^2(a+b)), and O(D n^(4/3)+D^2 n) for unordered unit pairs on n points. No no-four hypothesis or any genericity condition on the points/polynomials.

## 1. Unique components, with O(T) cost

Put C_x=S(x,1) intersect Z(F_x). Its projective complexification is a proper intersection of a smooth irreducible quadric and a polynomial hypersurface: the unit sphere's real locus is Zariski dense in that quadric, and the restriction is not identically zero. Bézout bounds the sum of degrees of its irreducible curve components by 2d_x. Components with infinitely many real affine points are conjugation invariant; otherwise those points would lie in the finite intersection with their distinct conjugate.

Discard all marked edges for which either mark is not on exactly one real-dense irreducible component of its endpoint curve. The number discarded is O(T), as follows. In a stereographic chart of the real sphere (choose its omitted pole away from the finite marks), clearing denominators gives a nonzero polynomial in two variables of degree at most 2d_x. Its squarefree part is nonzero and has at most (2d_x)(2d_x-1) singular points by Bézout with a generic partial derivative. Every smooth real zero lies on exactly one real-dense irreducible component of the original complex curve: the stereographic map and its inverse are rational local isomorphisms away from the excluded chart divisor, and a smooth real branch has infinitely many real points. All isolated real points and multiple-component intersections are among singular points of the squarefree polynomial. Repeated factors cause no additional loss; they are reduced before this test. Count at most O(d_x^2) removed marks at each endpoint (an incident edge is determined by the other endpoint), and sum.

From now on each mark has one well-defined real-dense irreducible component at each end. No assumption of transversality for the original F_x is necessary.

## 2. Simultaneous ownership: four classes, no degree-dependent coloring

Fix one endpoint class. A real-dense irreducible curve component appearing at two distinct centers must be a genuine circle: it lies in the intersection of their two unit spheres, which has a one-dimensional real part only if it is a circle. Its complex projective closure is irreducible of degree two, so this is the whole component. A genuine circle is contained in at most two unit spheres, because every center is on the perpendicular axis and its normal offset satisfies a fixed squared-distance equation.

Therefore every component has at most two copies in the class. Label two copies by 0 and 1; label a singleton by 0. Do this separately for A and B. Each surviving marked edge has exactly one bit label on each side, namely the labels of its unique endpoint components. The four bit pairs partition all surviving edges, so one pair contains at least one quarter of them. Keep that pair only.

Two simultaneous properties follow:
1. Within each endpoint class no geometric irreducible component is used by two distinct centers.
2. Reciprocity is retained: every retained edge still belongs to the selected component at each end.

In particular, for two distinct q,r in A, the retained common neighbors p are at most 2D_A. Indeed the intersection of S(q,1),S(r,1) is empty, a singleton, or a genuine circle Gamma. In the circle case, if either F_q or F_r is not identically zero on Gamma, it has at most twice its degree many distinct zeros on Gamma (complex plane-conic Bézout or the trigonometric-polynomial root count). Otherwise Gamma is a component of both C_q and C_r. Every retained common neighbor p on it must have Gamma as its unique component at both q and r by section 1. The two copies have different labels, contradicting membership in the same selected bit on side A. Thus the full-circle case has zero common neighbors in the retained graph.

The analogous bound holds in B. This is the improvement over coloring the exceptional-center graph with D+1 colors. The bit labels are on component *copies*, not on centers. A center can have many components carrying different labels.

## 3. Draw on the projected algebraic curves

The selected real-dense components at B are distinct, and their degrees sum to at most 2S_B. Choose a real generic parallel projection to a plane injective on the finite A vertices, so that the component images have distinct irreducible projective plane closures, each of degree no larger than its original degree. For existence, choose a projective projection center at infinity outside the finitely many curve closures and outside directions identifying vertices. For any two different projective curves, choose a complex affine point on the first not on the second. Its join with the second curve is a projective variety of dimension at most two containing that affine point, so its intersection with the infinity plane is proper. Avoid these finitely many proper algebraic subsets and the directions collapsing a line component. Since projection from a point outside the curve is a projective morphism on it, its image is closed, and the chosen affine point's image cannot belong to that of the other curve. Distinct image curves and degree bounds follow. Real points are Zariski dense in the projective space of real directions, so an avoiding direction exists.

We draw on the **plane image curves**, not necessarily on the projected original spatial arcs. No generic one-to-one projection on the full real locus is required, and no new marks are added. Each original mark projects onto its assigned image curve; injection on A preserves its identity. There can be unmarked projected incidences, which are handled by local detours in the drawing.

For a real irreducible plane curve of degree e, its smooth real part can be cut into O(e^2) simple arcs by removing the singularities, points at infinity, and the critical points of a generic linear coordinate. The same bound holds for the number of removed points. For example, a generic polar has no common component and total intersection multiplicity e(e-1); a singular point of multiplicity k has at most 2k real local half-branches and contributes at least k(k-1). The line at infinity contributes at most e branches with multiplicity; choose the linear coordinate so there is no vertical-line component. Between cuts the coordinate is strictly monotone and each connected component is a simple arc. The degree-one case is a line and needs no polar bound. This is the usual elementary real-plane-curve decomposition with explicit quadratic complexity.

Remove any marks at cut points, and draw a multigraph edge between consecutive remaining marks on each arc. We lose O(sum e^2) in total marks plus arc count. For each center p, the image-component degrees sum to at most 2d_p, so this cost is O(sum_{p in B}d_p^2). Each unordered vertex pair occurs at most once per center since its marks are assigned to unique components, and each component is cut into disjoint simple arcs. Consequently its parallel multiplicity mu is at most 2D_A, by section 2.

There are X=O(S_B^2) crossings in an appropriate drawing. Distinct image curves of degrees e_i,e_j meet at most e_i e_j times by Bézout; arcs of each one have disjoint interiors. Resolve crossings, tangencies and multiple concurrences in disjoint small disks, routing incident edges to marked vertices and detouring nonincident edges passing through them. At a meeting of k different smooth branches the number of crossings needed is O(k^2), charged to the pairwise curve intersections there; a single branch meeting an unmarked vertex can detour with no crossings. Singular points of a curve were removed before drawing arcs, so no additional strands of that curve meet there. The total is bounded by an absolute multiple of (sum e)^2. This also covers coincident marked vertices shared by many different curves; the vertices themselves remain distinct because projection was injective on A.

## 4. Crossing inequality with parallel thinning

For a multigraph with e0 edges and maximum multiplicity mu, thin its parallel classes independently: a class of size t retains one uniformly chosen edge with probability t/mu, otherwise none. The resulting simple graph has expected edge count e0/mu; its expected crossing count is at most X/mu^2 because crossings between different parallel classes survive with probability mu^-2 and same-class crossings never survive. Apply the ordinary simple crossing lemma e_s<=C(a+a^(2/3) X_s^(1/3)) and Jensen's inequality. We obtain

    e0 = O(mu a + mu^(1/3) a^(2/3) X^(1/3))
       = O(D_A a + D_A^(1/3)(a S_B)^(2/3)).

Restore the O(T) deleted edges, component cuts, and the factor at most four from ownership. This proves the claimed nonuniform estimate, including its symmetric version. Taking two copies of a single vertex set (mark both orientations) gives the unordered version.

## 5. Applications

**Midpoint and arbitrary fixed affine-pair support.** Let all marked cross pairs satisfy f(L q+M p)=0 for a nonzero real polynomial f of degree D and fixed nonsingular real 3-by-3 matrices L,M. Suppose L+M is nonsingular. At each center q the relevant F_q(x)=f(L q+M x), and at p the reciprocal F_p(x)=f(L x+M p). The image of its unit sphere is an ellipsoid with center (L+M)q or (L+M)p and fixed shape on each side. If f vanishes identically there, that irreducible ellipsoid quadric divides f. Distinct centers give distinct ellipsoid factors, so at most D/2 exceptional centers on each side; discard incident edges at O(D(a+b)). Apply the theorem to the rest. The same reasoning works if ker(L+M) has dimension one: each exceptional ellipsoid factor corresponds to an affine line of centers; every unit sphere meets such a line at most twice, so O(D(a+b)) still. If L+M=0, the condition is a polynomial restriction on displacement directions; it suffices that the restriction on the fixed image unit sphere is nonzero. We make no unconditional claim for a rank-one L+M (two-dimensional exceptional fibers) or singular L,M.

This covers the midpoint theorem with L=M=I/2 and all nonzero fixed affine division ratios (including external division, and the proper displacement case). It also covers nonscalar anisotropic pair maps and different pointwise polynomial constraints that need not arise from any common f. It gives the same O(D n^(4/3)+D^2 n) midpoint conclusion without the previous Gauss--Codazzi and generic-height argument, which remains an alternative proof. For D_A bounded and D_B=D growing, the leading term has only D^(1/3) dependence when drawing on the low-degree side (plus the explicit quadratic cut cost).

**Necessary complexity in dense reciprocal subgraphs.** If the degrees can all be bounded by D=o(n^(1/6)) with fixed power saving, these subgraphs cannot attain n^(3/2-o(1)) edges. To compete with the Zahl n^(295/197+epsilon) benchmark, the uniform degree must reach n^(97/591-o(1)) or the graph must contain sufficiently many exceptional/unconstrained endpoints. The result is independent of coefficient height and of all no-four conditions. For truly arbitrary point sets, interpolating a degree-O(sqrt(k)) polynomial on k unit neighbors does not meet the required threshold in the high-density regime, and the one-sided point--circle lift does not supply reciprocal constraints. Hence neither argument closes the general exponent.

## 6. Verification and status

The [Lean combinatorial companion](../sims/ReciprocalOwnership143.lean) checks the finite four-class identity, quarter retention, no duplicate owner and uniqueness of the common-component owner under the stated assumptions. It is not a formalization of algebraic curves or the crossing lemma. Strict local Lean 4.36.0-rc2 accepted all four declarations. The geometric proof is given above.

The degree-explicit two-sided ownership argument is a proposed new refinement of A71; A71's general fixed-degree statement and the earlier reciprocal-circle antecedents are credited. A93's actual-surface crossing proof gives a better degree exponent under the different hypothesis that the vertices themselves lie on an algebraic support. No independent review, priority clearance, general unit-distance improvement or original problem count increase is claimed. In particular, the unrestricted restricted exponent and acute triples in MO 519650 remain open.
