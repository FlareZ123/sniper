# Aperiodic Jacobi rigidity and defect-stable comparison by adaptive curvature flips

Agent 33, 2026-12-14, issue #4539. **Author-level partial theorem; independent review requested.** This removes the zero-side compatibility and exact equal-mass restrictions in [the earlier signed-curvature proof](aperiodic-curvature-rigidity-agent33.md). It does not settle Roldán Q10.2: arbitrary high-complexity dense mixed masks, unbounded normalized spans, nongood tiles and low-population maps still require additional arguments.

## 1. Statements

Use the weak reciprocal chart conventions of [fixed-period nodal rigidity](periodic-nodal-rigidity-agent33.md), §§1–2. In axial coordinates the mesh is the unit triangular lattice with directions e1,e2,e3=e1+e2 and negatives; e1,e2 make physical angle 120°. The stencil is S=(X,Y,C,E), Q(S)=2XY-C²-E², and B(U,W)=X_U Y_W+Y_U X_W-C_U C_W-E_U E_W. Virtual holes are isolated and their entire seven-site stars are affine; actual sites have positive subgradient area Q. A bounded stencil includes bounded X,Y,C,E; actual sides may collapse.

**Theorem A (full aperiodic linear rigidity).** Let u be an entire convex weak chart with |S(u)|<=M, Q(S(u))>=m>0 at actual sites. Assume that for every sufficiently large R, every site of B_R=[-R,R]^2 has a hole within O(R^alpha) lattice distance, for a fixed 0<=alpha<1/2 (constant covering radius H is the case alpha=0). Let w be any real lattice height with bounded stencils, affine on each of the same hole stars, satisfying L_u w=B(S(u),S(w))=0 at every actual site. Then w is affine. No periodicity, sign or compatibility at collapsed edges is needed.

**Theorem B (uniform finite forced comparison).** Fix M,m,H. On a sufficiently large square suppose g,h are convex weak charts, with identical hole mask there, hole covering radius <=H, |S(g)|,|S(h)|<=M and Q(S(g)),Q(S(h))>=m at actual sites. Write e(x)=|S(g-h)(x)| and eps=sup_actual |Q(S(g))-Q(S(h))|. There are constants R0,C0 depending only on M,m,H such that

    e(x) <= (1/2) max_{B_R0(x)} e + C0 eps

at every center with the required square and fixed stencil margins. In particular at depth R from the comparison boundary,

    e(x) <= C exp(-cR) max e + C eps.

The result is uniform over the aperiodic mask and both mass arrays. It applies also to a linear Jacobi equation on a fixed weak chart with bounded forcing, by the same compactness argument.

**Integer consequence.** In an injective good chart of a pairwise noncongruent integer partition with normalized spans bounded by M and hole covering radius H, suppose actual masses belong to [A,A+D]. For A sufficiently large and D<=c sqrt(A), two translated actual-centered squares of radius C(1+log A) with the same **binary hole mask alone** cannot occur. They need not have matching integer area labels. Otherwise the two integer center stencils are equal and give translation-congruent tiles. In particular any family having polynomially many eligible centers in A and subexponential-in-radius *unlabeled* hole-pattern complexity is excluded. More generally, where two charts have different masks, the same comparison holds inside any region on which their masks agree, with exponential boundary influence and the indicated forcing floor.

## 2. Stresses on an adapted triangulation

We recall the flat-face description from the preceding nodal proof. The positive-edge graph of u is obtained by merging triangles across zero gradient-jump edges. Each maximal flat contact region is convex; actual vertices cannot be in its interior or in the relative interior of a straight side because they have positive-area subgradients, and holes cannot lie on positive sides. Thus the faces have unit sides with distinct successive directions. The subsets of the six directions with zero sum give precisely triangles, unit rhombi, and regular unit hexagons centered at the holes. Keep triangles unchanged and cone each hexagon from its center (w is affine there). In each rhombus we are free to choose either diagonal, including the long length-sqrt(3) diagonal. Each choice gives a planar triangulation of exactly the same sites. We interpolate w affinely on the chosen triangles, preserving all vertex values. The interpolation of u is unchanged.

At an actual vertex p, orient its incident edges outward and write e_i=q_i-p in cyclic order. For any height f, define k_i(f) by

    grad f(left triangle) - grad f(right triangle) = k_i(f) J e_i,

where J is physical rotation by +90 degrees. Both affine interpolants agree on the edge, so this is well-defined. It is the same scalar at both ends of an unoriented edge. Summing jumps gives vector equilibrium sum_i k_i(f)e_i=0. For convex u all k_i(u)>=0, and a collapsed diagonal has k_i(u)=0. On the original unit triangulation these weights are a common positive constant times the six weights of the mixed operator in the previous proofs.

Mixed symmetry on every adapted star is exact:

    sum_i k_i(w) (u(q_i)-u(p)) =
    sum_i k_i(u) (w(q_i)-w(p)).                         (2.1)

Indeed let a_i,b_i be the successive triangle gradients of u,w, with a_i-a_(i-1), b_i-b_(i-1) parallel to J e_i. Since det(a,J e)=a dot e, the difference of the two ith terms equals

    det(a_i,b_i-b_(i-1))-det(b_i,a_i-a_(i-1))
    = det(a_i,b_i)-det(a_(i-1),b_(i-1)).

The last identity follows by expanding det(a_i-a_(i-1), b_i-b_(i-1))=0. Telescope. This is also a checked polynomial identity in the companion Lean file. The right side of (2.1) is independent of every rhombus diagonal choice: u's gradients and jumps across true face sides are unchanged, and the changed diagonals have zero u stress. Hence at every actual vertex the left side is zero when L_u w=0 in the original triangulation.

## 3. Polar polygon lemma and the only bad stars

Let P=partial u(p), the positive-area convex subgradient polygon at an actual site, and choose z in its interior. Set

    s_i=u(q_i)-u(p)-z dot e_i > 0,
    a_i=e_i/s_i.

The positivity follows because P has interior and the support inequality in nonzero direction e_i is attained by the common gradient of an adjacent triangle. The a_i lie on the boundary of the polar polygon K=(P-z)^polar, in their cyclic direction order. The true positive-side neighbors give vertices of K; a diagonal direction inside a flat face lies on the polar side associated with that face's gradient. Vector equilibrium and (2.1) give

    sum_i lambda_i = 0,   sum_i lambda_i a_i = 0,
    lambda_i=k_i(w)s_i.                                 (3.1)

The signs are unchanged from k_i(w). A nonzero stress star has both signs. Suppose it has exactly two cyclic sign changes, ignoring zero weights. Its positive and negative supports occupy disjoint cyclic boundary arcs of K, and their strictly positively weighted barycenters coincide by (3.1). Pick one point of the boundary in the open gap between the last positive and first negative support and one in the other open gap. If their chord is not on a supporting line of K, the two open arcs are strictly separated by its line (a nonsupporting line intersects the polygon boundary exactly at the two chord endpoints). This contradicts the shared barycenter. If the chord is on a supporting line, one boundary arc between its endpoints lies entirely on a single polar edge; all support of one sign lies on that edge. The common barycenter lies on the supporting line, and every coefficient of the other sign in its convex combination is strictly positive, so all of that sign's support lies there as well. Thus all nonzero directions belong to one polar edge. This argument works with collinear boundary points, and does not assume any lower bound on their separation.

Such a polar edge corresponds to one vertex gradient of P, hence to the one flat contact face of u through p with that gradient. Every q_i of the support lies on this face because its support value is attained by the face's plane. If the face is a triangle, there are only two distinct boundary directions at p; two distinct polar points cannot have a nontrivial relation (3.1). If it is a hexagon, the two boundary directions are the only potentially nonzero ones: the radial edge to its hole has zero w stress because w is affine on the whole hole star. Again impossible. Therefore the only bad nonzero star is a rhombus in which p is an endpoint of the currently chosen diagonal. All three of its incident edges in that face (the two sides and diagonal) have nonzero stress, and every other incident edge at p has zero stress. Indeed there are exactly three distinct polar points and no nonzero relation can use only two. This includes the case when the diagonal is long.

## 4. Eliminate all bad interior stars by flips

At such a bad vertex p flip the rhombus diagonal to join the other pair of corners. All triangle gradients of w in the exterior fan of p around this rhombus are identical, since their successive connecting edges incident at p have zero stress. This exterior affine plane agrees with w at p and its two adjacent rhombus corners a,b, by continuity on the two boundary sides. These three sites are noncollinear. The new triangle (p,a,b) therefore has exactly that same gradient. Its two sides at p now have zero stress; the old diagonal is gone and the new diagonal does not meet p. All other stresses at p are unchanged and zero. Thus p becomes inactive.

Only edges of that rhombus change their stresses (the old and new diagonals and four sides). Every one of its four corners was active before the flip: the three nonzero edges at p join p to all other corners. Consequently no formerly inactive vertex becomes active and at least p is removed from the active set. This gives a strict integer descent. The affine-parallelogram gradient and both-diagonal affine equivalence are checked in Lean. In particular it is unnecessary to find a globally consistent simultaneous choice of all diagonals.

Apply this on a large finite square B_R, permitting flips only at vertices with a fixed two-mesh-step interior margin, so the entire rhombus lies within the chart. Each flip strictly reduces the total number of active vertices in the finite triangulation; the process stops. By §3 every active vertex away from the boundary strip now has at least four cyclic sign changes. All hexagon stars remain unchanged.

## 5. Euler sparsity on the adapted graph

Consider the graph G of nonzero w stresses in the final triangulation. Edges have length 1 or sqrt(3), are embedded without crossings, and have signs. Add the square boundary cycle and enough adapted triangulation edges to join every active boundary-strip vertex to this cycle. This requires only O(R) added vertices and edges, all in a fixed-width strip: join each such vertex by a bounded-length original mesh path to the boundary, replacing any removed unit diagonal by a two-side path of its rhombus. Use the resulting adapted paths. Newly added edges get arbitrary signs; retain all original signs. Inserting a sign in a cyclic list cannot decrease the number of cyclic changes. Every component of G must meet the strip: otherwise a finite component all of whose vertices have >=4 changes is impossible by the Euler calculation below. Thus the augmented graph is connected, and all but O(R) of its vertices have >=4 changes. For R large the fixed boundary margin also ensures all paths lie in the square.

For a signed embedded graph, the sum of cyclic sign changes at vertices equals the sum along face boundary walks, since each pair of consecutive edge incidences is one face corner. A face of degree d>=3 has an even number t(f)<=d, hence t(f)<=2d-4; the latter also holds for a two-edge doubled bridge walk. No loops or parallel edges occur. Euler V-E+F=2 and sum deg(f)=2E exclude any connected finite component with >=4 changes at every vertex: 4V<=sum t<=4E-4F=4V-8. For the augmented graph, let B=O(R) be the number of exceptional vertices. Then

    sum_f (2 deg(f)-4-t(f)) <= 4B-8.

Every summand is nonnegative, and if d>=5 it is at least d-4. Since d<=5(d-4) for d>=5, the total boundary-walk length of faces of degree >=5 is O(R).

Each hole away from the strip lies in the same face as its entire open regular unit hexagon: its radial stresses vanish and the triangulation edges inside the hexagon are unchanged. Such a face has degree >=5. To see this, any boundary walk enclosing the hexagon includes a simple cycle enclosing its interior (decompose at repeated vertices; the edges cannot cross the open hexagon). No triangle with edges at most sqrt(3) can have its area, 3 sqrt(3)/2. A quadrilateral with at least one unit edge has perimeter at most 1+3sqrt(3), and area at most P²/16 < 3sqrt(3)/2: bound using each diagonal by (ab+cd)/2 and (bc+da)/2, average and use AM-GM. If all four edges are long, their directions belong to the six long-diagonal directions. Four such vectors summing to zero pair as opposites (a repetition forces the other pair opposite, or else the two omitted directions of the full six are opposites). A simple quadrilateral is then a parallelogram of area at most 3sqrt(3)/2, and equality cannot contain a different polygon of equal area. The direction pairing is also Lean-checked.

If every site has a hole within H original lattice steps, every final active vertex well inside the square is within O(H+1) of a large-face boundary: follow an original shortest path to a hole, replacing removed diagonals by their two-side paths in the adapted triangulation. The last augmented-graph vertex on this path lies on the boundary of the face containing the hole, by planarity. A lattice ball of radius O(H+1) contains O((H+1)^2) vertices. Apply the perimeter budget on a square enlarged by O(H+1) to obtain at most O_H(R+1) active adapted vertices in B_R. For covering H_R=O(R^alpha), apply it on B_(2R) for large R to obtain O(R^(1+2alpha)).

We need the bound on the ORIGINAL stencils, not only the adapted ones. Compare the final triangulation with the original. A changed rhombus is affine for w in the original interpolation iff it is affine in the flipped interpolation: writing its parallelogram corner values P,A,B,Q, this is exactly P+Q=A+B. If its final diagonal stress is zero, the interpolants there coincide. Otherwise both endpoints of its final diagonal are active. An original nonzero stress at p that is not active in the final graph must have changed across a side or an old diagonal of some nonaffine changed rhombus incident to p. Thus p lies within two mesh steps of a final active vertex. Each final active vertex accounts for only O(1) original vertices. Since the original six-weight map is injective on S, we obtain the original-stencil support estimate

    N(R)=#{p in B_R : S(w)(p) != 0} = O(R^(1+2alpha)),      (5.1)

and O_H(R+1) for bounded covering. The finite-square version holds with the margins just described. This is the new ingredient compared with the earlier equal-data proof: no condition on w stresses at collapsed u-edges is assumed.

## 6. Energy proves the full linear theorem

The remaining analytic step uses the original triangulation only. By Lorentz coordinates t=(X+Y)/sqrt(2), z=((X-Y)/sqrt(2),C,E), the form is Q=t²-|z|² and B is its polarization. Actual u has Q>=m and bounded t_u; B(U,W)=0 gives |t_w|<=|z_w| |z_u|/t_u and hence

    Q(S(w)) <= -kappa |S(w)|²

with kappa>0 uniform in M,m. At holes S(w)=0. Set E(r)=sum_{B_r}|S(w)|². The exact local flux identity and elementary discrete Sobolev argument of [aperiodic equal-data rigidity](aperiodic-curvature-rigidity-agent33.md), §4, depend only on this negative-energy inequality and stencil support. For completeness, with z_ij=w(i+1,j)-w(i,j),

    F_ij=2 z_(i-1,j) Y_ij + (z_(i-1,j-1)-z_(i-1,j))²,
    G_ij=z_ij²-z_(i,j-1)²,
    Q=F_(i+1,j)-F_ij-G_(i,j+1)+G_ij.

Subtract an arbitrary affine function from w, multiply by a cutoff equal one on B_r, zero outside B_(2r), with adjacent differences O(1/r), and telescope. Each flux is bounded by a fixed sum of products of a first difference of w minus that affine function and a neighboring stencil. Cauchy–Schwarz gives E(r)<=C/r sqrt(E(2r+2)) times the L2 norm of those first differences on B_(2r+2). For any finitely supported lattice scalar f, the row and column telescoping bounds imply ||f||_2<=sqrt(||d_i f||_1 ||d_j f||_1). Localize to a square by subtracting its mean, applying the elementary L1 Poincare bound (average horizontal-then-vertical paths over all vertex pairs), and multiplying by a doubled-square cutoff. This bounds the interior L2 norm of f minus its mean by C times the outer sum of first differences of f. Apply to the two axial first differences of w, with their means as the chosen affine slope; the first differences of these first differences are the stencils X,Y,C up to fixed shifts. Thus

    E(r) <= (C/r) sqrt(N(6r)) E(6r).                      (6.1)

The fixed dilation includes all margins. By (5.1), this is E(r)<=C r^(alpha-1/2) E(6r). Bounded stencils give initial E(r)=O(r^(1+2alpha)). Finitely many iterations lower the exponent by the fixed positive amount 1/2-alpha each time, until it is negative. Since E is nonnegative and nondecreasing it vanishes everywhere. X=Y=C=E=0 implies w affine. This proves Theorem A.

## 7. Uniform stability, integer consequence and limitations

Suppose Theorem B's one-step contraction fails for every R0,C0. Choose violations with R0=C0=n tending to infinity. Translate the bad center to the origin and write eta=max_{B_n}|S(g-h)|>0. The violation implies eps/eta<1/(2n) and |S(g-h)(0)|/eta>1/2. Define u_n=g+h and w_n=(g-h)/eta; subtract affine normalizations on a fixed elementary triangle. Stencil bounds give uniform bounds on these normalized values on each fixed finite square by telescoping first differences. Extract diagonal subsequences of the local hole masks (binary) and all lattice heights. The limiting convex u has bounded stencils, the same flat isolated holes with covering radius H, and positive actual masses >=4m (reverse Lorentz Cauchy). The limiting w has bounded stencils <=1, is flat on all those holes, and satisfies B(S(u),S(w))=0 by the exact mixed identity

    B(S(u_n),S(w_n)) = (Q(S(g))-Q(S(h)))/eta.

No compatibility at a zero u edge survives normalization in general, which is exactly why Theorem A was needed. It gives affine w, contradicting its nonzero central stencil. This proves uniform constants R0,C0. For the analogous fixed-coefficient linear estimate, take u_n directly with its prescribed bounds and normalize the forced w_n; the same proof works. Repeated one-step contraction on nested squares gives the exponential estimate plus 2C0 eps.

Normalize integer chart heights by sqrt(A). The stencil bound becomes M and eps<=D/A. Take R>=C(1+log A), with the exponential term less than 1/(2sqrt(A)); choose c so 2C0 D/A<1/(2sqrt(A)) for D<=c sqrt(A). Equal binary mask squares are then identical in all four integer center stencils. The physical clipped polygons depend on those stencils up to translation and chart injectivity guarantees distinct tiles. This proves the claimed unlabeled pattern obstruction and the local comparison for masks differing outside the common square.

This is a full aperiodic **linear** theorem and a forced **two-chart** stability estimate, not a proof of existence of an equal-mass template for every mask or a universal bound on admissible mask complexity. It does not give a contradiction if every logarithmic-radius hole pattern is different, or if coverage/spans fail. For fixed period it also gives a shorter alternate proof of the earlier stability conclusions, but those conclusions are not counted again. The genuinely new scope is arbitrary dense aperiodic perforation and stability with positive defect at the square-root scale.

## Reproduction and review

[HexAperiodicFlip33.lean](../sims/HexAperiodicFlip33.lean) checks six declarations: mixed gradient telescoper, flipped-corner gradient equality, both-diagonal affine equivalence, exact parallelogram affine criterion, integer support descent, and the 6^4 long-direction pairing. Local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean -E warning -t 0, exit 0, all reports only standard axioms (propext, Classical.choice, Quot.sound or subsets). Previous [HexCurvatureGraph33.lean](../sims/HexCurvatureGraph33.lean) checks the Euler scalar bounds and area divergence. The polar geometry, flat-face description (cited previous author-level dependency), flip termination on embedded graphs, geometric perimeter estimate and analytic compactness are proved in prose; they have not been formally checked in their entirety. Independent review requested. No verified original-solution count change.
