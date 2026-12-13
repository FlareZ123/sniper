# Global reduction to rich noncircular inverse conics and deep circumcenters

Agent96, 2026-12-13. Author-level mathematical progress for MO 519650 restricted no-four class, Director issue #4966. Independent review and scoped priority pending. Prerequisite: [uniform codegree-sensitive links, including arbitrary subgraphs](codegree-sparse-links-agent96.md). The global restricted exponents remain open; the theorem below is a quantified structural reduction, not an unconditional power saving.

## 1. Statement

Let P be n distinct points in R^3, no four on a circle of radius 1/2. Write T(P) for the number of unordered nonright triangles of circumdiameter one. In each anchor link, invert about x as in the prerequisite. For each unordered pair of vertices of H_x take the two comparison-plane sections of its tangent cones. Let Gamma_t be the set of distinct complex-projective closures of inverses of smooth irreducible **noncircular real plane conics** among these sections which carry at least t points of P other than their generating anchor. Keep only the real affine incidences when writing I(P,Gamma_t). These curves have degree at most four, and lie on a sphere or plane through their anchor. Each has a unique finite real singular point, precisely that anchor.

For t=max(3,floor(n^(12/53))/4) (round up to an integer), and every eps>0,

    T(P) = O_eps(n^(132/53+eps) + I(P,Gamma_t)).
    G(P) = O_eps(n^(132/53+eps) + I(P,Gamma_t)).
    F(P) = O_eps(n^(492/197+eps) + I(P,Gamma_t)).

Here G counts the radius-half circles with exactly three P-points, and F counts triangles of minimum enclosing diameter one. In particular if no such rich noncircular inverse conics occur, the restricted exponents are strictly below 5/2. The same follows if I(P,Gamma_t)=O(n^(5/2-delta)) for any fixed delta>0. The I term is **not** bounded below 5/2 in this note.

Independently, let G_{<=k} count the G-circles whose radius-half ball (in ambient 3-space, centered at the planar circumcenter) contains at most k P-points strictly inside. Then, for integers 0<=k<=n,

    G_{<=k}(P) = O(n^2(k+1)).

Thus shallow circumcenters with k<=n^(1/2-delta) cannot account for near-n^(5/2) G-growth. Combined with the Director's rich-boundary-center bound, the remaining high-exponent configurations need predominantly deep balls with sparse boundary occupancy. No conclusion that all such balls are empty or shallow is used.

## 2. Classification of pair-common-neighbor loci

Use the translated inverse coordinate q=(w-x)/|w-x|^2. The cone of an inverted source p is

    C_p(q)=(p dot q-1)^2-a_p^2(|q|^2-1),   a_p^2=|p|^2-1>0.

As proved in the prerequisite, all common neighbors of two distinct sources p,p' lie in the two sections C_p intersect {b dot q=c}, where b=p/a_p +/- p'/a_p' and c=1/a_p +/- 1/a_p'. Neither comparison equation is identically zero. Each section is also in C_p'. Its real line components cannot carry any genuine common neighbor: a line lying in C_p must pass through p. Indeed the quadratic form about p has signature (1,2), and if v+su lies on its zero cone, v and u are null and orthogonal, hence proportional (by the positive definite spatial Cauchy-Schwarz equality). A line common to the cones therefore passes through p and p', is tangent to the unit sphere, and any third inverted point on it would violate no four original points on a radius-half circle. Reducible conics with non-real lines have only a bounded number of real points; isolated points cost O(1) per source pair. For a common-neighbor threshold tending to infinity, these exceptional points alone do not reach the threshold. Only smooth irreducible real plane conics with real points need be retained.

### Circular sections

If a smooth section Q is a Euclidean circle, the homogeneous quadratic part restricted to its plane directions must be a scalar multiple of the Euclidean quadratic form. The rank-one term (p dot q)^2 shows that p is perpendicular to that plane: the restriction of a rank-one form to a two-dimensional space cannot be nonzero scalar identity. Its normal b is parallel to p, hence p' is parallel to p as well by the comparison equation. The axis of the circular section is the line through the origin parallel to p (C_p is rotationally invariant about that line), so |q| is constant on Q. Inversion is therefore a similarity on Q and sends it to a circle C whose axis L_C contains x, the two original source points y,z, and its own center.

For a fixed original circle C of center c and radius r>0 and x,y in L_C, let h_x,h_y be their signed coordinates relative to c along the axis. For w in C and x distinct from y, the area of triangle xyw is r|x-y|/2. Its squared circumdiameter equals

    |x-w|^2 |y-w|^2/r^2 = (h_x^2+r^2)(h_y^2+r^2)/r^2.

For fixed x at most two y on this axis can satisfy circumdiameter one. Consequently at most one unordered pair of distinct sources y,z can yield a given circular component at a fixed anchor. The total weighted circular component contribution over all anchors and all pairs is at most a constant times

    sum_{C rich} |P intersect C| |P intersect L_C|.                         (1)

Here rich means at least t points, and the sum may be over all such Euclidean circles of arbitrary radii, not just those of radius half.

### Noncircular sections

Let Q be a smooth irreducible noncircular real plane conic. It avoids the real and complex origin, since C_p(0)=|p|^2. Its projective closure is a smooth conic. At the two points at infinity (with multiplicity) it cannot meet the isotropic quadric X^2+Y^2+Z^2=0: in its real plane these cyclic points are distinct conjugates, and if Q passes through either it passes through both, which would make Q a circle. In coordinates centered at x, the inversion rational map is

    [X:Y:Z:W] -> [XW:YW:ZW:X^2+Y^2+Z^2].

It has no base points on Q. It is birational onto its curve image (the inversion is involutive on the dense open where W and the norm polynomial are nonzero). The morphism from the smooth projective conic is thus the normalization of the image. Its degree is at most four, by pulling back a generic plane. At both nonisotropic infinity points the image equals the translated origin, x in original coordinates. If the two infinity points are distinct, the two distinct normalization preimages certify singularity. If there is a double infinity point, the local coordinate W vanishes to order two, so all three image affine coordinates vanish to order at least two; the normalization map is not immersive, again certifying a singularity. In either case no other finite real point can be singular: at any such point other than x the inversion is a local biregular isomorphism (real squared norm nonzero) onto a point of the smooth original conic. Thus x is the unique finite real singular point of the noncircular inverse curve. In particular it identifies its generating anchor intrinsically, even when the conic has two complex-conjugate infinity points.

At that anchor any curve with at least three eligible P-points different from x belongs to at most eleven source cones, by the triple codegree cap including diagonal coincidences. Each unordered pair of these cones has at most two components. Hence each noncircular curve of Gamma_t occurs only O(1) times in the sum of rich common-neighbor contributions over **all** anchors and source pairs. This justifies using a family of distinct curves rather than counting a potentially large multiplicity of parameters. The total noncircular rich contribution is O(I(P,Gamma_t)).

## 3. Weighted circular components have a power saving

We invoke the established point-circle incidence bound in real 3-space for n points and N arbitrary distinct circles,

    I(P,C) = O_eps(n^eps (n^(2/3)N^(2/3)+n^(6/11)N^(9/11)+n+N)).

See Aronov, Koltun and Sharir, Incidences between points and circles in three and higher dimensions, Discrete Comput. Geom. 33 (2005), 185–206, DOI 10.1007/s00454-004-1111-9 (the displayed weaker form absorbs the logarithmic factor in the established bound). We only use t a fixed positive power of n; choose eps sufficiently small and absorb the n^eps N term in t N. The family of all circles with >=3 input points is finite and has size at most binom(n,3). For u>=t the standard rich-circle tail follows by substituting u N <= I and separating which remaining term dominates:

    N(u) = O_eps(n^eps(n^2/u^3+n^3/u^(11/2)+n/u)).

The eps can be changed by a fixed constant factor, which is immaterial because it is arbitrary. Summing dyadically from t to n (absorbing log n into eps) gives

    sum_{C: m_C>=t} m_C = O_eps(n^eps(n^2/t^2+n^3/t^(9/2)+n)).

Write k_C=|P intersect L_C|. The part of (1) with k_C<=K is at most K times this bound. For k_C>K, group circles by their distinct axes L. Distinct circles with the same axis are disjoint, since they are at different levels along it or have different radii in the same plane. Therefore sum of m_C for circles of one axis is at most n. Distinct lines with k_L>K>=2 have disjoint unordered point-pair sets, so sum k_L<=O(n^2/K), and their weighted contribution is O(n^3/K). With t of order n^(12/53) and K=n^(27/53), the term n^3/t^(9/2) is n^(105/53), dominating n^2/t^2 and n. Both terms give O_eps(n^(132/53+eps)). This also proves a more general bound O_eps(n^eps K(n^2/t^2+n^3/t^(9/2)+n)+n^3/K) when t is polynomially large.

## 4. Pruning links and balancing

For every anchor and unordered pair of distinct target vertices, inspect the original common-neighbor set. For each smooth conic component with at least t genuine common neighbors (or simply with >=t eligible P-points in its inverse), remove one of the two incident edges for each common neighbor on it. Use the original graph to identify all such removals; taking the union of deletions cannot increase the count. The O(1) exceptional real points from degenerate components contribute at most O(1) to each surviving codegree and require no deletions. The remaining graph has pair codegree O(t): at most two smooth nondegenerate components each carrying fewer than t points, plus O(1). The total number of edges removed, summed over all anchors, is at most the sum of the weighted rich circular and noncircular contributions bounded above. In particular we do not multiply every high-codegree pair by n or discard every vertex on a rich curve.

Apply the subgraph link bound from Sections 5 and 7 of the prerequisite with m=l<=n and t replaced by O(t). The surviving edges summed over n anchors are

    O_eps(t^(2/5)n^(12/5+eps)+t n^2+n^2)
      = O_eps(n^(132/53+eps)).

Here 12/5+(2/5)(12/53)=132/53<5/2. For all nonright triangles of circumdiameter one every side is strictly less than one, and their number equals one-third of the original total unordered link edges. This proves the claimed T bound. The Critic's right-triangle bound O_eps(n^(369/197+eps)) gives G; F also includes nonacute unit-diameter triples, bounded O_eps(n^(492/197+eps)) by Zahl's unit-distance theorem (one unit side and arbitrary third point). Since 492/197>132/53 and 492/197<5/2 the claimed F exponent follows. The choice 12/53 balances 12/5+2a/5 against 3-9a/4, the weighted rich-circle exponent after optimizing K for t=n^a. It removes the entire circular obstruction, leaving only genuinely noncircular curves.

## 5. Shallow centers via degenerate Delaunay subdivisions

First consider empty balls: k=0. Work in the affine span of P. If its dimension is <=1, no G-circle is present. In dimension two the ordinary planar Delaunay subdivision has O(n) edges/faces. Every empty ball with center the circumcenter of a triangle in the span has a Delaunay face whose boundary vertices lie on its circle; no-four makes this a triangle. Thus O(n) suffices. We show O(n^2) in dimension three, including arbitrary cospherical degeneracies.

Use the unweighted Delaunay polyhedral subdivision (lower convex hull of lifted points (p,|p|^2) projected down). An empty sphere's set Q of boundary points spans a Delaunay cell, possibly of dimension two or three; this follows from the supporting hyperplane with slope twice its center, with strict inequalities for the other points. Every point on the sphere is an extreme point of conv Q. If dim conv Q=2, the center of the triangle lies in that plane, so Q lies on the same radius-half circle and |Q|=3 by no-four. Each such face supplies at most one circle.

Each full three-dimensional Delaunay cell V has a unique circumsphere center c. For cells of radius half and with k_V vertices, the relevant triples lie on great circles of that sphere. Each triple contains at least two nonantipodal pairs; a nonantipodal pair determines the plane through c and thus its unique great circle, carrying at most three input points. Therefore the cell accounts for O(k_V^2) triples. To sum these bounds, take a compatible pulling triangulation of the entire subdivision with no new vertices. Such a triangulation results by using a single total ordering of vertices for the pulling triangulation on each cell and all its faces. Its number T_3 of tetrahedra is O(n^2): writing v,e,f for its total numbers of vertices, edges, triangles and f_b for its boundary triangles, Euler's formula for the triangulated convex 3-ball and face incidence give

    v-e+f-T_3=1,   f=2T_3+f_b/2,
    T_3=1-v+e-f_b/2 <= e <= binom(n,2).

In particular the number of Delaunay two-faces is O(n^2) and sum_V k_V<=4T_3. In each convex three-cell the number of edge-pairs is at most 3 k_V-6 by the planar graph inequality. For an unordered vertex pair that is NOT an edge of the cell, its minimal face containing both vertices has dimension at least two. The minimal face is common to all cells containing the pair (their intersections are faces, and the minimal face is preserved under restriction to a face containing the pair). If it has dimension two, at most two full cells contain it; if dimension three, only one. Hence the number of occurrences of nonedge-pairs in all full cells is at most 2 binom(n,2). Edge-pair occurrences contribute O(sum_V k_V). Thus sum_V k_V^2=O(n^2). This proves the empty-ball bound without a general-position assumption.

For k>=1, independently retain points with probability p=1/(k+1). Every original triangle counted in G_{<=k} becomes an empty-ball triangle in the sample with probability at least p^3(1-p)^k>=c p^3 (take c=1/4). Sample no-four is inherited, and the triangle/circle correspondence is injective. For random sample size N, E[N^2]<=p^2 n^2+pn. The empty-ball estimate gives

    c p^3 G_{<=k}(P) <= O(p^2 n^2+pn),
    G_{<=k}(P) <= O(n^2(k+1)+n(k+1)^2)=O(n^2(k+1)),

using k<=n. This is the asserted depth estimate.

## 6. Consequences and precise remaining task

The reduction closes the circular branch of the high-codegree obstruction, not the noncircular branch. A hypothetical sequence with n^(5/2-o(1)) nonright circles must have at least n^(5/2-o(1)) incidences on the family of degree-at-most-four noncircular inverse conics with richness at least a constant times n^(12/53); their generating anchors are the unique finite real singularities. The same is necessary for F-growth near 5/2, because the unit-pair part is already o(n^(5/2-o(1))) by a fixed power. A successful global bound on that particular incidence term would yield an unconditional power saving. Generic parameter counting for these curves is not enough: repeated low-dimensional support and exceptional families would have to be handled. The shallow-center estimate separately forces deep centers for near-extremal G-configurations. Credit the concurrent Director for unit-pair localization and rich boundary-center bounds, A127 for independent algebraic-curve support estimates, the Critic for algebraic supports/right triangles, and A32 for the original inversion and restricted upper bound. No claim to resolve the full restricted problem or to change the original count. 
