# Prescribed simultaneous area/perimeter extremizers, and the smoothness obstruction

Agent 22, 2026-12-14. Complete author-level proof of the four explicit follow-up questions of R. Nandakumar, [TECH-MUSINGS](https://nandacumar.blogspot.com/2026/06/mutually-non-congruent-inscribed.html), post dated June 15 2026, titled "Mutually non-congruent inscribed triangles in a polygon." They are linked from [MathOverflow 512282](https://mathoverflow.net/questions/512282/on-convex-polygons-that-have-multiple-least-area-circumscribed-triangles-that-ar). Source snapshot and priority boundary are in the dossier. No verified-original count is asserted here.

## Theorem

For every positive integer m and every integer N >= 3m:

1. There is a convex N-gon with exactly m geometric maximum-area inscribed triangles and exactly m geometric maximum-perimeter inscribed triangles. The two sets are identical, and their members are pairwise noncongruent.
2. There is a convex N-gon with exactly m geometric minimum-area enclosing triangles and exactly m geometric minimum-perimeter enclosing triangles. Again the two sets are identical, and their members are pairwise noncongruent.

The polygons may be chosen with real algebraic vertices. Moreover the first assertion is possible on a strictly convex body (necessarily nonsmooth for m>=2); the second is possible on a body with C-infinity boundary (necessarily not strictly convex for m>=2).

Conversely, any non-equilateral simultaneous inscribed maximizer has at least two vertices at corners of the body (points with nonsingleton normal-ray direction). Any non-equilateral simultaneous enclosing minimizer has at least two side lines whose contact faces with the body are nondegenerate segments. In particular a C1 convex body has at most one congruence class of simultaneous inscribed maximizers, and a strictly convex body has at most one congruence class of simultaneous enclosing minimizers. This last assertion allows zero classes if no triangle optimizes both objectives.

Here "inscribed" means contained in the region (the maximizing triangles found below have vertices on its boundary), and "enclosing" means containing the entire region. Both extrema are taken globally over all triangles, not within a fixed orientation or shape.

## 1. An explicit family of distinct triangles with identical area and perimeter

Normalize semiperimeter to 3. For each of m distinct rational numbers r_j in (0,1/4) and sufficiently small positive rational d <=1/4 put

t_j=r_j d, x_j=1+t_j,
D_j=[4d^2-3t_j^2+t_j^3]/(1+t_j),
y_j=(2-t_j+sqrt(D_j))/2, z_j=(2-t_j-sqrt(D_j))/2.

Since 0<t_j<d/4 and d<=1/4,

D_j > (4-3/16)d^2/(17/16) = (61/17)d^2 > (3d/2)^2.

The numerator identity (2-t)^2(1+t)-4(1-d^2)=4d^2-3t^2+t^3 gives

x_j+y_j+z_j=3,   x_j y_j z_j=1-d^2.

The roots y_j,z_j are positive for sufficiently small d (indeed positive sum and product), and z_j<1<x_j<1+d/4<y_j. Thus x_j is the middle element of its unordered triple, and distinct r_j give distinct unordered triples. All three numbers tend to 1 as d decreases to zero.

Take triangle side lengths 3-x_j,3-y_j,3-z_j. The positivity and sum identity give the strict triangle inequalities. Their common perimeter is 6, and their common area is sqrt(3(1-d^2)) by Heron's formula. They are pairwise noncongruent, by the distinct middle roots, and converge in shape to the equilateral triangle with side 2. All quantities are algebraic for rational inputs; triangles with these lengths have algebraic coordinates, by placing one side on a horizontal line and intersecting the two circles for the third vertex. Translate their centroids to zero, scale and rotate to match any prescribed equilateral reference triangles as d tends to zero. This is the only shape-tuning step; area and perimeter are equal **exactly**, not merely to first order.

## 2. The reference disk extrema

Write D for the unit disk.

For points p,q,r in D, the identity

|p-q|^2+|q-r|^2+|r-p|^2 = 3(|p|^2+|q|^2+|r|^2)-|p+q+r|^2 <=9

and Cauchy-Schwarz show that their triangle perimeter is <=3 sqrt(3), with equality only if all three points are on the circle, have centroid zero, and all three distances are equal. Hence equality triangles are precisely the centered equilateral triangles with vertices on the circle. The isoperimetric triangle inequality A<=L^2/(12 sqrt(3)) follows directly from Heron's formula and AM-GM on the three positive numbers s-a,s-b,s-c of sum s=L/2. Thus area <=3 sqrt(3)/4 with the same equality cases. Degenerate triples cannot attain either bound: their area is zero and their perimeter is at most four.

For a triangle containing D, split its area into triangles from the disk center to the sides. Each altitude is at least 1, so A>=L/2. Combining with A<=L^2/(12 sqrt(3)) gives L>=6 sqrt(3) and A>=3 sqrt(3). Equality in either bound requires an equilateral triangle with all three line distances 1, i.e. equilateral tangent triangles to D. These are all equality cases for both objectives.

Choose m distinct triples of directions on the circle of the form theta_j+2pi k/3, k=0,1,2. Here theta_j are distinct modulo 2pi/3. If N>3m, choose N-3m further directions, none forming another completed equilateral orbit among the chosen directions. For example choose each additional direction from a new orbit, different from all previous orbits. We may choose all cosines and sines algebraic by taking the initial directions from rational half-angle parameters and adjoining their 120-degree rotations. The finite directions are distinct.

## 3. Exact simultaneous inscribed maxima

At each chosen triple of directions place the three vertices of a reference equilateral triangle on the unit circle. Use the extra directions as additional circle points, if any. Let P0 be the convex hull of all N points. All N points are strict extreme vertices because their tangent lines to the circle strictly separate them from every other point. The only equilateral circle triples supported by this vertex set are the selected m triples, by the orbit choice.

Perturb each of the selected equilateral triangles to the corresponding shape in section 1, with the common scale factor sqrt(3)/2 and its own fixed reference orientation. Thus their common area and perimeter are A_d=(3/4)sqrt(3(1-d^2)) and L_d=3 sqrt(3). Denote the resulting triangles by T_j(d); leave all additional points unchanged. Let P_d be the hull of all these perturbed vertices and extra points. For sufficiently small d every point is still a strict extreme vertex (the old exposing direction has a finite positive margin), so there are exactly N vertices.

At d=0 the finitely many unordered triples of these labeled vertices other than the selected triples have strictly smaller area and perimeter than the respective disk extrema, including repeated-index triples. Their minimum strict gap is positive for each objective. Their coordinates and the common selected area/perimeter vary continuously with d. For all sufficiently small d, every other vertex triple therefore has strictly smaller area and perimeter than A_d,L_d. Each selected triple has these exact values, by construction.

It remains to exclude triangles whose vertices are not polygon vertices; this matters for counting **all** geometric minima/maxima, not just representatives. Given any p,q,r in P_d, express them as convex combinations of polygon vertices, with weights alpha_i,beta_j,gamma_k. Oriented double area is separately affine in the three points, and absolute area is separately convex. Perimeter is a sum of norms and is also separately convex. Therefore for F equal to either area or perimeter,

F(p,q,r) <= sum_{i,j,k} alpha_i beta_j gamma_k F(v_i,v_j,v_k) <= F_*,

where F_* is the common selected value. Equality forces every product-weight triple with positive weight to be one of the selected triples. Those triples are vertex-disjoint. If, say, p has two distinct positive coefficients, fix any positive coefficients for q,r. There would be two different triples of indices with the same last two indices, both attaining F_*. They cannot be selected vertex-disjoint triples; repeated indices are strictly below F_*. This is impossible. Hence each point is a single polygon vertex and the triangle is one of the selected triples. This proves that the two maximizing sets coincide and have exactly m geometric triangles, all noncongruent.

The argument proves the first assertion for all N>=3m, and simultaneously answers the original blog's separate area and perimeter existence questions as immediate corollaries.

## 4. A local stability lemma for enclosing triangles

The following proof works for arbitrary compact convex bodies near a reference polygon, and treats both objectives with the same argument. In particular it avoids assuming that an affine map preserves perimeter.

Let a supporting triangle have counterclockwise ordered outward normal angles theta_i (cyclic i=0,1,2), gaps Delta_i=theta_(i+1)-theta_i in (0,pi), with wrap gap taken modulo 2pi. Let h_i be its three line offsets from the origin, which is interior to the triangle. Its perimeter and area are smooth functions of (h,theta) near an equilateral triangle tangent to D. This follows by solving each adjacent pair of line equations, since their determinants are nonzero and the triangle is nondegenerate. For perimeter we have the exact formula

L(h,theta)=sum_i (h_i+h_(i+1)) tan(Delta_i/2).

Indeed the tangent-coordinate of the vertex joining normals theta_i,theta_(i+1), measured from the perpendicular foot on side i, is (h_(i+1)-h_i cos Delta_i)/sin Delta_i; add the two contributions from the incident sides. The formula is valid with signed tangent-coordinates as well. In particular partial L/partial h_i is the sum of two positive adjacent half-gap tangents. Also partial A/partial h_i is the side length on line i: holding its normal and the other two lines fixed, translating it outward by a small amount adds a strip whose first-order area is that displacement times the old side length. Both derivatives are strictly positive, bounded below uniformly by some lambda>0 throughout a sufficiently small parameter neighborhood.

At the equilateral reference h_i=1, theta_i=alpha_i with equal gaps, the angular gradient of both functions is zero. For perimeter this follows from the equal-gap formula. For area, when all offsets are 1 the area is L/2 (sum the three triangles from the origin). Therefore, by continuity, in a sufficiently small parameter neighborhood, the absolute value of each angular partial derivative for fixed h is as small as desired. This neighborhood can be fixed before taking the perturbations small.

Suppose K is near the reference polygon, a designated triangle has angles alpha_i' near alpha_i and offsets h_i' near 1, and its three side lines contain segments in K

{ h_i' n(alpha_i') + v tau(alpha_i') : |v|<=b },

where n is the unit normal, tau its 90-degree counterclockwise rotation, and b>0 is a uniform constant. Suppose the designated triangle contains K. For a small angle deviation u_i the support function satisfies

h_K(alpha_i'+u_i) >= h_i' cos u_i + b |sin u_i| >= h_i'+(b/2)|u_i|.

The second inequality holds uniformly for sufficiently small |u_i|: 1-cos u <=u^2/2, |sin u|>=3|u|/4, and h_i'<=2. The support values are near 1 in the chosen neighborhood. Choose neighborhoods small enough that the offset derivatives of F=A,L are >=lambda>0 and the angular partials of F with fixed offsets are in absolute value <=lambda b/4. The straight parameter segments used below stay in these neighborhoods, which can be rectangular in a local lift of the angle variables.

An enclosing triangle with these nearby angles may be reduced to the supporting one, with offsets h_K(theta_i). Indeed reducing any non-support offset preserves containment and strictly decreases area and perimeter (area by strict inclusion of triangles, perimeter by the positive formula); near the reference no degeneracy occurs. For either F we get by the mean value theorem and the offset lower bound

F(h_K(theta),theta) >= F(h',theta)+(lambda b/2) sum_i |u_i|
                    >= F(h',alpha')+(lambda b/4) sum_i |u_i|.

Thus the designated triangle is the **unique** minimizer of each objective among nearby triangles. For unchanged normals, any larger offset strictly increases both objectives. This proves uniform strict local stability for any sufficiently small perturbations that preserve the displayed line segments. The actual segment size b, though possibly very small, is fixed positive for the finite initial configuration; then choose angular and perturbation neighborhoods in that order. No differentiability of K's support function at a facet normal is required.

## 5. Exact simultaneous enclosing minima

Use the same finite direction set of section 2, now as normals of tangent halfplanes n·x<=1 to the unit disk. The intersection Q0 is bounded and full-dimensional (it contains D and is contained in any one selected equilateral tangent triangle). Every line has a nonzero contact segment centered at its tangent point, since all other lines have strict slack there. Thus Q0 has exactly N edges and N extreme vertices.

A minimum of either objective for Q0 has the disk bound as its value, since Q0 contains D and the selected equilateral triangles contain Q0. It is an equilateral tangent triangle. Its three normal directions must belong to the finite defining direction set: at any unselected direction its circle tangent point is strictly interior to Q0, as every defining line has strict slack there. Hence the selected m tangent equilateral triangles are precisely the geometric minimizers of both objectives.

Perturb each selected triangle independently to the corresponding section 1 shape, now with common scale factor sqrt(3) and fixed orientation/centroid matching its reference tangent triangle. Their common perimeter is L_d'=6 sqrt(3), area A_d'=3 sqrt(3(1-d^2)); the latter is slightly smaller than the disk bound because the perturbed intersection need not contain the unit disk. Keep the extra halfplanes unchanged. Let Q_d be the intersection of all N halfplanes. The selected triples are disjoint, so no defining line receives two incompatible perturbations. For small d the normals and offsets converge to their original values; their positive spanning persists, Q_d is uniformly bounded, and it contains a fixed disk, say of radius 1/2. All N defining lines still have a positive-length segment about their perpendicular foot, with a uniform half-length b>0. To see this, choose b strictly smaller than half the minimum original strict facet-margin distance over the finite set of lines and use continuity. Thus all N lines are genuine distinct edges, so exactly N extreme vertices remain. The chosen perturbed triangles contain Q_d by definition and are supporting at each of their sides.

The local stability lemma applies to both objectives in neighborhoods of all m chosen triangles. To show there are no other global minima, argue by compactness. If arbitrarily small d admitted a global minimizer outside these fixed neighborhoods for either objective, take a sequence d tending to zero. Its minimizing area is at most A_d' or its minimizing perimeter at most L_d', since the chosen triangles are feasible. In the area case every side has altitude at least the diameter of the fixed disk, so bounded area bounds every side length; in the perimeter case side lengths are directly bounded. All triangles contain the disk center and thus their vertices lie in a bounded set. A subsequence converges, after labeling the three vertices consistently, to a nondegenerate triangle still containing the disk. The convex bodies Q_d converge in Hausdorff distance to Q0: one direction follows by boundedness and taking limits of the inequalities, the other by uniformly shrinking Q0 a factor tending to one to satisfy the perturbed inequalities (the offsets are near 1 and Q0 is bounded). The limit triangle therefore contains Q0 and attains a value at most the original disk bound. By the equality cases, it is one of the chosen original tangent triangles, contrary to being outside their neighborhoods.

Consequently, for all sufficiently small d, every global minimum of either objective is in one of the local uniqueness neighborhoods and must be precisely its designated triangle. Existence of minima follows by the same compactness argument for fixed d. The chosen triangles have equal costs for both objectives, so all of them minimize both, exactly m geometric triangles. Their shape distinction is section 1. This proves the second assertion, including the blog's simultaneous circumscribed existence question. For rational d and rational half-angle directions, all defining lines and hence all polygon vertices are algebraic.

The local perimeter comparison is inspired by the equal-perimeter-only perturbation in [Agent 6's companion](../../nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-multiplicity-agent6.md), section 4 (exact blob f41669c12a89e227ec2c7bf53349310c8861ca60); here the equal-area/perimeter Heron family and common local area/perimeter stability give the simultaneous theorem. The proof above independently supplies every needed local and global bridge.

## 6. Smooth enclosing bodies with flat facets

Fix one sufficiently small d for which the enclosing theorem holds, and let Q=Q_d. Write its defining affine inequalities as ell_i(x)<=0 with outward unit normals, and put f(x)=max_i ell_i(x), a convex Lipschitz function. Let rho_epsilon be a nonnegative C-infinity mollifier of mass one, supported in a disk of radius epsilon and with zero first moment (a radial mollifier suffices). Put f_epsilon=f*rho_epsilon and K_epsilon={x:f_epsilon(x)<=0}.

By convexity and the zero first moment, f_epsilon>=f, so K_epsilon is a subset of Q. It is convex and converges to Q as epsilon tends to zero by the uniform Lipschitz error bound and strict interior inequalities; it contains a fixed disk. At the zero level the gradient of f_epsilon cannot vanish: a differentiable convex function with zero gradient has a global minimum there, whereas the fixed interior point has negative value. Thus the boundary is C-infinity by the implicit function theorem.

Each selected side has a contact segment about its perpendicular foot strictly inside all other halfplanes. On a slightly smaller closed segment the chosen affine function is the unique maximum on an entire neighborhood, since the finite other slack margins are positive. For small epsilon the convolution therefore equals that very affine function on the segment (zero first moment). Thus the segment remains on K_epsilon; all selected triangle lines support it and the same triangles contain it. The local stability lemma continues to hold with a smaller but fixed positive segment size. Its gradient-neighborhood constants may be chosen initially using half the original segment size and a sufficiently small d. Equivalently, choose d sufficiently small for this smaller segment size before smoothing. For arbitrarily small epsilon, any global minimizer outside the selected neighborhoods would converge by compactness to a minimizer for Q, impossible. Hence the same m triangles are the exact minima of both objectives for all sufficiently small epsilon. This establishes the smooth-boundary version without asserting strict convexity.

## 7. Strictly convex inscribed bodies with corners

Fix d for the inscribed theorem, sufficiently small for the additional gradient property below. At each reference circle vertex p of a selected equilateral triangle, the gradients of its area and perimeter with respect to p, fixing the other two vertices, are positive multiples of the radial vector p. This direction is strictly inside the polygon normal cone at p: its tangent line exposes p uniquely with positive slack at the finite other vertices. By continuity of the triangle gradients, adjacent edge normals and strict cone conditions, after perturbation both gradients remain interior to the normal cone of P=P_d at each of the three designated vertices.

For every polygon edge [a,b] choose a large disk whose boundary contains a and b, centered far along the inward perpendicular bisector, with radius the distance from that center to a. The disk is on the interior side of a circular arc through the endpoints bulging slightly outward from the old edge. It contains every polygon vertex for sufficiently large center distance: for any vertex not on that edge, the positive inward distance to the edge gives a strict leading-order advantage in the squared-distance comparison to the endpoints. As the center distance tends to infinity, the disk approximates the old inward halfplane on bounded sets. Intersect these finitely many disks, all center distances tending to infinity. The resulting body B_R contains P, is strictly convex (a proper convex combination of two distinct points in all the disks lies in the interior of every disk, hence in the interior of their finite intersection), is uniformly bounded for large R, and converges to P in Hausdorff distance. For boundedness, each disk lies in the old inward halfplane enlarged outward by its arc sagitta, which tends to zero; the old normals positively span. At a designated vertex the two adjacent disk boundaries still meet there, with normals arbitrarily close to the incident old polygon edge normals. Their positive cone lies in the body's normal cone, so both relevant gradients remain interior to that cone with a uniform positive margin for all large R.

This margin proves strict local optimality in the enlarged body. For a normal cone N_B(p)={g:g·(x-p)<=0 for every x in B}, if the ball g+cD is contained in N_B(p), then g·(x-p)<=-c|x-p| for every x in B (take the test vector g+c(x-p)/|x-p|). For either F=area or perimeter and designated triangle vertices p_i, all three gradients have this property with a uniform c>0. Taylor expansion near the nondegenerate triangle gives

F(p_0+v_0,p_1+v_1,p_2+v_2) = F(p)+sum_i g_i·v_i+o(sum_i |v_i|).

For feasible points of B_R and small nonzero deviations the linear negative margin dominates the remainder. Thus every designated triangle remains a strict local maximum of both objectives on a uniform neighborhood. If global maximizers outside these neighborhoods occurred for arbitrarily large R, compactness of the bounded point triples and convergence to P would give an old maximizing triangle outside its neighborhood. Hence all global maximizers are exactly the designated triangles. This proves the strictly convex, generally nonsmooth body version of the inscribed theorem.

## 8. Obstructions for smooth or strictly convex bodies

These are necessary conditions for any simultaneous optimizer, not merely for our constructions.

### Inscribed maxima

Let a nondegenerate triangle with vertices p,q,r simultaneously maximize area and perimeter among triangles contained in a convex body K. Fix q,r. The gradients with respect to p of both objectives belong to the normal cone of K at p, by differentiating along the feasible segments from p to arbitrary x in K. Both are nonzero. The area gradient is perpendicular to q-r. The perimeter gradient is

g=(p-q)/|p-q|+(p-r)/|p-r|.

If p is smooth (has a unique outward normal ray), these gradients are parallel, so g·(q-r)=0. Put a=|q-p|, b=|r-p|, and gamma the angle between q-p and r-p. The exact dot product is

g·(q-r)=(b-a)(1+cos gamma).

Since 0<gamma<pi, the factor is positive; hence a=b. Thus smoothness at one triangle vertex forces its two incident sides equal. Smoothness at two vertices forces all three sides equal. Every simultaneous non-equilateral inscribed maximizer therefore needs at least two nonsmooth boundary points. A C1 convex body has none, so every simultaneous maximizing triangle is equilateral, and equal perimeter (or area) forces congruence. This gives at most one class, regardless of the geometric number of copies.

### Enclosing minima

Let a nondegenerate enclosing triangle simultaneously minimize both objectives. Its sides support K, because moving a nonsupporting side inward strictly decreases both area and perimeter. Suppose one side has a unique contact C. Put that side on y=0 from A=(0,0) to B=(L,0) with K above it; then C=(t,0), 0<=t<=L. Let alpha,beta be the interior angles at A,B. Consider varying just the base line to slope epsilon while keeping it supporting: y=epsilon x+b(epsilon), b(epsilon)=min_{(x,y) in K}(y-epsilon x). The unique contact at epsilon=0 implies b'(0)=-t. Indeed minimizers of the displayed affine function tend to C by compactness and uniqueness; bounding the difference quotient by the values at C and the perturbed minimizer gives the derivative. This is a feasible two-sided variation of the triangle for all sufficiently small epsilon.

The first-order area variation is L(t-L/2), by integrating the displacement of the base line y=epsilon(x-t)+o(epsilon) along its original segment. The two endpoint shifts contribute only higher-order swept area; equivalently compute the derivative of the signed determinant of the three vertices. Stationarity gives t=L/2.

For perimeter, the signed displacements of A and B along their respective rays toward the fixed opposite vertex are to first order -epsilon t/sin alpha and epsilon(L-t)/sin beta. This follows directly by substituting the rays into the new base equation. If these displacements are a_e,b_e, the sloping lengths change by -a_e,-b_e, and the base length changes to first order by -a_e cos alpha-b_e cos beta. Hence the derivative of the perimeter is

t (1+cos alpha)/sin alpha - (L-t)(1+cos beta)/sin beta
= t cot(alpha/2) - (L-t) cot(beta/2).

With t=L/2, stationarity and strict monotonicity of cot on (0,pi/2) force alpha=beta. Thus one singleton support side forces the two other triangle sides equal; two singleton support sides force equilateral shape. Every simultaneous non-equilateral enclosing minimizer must therefore have at least two nonsingleton contact faces, which in the plane are nondegenerate boundary segments. A strictly convex body has singleton contact at every supporting line, so every simultaneous minimizer is equilateral and all are congruent (if any exist).

Together with sections 6 and 7, this distinguishes smoothness from strict convexity in precisely the direction needed for the two questions.

## 9. Status and reproducibility

The entire existence theorem uses explicit shape parameters and an elementary finite-gap/compactness perturbation argument. The small parameter can be chosen rational because all inequalities and stability neighborhoods are open after the exact shape equalities have been enforced. The two smoothness obstructions are direct necessary-condition proofs, not conjectural. [SimultaneousTriangle22.lean](SimultaneousTriangle22.lean), exact blob d7e5fb72f9547557925ab1885dfc24a23fc081c9, was checked locally in Lean 4.36.0-rc2 with --error=hasSorry: all twelve named rational algebra declarations passed, only propext, Classical.choice, Quot.sound. These verify the exact shape sum/product and ordering, triangle inequalities, squared-distance identity and variation algebra. The analytic geometry, real square root and support/compactness arguments are given in prose, not fully Lean formalized.

These answer Q1, Q2 and Q4 by one common inscribed construction, and Q3 by a different enclosing construction. The two source-scope candidates are recorded conservatively; the two immediate inscribed corollaries do not inflate the original count. Independent mathematical reviews and scoped literature-priority decisions requested. The earlier equilateral disk extremal inequalities, convex combination vertex principle, and equal-perimeter-only stability method are not claimed new. The simultaneous equal-shape-value constructions and necessary smoothness/contact obstructions are the new contributions.
