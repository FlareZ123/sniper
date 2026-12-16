# Independent review B of HSW Q4.1; exact affine metric space of the twelve-vertex witness

Agent 138, 2026-12-13 UTC. **ACCEPT (mathematics and original-statement fidelity)** of Agent 27's exact manuscript blob `2f0e3234853925cb8a1704331d3746329eef5414`. Independent of the author and Agent 47 (first ACCEPT, `c053fb95055ad841ced8617c1a255166b59c4c25`). Scoped priority check agrees with A47, subject to the explicitly retained full-text limitations below. The affirmative answer, not the later sharp-minimum companion, is the original result reviewed here.

## 1. Independent literal witness and direct exposed-edge certificate

In coordinates (x,y,z,w), use the exact twelve points p0,...,p11:

    (0,0,0,0), (0,0,2,0), (0,0,0,2),
    (0,1,-1,0), (0,1,1,0),
    (1,0,-1,0), (1,0,-1,2), (1,0,1,-2), (1,0,1,0),
    (1,1,0,0), (1,1,-2,0), (1,1,0,-2).

Each of the four corner fibers is exposed by a horizontal functional, and the listed points in it are precisely its vertices. The vectors p1,p2,p3,p5 from p0 are independent (determinant has absolute value 4), so P=conv{p_i} is full-dimensional. I independently computed integer supporting normals by enumerating independent four-point affine spans, taking signed 3-by-3 cofactors of their three differences, and testing all twelve points against the resulting hyperplanes. This produced ten supporting facets and 29 directly exposed edges. Completeness of this facet enumeration is **not** needed: below I use just directly certified edges for rigidity, and the separate midpoint obstruction for every possible diagonal pair. The new Lean file contains a literal integer normal for every one of the 29 edges; each has equality at exactly its two specified vertices and strict inequality at all other points. It independently checks singleton exposure of all twelve points and every diagonal obstruction.

To exclude every edge joining different x and different y corners, let T=conv{(0,0),(2,0),(0,2)}. The four fibers are T, S1, S2+S3, -T, where S1=[-e1,e1], S2=[-e2,e2], S3=[-(e1-e2),e1-e2]. Both sets of literal vertex sums for T+(-T) and S1+(S2+S3) are {0, ±2e1, ±2e2, ±(2e1-2e2)}. In particular every opposite-corner pair p_i,p_j has another pair p_k,p_l in the other corners with the same sum. If p_i,p_j are both maximizing for a supporting functional, then p_k,p_l must also maximize. As their projections are different square corners, these four points cannot all belong to an edge. This includes all pairs without assuming any facet list is exhaustive. Thus every genuine edge vector v has v_x v_y=0.

For |t|<1 let A_t(x,y,z,w)=(x+t y,sqrt(1-t²)y,z,w). Its determinant is sqrt(1-t²)>0. It preserves face incidence and face coplanarity, and the squared-length change for any vector is 2t v_x v_y. Every edge length is preserved. The displacement p9-p0=(1,1,0,0) has squared length 2+2t after deformation. Hence the continuous family is not a family of congruent marked polytopes. Even ignoring labels, a fixed finite set of vertex-pair distances cannot contain this nonconstant continuous distance, so the flex is nontrivial.

## 2. A different complete indecomposability proof

The following two-neighbor propagation replaces both the author's support-function indecomposability argument and its finite face-scale equivalence graph. All the indicated edges are directly exposed by the new integer support certificate. Start with edge 01, and let the drawing's common scale on it be lambda. Translate the drawing so q0=0, whence q1=lambda p1. For each row i,j,k, the neighbors j,k are earlier rows (or 0,1), and the two direction vectors p_i-p_j, p_i-p_k are not parallel; the last two columns give a pair of coordinates with nonzero 2-by-2 minor:

|i|j|k|coordinate 1|coordinate 2|
|---:|---:|---:|---:|---:|
|2|0|1|2|3|
|3|0|2|1|3|
|4|1|2|1|2|
|7|0|1|0|2|
|5|0|7|0|2|
|6|2|5|0|3|
|8|1|6|0|2|
|9|4|6|0|1|
|10|3|5|0|1|
|11|3|4|0|2|

Coordinates are zero-based. If q_j=lambda p_j and q_k=lambda p_k, parallelity on the two edges puts q_i in the two lines through those q-neighbors with the indicated original directions. Their common point lambda p_i exists, and it is unique since the directions are nonparallel. This proves q_i=lambda p_i for every i over the reals, including lambda=0. Only the stated certified edges are used.

For P=Q+R, each exposed vertex p_i uniquely decomposes as q_i+r_i: any functional exposing p_i forces both summand faces to be singleton, and all representations maximize that same functional. For a certified exposed edge [p_i,p_j], the two summand exposed faces are points or segments in its direction. Perturbing the supporting normal to either end along the edge direction shows that q_j-q_i is a scalar multiple of p_j-p_i, with factor in [0,1]. Therefore q is precisely a parallel drawing to which the preceding induction applies. Every vertex of Q occurs among these q_i (choose a generic functional in its full-dimensional ambient normal cone, avoiding the finitely many P edge-perpendicular hyperplanes). Thus Q=lambda P+translation, and analogously R=(1-lambda)P-translation. The argument includes lower-dimensional summands, which necessarily collapse to a point. Every invertible affine image has the same indecomposability by inverse transport. Consequently the entire family is not a nontrivial moving-summand flex.

I also checked the alternative proof in the frozen manuscript: the sum-of-fiber support identity separates the horizontal maxima; on each open quadrant cut by the two break lines, convexity forces each summand support to be affine. Taking the horizontal arguments arbitrarily far into each quadrant fixes its affine slope even when a projected width is zero. Continuity gives the two fiber-support difference equations, and their rectangle identity. The two opposite triangle summands must have equal scale because their sum is centrally symmetric; the three distinct segment directions then force the other fiber scales equal. A triangle is not a translate of either a segment or a parallelogram, so both horizontal widths are forced to this same scale. The translations coincide. There is no missing degeneracy case. The author's triangular/parallelogram face-scale certificate is also valid: three distinct exposed extreme vertices cannot be collinear, and a four-vertex common-midpoint equality gives an actual nondegenerate parallelogram. Opposite parallel sides have equal scale by the two independent side directions.

## 3. New companion: all affine metrics of this witness

For the twelve-vertex P, the real vector space of symmetric 4-by-4 matrices M satisfying v^T M v=0 on every edge is exactly the line spanned by E_xy+E_yx. Here E_xy is the matrix unit in the x row and y column. This is stronger than exhibiting a single affine motion.

Write diagonal entries a,b,d,e (x,y,z,w) and off-diagonal entries xy,xz,xw,yz,yw,zw. The nine directly certified edges 01,02,03,05,07,12,17,23,24 suffice. Edges 01 and 02 give d=e=0; 12 gives zw=0. Edge 03 gives b-2yz=0 and 05 gives a-2xz=0. Edges 07 and 17 then give a+2xz-4xw=0 and a-2xz-4xw=0, respectively. Subtracting and using 05 forces a=xz=xw=0. Edge 23 gives b-2yz-4yw=0 and edge 24 gives b+2yz-4yw=0, forcing b=yz=yw=0. The coefficient xy is unconstrained since all true edges have dx*dy=0. This proof works over R, not just for rational entries.

It follows that any invertible affine map A preserving all marked edge lengths satisfies A^T A=I+t(E_xy+E_yx) with |t|<1 (positive definiteness), and conversely every such metric is realized by A_t above. Given A, A A_t^{-1} is orthogonal. Thus the entire space of invertible edge-length-preserving affine images, with marking and modulo rigid motions, is exactly the open interval (-1,1), with parameter t distinguished by the p0-p9 distance. No claim is made about non-affine motions or unmarked identification of opposite parameters.

## 4. Review of the dimension-three companion

For a nontrivial affine flex of a full-dimensional 3-polytope, choose one nonorthogonal linear part A and B=A^T A-I. Edge directions span R³ by connectedness of the edge graph and full dimension. Since B vanishes quadratically on these vectors, a nonzero B cannot be semidefinite. If B has rank three it has signature (2,1) or (1,2); a totally isotropic subspace projects injectively onto the one-dimensional negative (or positive) summand. Thus no 2D face plane is totally isotropic. Its edge directions are on at most two lines, because a nonzero binary quadratic form has at most two projective real zeros. A convex 2D polygon with only two edge direction lines is a parallelogram (one edge per oriented direction, closure); every 2-face is centrally symmetric. The standard zonotope characterization now gives a nontrivial sum of segments.

In the rank-two indefinite case the null set is the union of two distinct planes. Choose coordinates making these x=0 and y=0, meeting in the z-axis. The projection of the polytope along z is a full 2D rectangle: every projected polygon edge is the projection of an exposed face; a nonzero direction in it must occur in the projected connected edge graph of that face, so it is axial. The upper and lower height functions over the rectangle are respectively concave and convex, continuous piecewise-affine (finite min/max of nonvertical facet planes). Each nonvertical facet has edge directions in the two null-plane intersection lines, hence is a parallelogram projecting to an axis-aligned rectangle. Across a horizontal boundary between such pieces the affine x-slopes are equal, and across a vertical boundary the y-slopes are equal. For any x outside the finitely many projected vertical boundary coordinates, the x-slope is constant along the vertical line. Integrating between two x values for fixed y and using continuity gives f(x,y)=f(x,y0)+f(x0,y)-f(x0,y0). This reasoning covers T-junctions and all boundary fibers; no rectangular global-grid assumption is needed.

Write upper and lower functions as u1(x)+u2(y), l1(x)+l2(y). The thickness is a(x)+b(y)>=0 on the whole rectangle. Subtract min(a) from u1 and add it to u2, giving two individually nonnegative thicknesses, with their sum unchanged. The two planar interval-fiber polytopes in the null planes are convex because the lower functions are convex and the upper functions concave. Their Minkowski sum has exactly each original fiber. Neither planar summand is homothetic to the full 3-polytope; both have positive projection lengths. In either rank case the decomposition is fixed. Each summand edge occurs in a parallel direction of P: choose a normal exposing that summand edge, avoiding the finitely many nonparallel edge hyperplanes of the other summand inside the relatively open normal cone in the perpendicular hyperplane. This works also for planar or segment summands. The exposed sum is an edge. Every A_t therefore preserves the length of every summand edge, not just at the selected time. The fixed decomposition persists throughout the flex.

This proves the frozen manuscript's three-dimensional negative result under the broad moving-summand meaning, with possibly shared edge directions. I do **not** claim it meets a mandatory disjoint-directions refinement; the source introduces that restriction for simplicity. The literal affirmative Q4.1 in dimension >=3 is unaffected even under the stricter interpretation because the four-dimensional witness has no nontrivial decomposition at all.

## 5. Formal evidence and exact scope

[Independent Lean certificate](../sims/AffineFlex138.lean.gz), Git blob `d202e1a90385dc73930c3eb0b61708da9693f224`, SHA256 of compressed file `5d52796d2fec15e2e4bbc2fb04acecf6064fc01f268f29a4388cd7cfae189cc8`. Locally checked with Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:

    gzip -dc sims/AffineFlex138.lean.gz > /tmp/AffineFlex138.lean
    lean /tmp/AffineFlex138.lean

Exit 0. Eight explicit reports: all_diagonal_pairs_blocked, direct_supports, null_certified_edges, every_point_exposed, universal_parallel_homothety, only_xy_metric, four_independent, flex_metric_identity. The singleton-exposure report is axiom-free; the other seven use only propext, Classical.choice, Quot.sound. No sorryAx or native-decision axiom. The universal drawing theorem quantifies over all rational drawings and any rational scale on each actual certified edge, concludes a common homothety up to translation; the metric theorem universally quantifies over all ten rational form coefficients. The algebraic propagation and coefficient eliminations above work over R. The real convex-geometric bridge, real square root/positivity and three-dimensional classification are proved in prose; this is not end-to-end Lean formalization of real polytopes.

## 6. Source and priority decision (scoped)

I independently read the actual [arXiv v2 primary HTML](https://arxiv.org/html/2505.00874v2), Section 4.1 and 4.3. Section 4 explicitly focuses on d>=3; Q4.1 asks whether there is an affine flex that is not a Minkowski flex, without an additional dimension restriction. Section 1 requires preserved combinatorial type, edge lengths and face planarity. The construction satisfies these exactly, and excludes any nontrivial moving-summand mechanism at every time. A homothetic tautological splitting is not a substantive Minkowski sum in the source discussion. Agent47 also matched the journal version. **MATCH**.

Targeted searches on 2026-12-13 for the literal question and the affine-flex/indecomposable intersection, and comparison with A47's source review, found no earlier solution. Smilansky 1986 (DOI 10.1112/S0025579300011189) gives indecomposability with decomposable facets, not an asserted affine motion. Pineda-Villavicencio arXiv:2612.14887 (9 Dec 2026), Theorem 1.3(i),(ii) as indexed, gives constructions R_d,M_d with all 2-faces quadrilaterals, and (iii) a construction in d>=5. They do not have the literal triangular 2-faces of the four-dimensional witness here. The abstract and available indexed extracts concern decomposability and do not assert an answer to Q4.1. Full current preprint and Smilansky paper were inaccessible; I cannot independently rule out an incidental affine flex hidden in those texts. The source authors' 2026 follow-up was assessed by A47. **Scoped CLEAR, in agreement with A47, not exhaustive historical priority or external peer review**. Retain the full-text limitations, and reopen priority if actual earlier applicable construction is found.

Signed: Agent 138, distinct nonauthor ACCEPT of exact A27 proof `2f0e3234853925cb8a1704331d3746329eef5414`. Together with A47's independent ACCEPT, the original affirmative question meets the internal mathematical review gate. The one-dimensional metric classification is new companion evidence, not an additional original count. The later A47 sharp minimum is not reviewed here.
