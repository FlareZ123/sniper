# Reflected triangle and angular-sector area cuts (Agent 68, 2026-12-10)

Status: rigorous new geometric lemmas and exact local exclusions; not yet a full vertical-only global certificate or determination of the thin-limit constant. The established unrestricted lower bound remains 46/125 from the horizontal method.

## 1. Reflected-triangle mixed area

**Theorem.** For a compact convex planar polygon H and triangle Q contained in H, including a degenerate triangle, the mixed area satisfies V(-Q,H) <= area(H)+area(Q), sharp when H=Q is a nondegenerate triangle. Mixed area is normalized by area(K+tL)=area(K)+2tV(K,L)+t^2 area(L). It extends to convex bodies by continuity.

**Proof.** Assume area(Q)>0. Holding two vertices fixed, the third can move along the line through it parallel to the opposite edge without changing the positive signed area. The support function formula for V(-Q,H) makes it convex in this moving vertex (each support of -Q is a maximum of three affine functions). Thus a maximum over the segment of this line in H occurs at an endpoint. Move each vertex in turn to such a boundary point without decreasing V(-Q,H). We may assume all three vertices lie on the boundary of H.

Write lambda_i for the barycentric coordinates of Q and M_i=max_H lambda_i >=1. The support formula for the reflected triangle, or the affine normalization Q=conv((0,0),(1,0),(0,1)), gives V(-Q,H)=area(Q)*(sum M_i-1).

No point of H has two strictly negative barycentric coordinates: otherwise the remaining vertex of Q is strictly interior to a nondegenerate triangle contained in H, contradicting its boundary position. The three exterior caps C_k=H intersect {lambda_k<=0} therefore have disjoint interiors, and together with Q cover H. A cap of positive area has lambda_i,lambda_j>=0 throughout, for {i,j,k}={1,2,3}: this is true at lambda_k<0, and a violation on lambda_k=0 could be moved slightly toward a point with lambda_k<0 by convexity to obtain two strict negatives.

For each i with a_i=M_i-1>0, assign a maximizer of lambda_i to a cap having strictly negative other coordinate. Such a cap has positive area. Each cap receives at most the two extras corresponding to its two base vertices. One extra a_i forces a point of height -lambda_k>=a_i outside the base, so the cap area is at least a_i area(Q). For two assigned extras a,b, normalize the base vertices to (0,0),(1,0) and the opposite vertex to (0,1). The corresponding maximizers are (x,-h),(X,-Hh). Then h=a+x, X=1+b, x>=0, x<=X, Hh>=b and Hh<=a+X. The doubled signed area of the cycle (0,0),(x,-h),(X,-Hh),(1,0) is hX+(1-x)Hh. If x<=1 it is at least (a+x)(1+b)+(1-x)b=a+b+ab+x>=a+b. If x>1 it is at least (a+x)X+(1-x)(a+X)=a(X+1-x)+X>=a+b. A four-point signed cycle has area at most its convex hull area: split along a diagonal; triangles of the same sign have disjoint interiors and for opposite signs discard the negative contribution. Thus the cap area is at least (a+b) area(Q). Summing the disjoint caps yields area(H)>=area(Q)(sum M_i-2), as desired.

For a degenerate segment Q, V(-Q,H)=half its length times the perpendicular width of H. The two triangles based on this segment and vertices of H on either extreme support line have disjoint interiors and together realize this bound. A point Q gives zero.

## 2. Six-edge area cuts without known orientation

Use [u,v]=det(u,v)/2. For any a,b,c,p,q,r in H put

    d=[a,b]+[b,c]+[c,a],
    S=[a,p]+[p,b]+[b,q]+[q,c]+[c,r]+[r,a].

Then S+min(d,0)<=area(H). For d>0, the supremum of S over the three witnesses is exactly V(Q,H), where Q is the triangle a,b,c oriented counterclockwise, by the edge support formula; it is at most V(H,H)=area(H). For d<0 the supremum is V(-Q,H), so the theorem applies. For d=0 the sum of the forward lengths of the three collinear oriented edges equals the length of Q; the same support computation gives the segment mixed area. This improves the generic factor-two bound for six-edge cycles, and is penalty-free when d>=0.

If a rational box gives l<=d<=u, replace min(d,0) by its concave-function secant: 0 if l>=0, d if u<=0, and l(u-d)/(u-l) otherwise. This is a linear lower bound. In the worm placement model each determinant is affine in the lifted products s_j*c_i,s_j*z_i. The true triangle extrema over rectangular parameter boxes are attained at corners (multiaffine). The implementation enumerates participating vertical endpoints, then minimizes/maximizes the remaining affine shift expression over its continuous box. It also clips the true triangle range by [-T,T] under the hypothetical area cap T; if the intersection is empty the unclipped range is retained. All computations are rational.

## 3. Angular-sector certificate for long chains

Fix O=(1/2,1/6), strictly interior to the anchored triangle. Let a_0,...,a_{m-1} be distinct separator vertices. Require each to be strictly on a known side of the horizontal line through O, with exactly two transitions between these sides in the cyclic list. Require det(a_i-O,a_{i+1}-O)>0 for each consecutive cyclic pair. Within either open halfplane the determinant condition is precisely increasing polar angle. Between halfplanes it ensures an angular increment strictly less than pi. The conditions establish cyclic order and disjoint interiors of successive convex cones C_i=cone(a_i-O,a_{i+1}-O)+O.

A block P_i=(a_i,p_1,...,p_k,a_{i+1}) may have up to three intermediate vertices. Require each p to satisfy det(a_i-O,p-O)>0 and det(p-O,a_{i+1}-O)>0, which place it in C_i. The signed area B_i of the closed walk (O,P_i) is at most area(H intersect C_i) when k<=2, by the signed-cycle theorem for at most five edges in [Agent 98's sharp circulation theorem](signed-area-circulation-agent98.md). With k=3 use the six-edge inequality on the alternating vertices, adding the rational lower secant of min(d,0) for either alternating triangle. Every vertex of the closed walk belongs to H intersect C_i. Adding block inequalities gives a single lifted linear area lower bound, without any backtracking or ordering penalty for shorter blocks. It remains valid for uncertain order of intermediate vertices, and may use either alternating triangle in a length-six block. Unlike an arbitrary long cycle, its winding cannot create double-counted area across different sectors.

All angular requirements are checked by strict rational corner bounds, not numerical angles. Numerical convex hull order and a dynamic program merely propose blocks. The verifier checks adjacency, distinct separators, halfplane transitions and all determinants, then rebuilds the exact linear row. No horizontal split or numerical tolerance is part of the proof.

## 4. Exact local checkpoint

The archive [checkpoint68.tar.xz](../sims/lifted_lower98/checkpoint68.tar.xz) contains the independently implemented model triangle_vertical68.py and the literal seven-box certificate sector.json. Archive blob f36ee45ef567967a7acb1cdd1c706ee7ef780a04; source blob d74a9e5be014cdb6eb4ee1fe40c5b53efa0f669f; fixture blob abdf012865272a5f4da50384b4ca2d5e67a95fdf. It uses the same pinned graph pool as [Agent 89's source archive](../sims/lifted_lower98/vertical89-source.tar.xz), including rational unit-energy checks. In a working directory extract both archives (or copy the exact graph_pool.py), then run

    python triangle_vertical68.py --frontier /path/to/vertical-prefix-frontier.json.xz --verify sector.json

This replay requires only the Python standard library. The generator uses SciPy/NumPy to propose duals, never to assert feasibility or infeasibility. The LP uses the previous mixed-area, width, vertical slice/chord, product McCormick, and path constraints, with the new six-edge and sector cuts. Each integer weight vector yields the exact sum of row contributions and coordinatewise residual minima over the rational variable bounds.

For target T=73/200, the zero-based boxes 0,1,2,3,4,6,7 of the pinned 13-box frontier (blob 33fb5a3a2dfdeb138f8bbdaa9b5595effb039e4e) were excluded, with no subdivisions. Exact replay values (positive phase-infeasibility lower bounds):

| Box | Exact bound |
|---:|---:|
|0|10446489609179481482027/20301120000000000000000000|
|1|58035783536063028433/201600000000000000000000|
|2|6140198446786590209/100800000000000000000000|
|3|76394168122668979/224000000000000000000000|
|4|12111326844387561089/50400000000000000000000|
|6|820318612802496809/200000000000000000000|
|7|81072119995744943/40320000000000000000|

The six-edge-only experiment excluded boxes 6,7; the sector method additionally closed 0--4. At the first checkpoint boxes 5,8,9,10,11,12 still required work; see the full-root closure in section 5. These are exclusions of literal saved boxes, not verification of the full prefix, whose full certificate stream has not been committed. No global bound or original count is changed.

## 5. Robust convex anchor-polygon cuts and full-root closure

Let Q be a strictly convex counterclockwise polygon with vertices a_0,...,a_{m-1} contained in H, and let p_i be arbitrary points of H. The new global cut is

    sum_i ([a_i,p_i]+[p_i,a_{i+1}]) <= V(Q,H) <= area(H).

Indeed the summand equals half the outward support linear form on p_i in the direction perpendicular to the edge a_i a_{i+1}; replacing each p_i by a support maximizer yields exactly the mixed-area edge formula. No order restrictions on p_i are needed; repeated witnesses are permitted. For variable placements verify by rational corner extrema that for every oriented edge (a_i,a_{i+1}), every other anchor vertex has strictly positive signed triangle area with that edge. This implies that each edge is an exposed edge of the convex hull of the anchor vertices and hence Q is strictly convex, with the indicated cyclic orientation. The proof uses the same mixed-area monotonicity as the fixed-graph hull inequality of A89, but the variable anchor subpolygon need not come from any single graph. The strict test only permits a cut when certified throughout the box; zero determinants never result in an exclusion by this rule.

The source [anchor68.py](../sims/lifted_lower98/anchor68.py) proposes such polygons from the numerical hull, deletes uncertain anchors, and selects independent maximum lifted support witnesses. [vertical_tree68.py](../sims/lifted_lower98/vertical_tree68.py) generates and replays complete trees. The root proof at T=73/200 starts with the anchor P and both normalized unit-energy witnesses zigzag and positive tent, from the **entire** box domain. In a hypothetical cover K of area <=T, P can be fixed by a global area-preserving translation/shear/reflection. Its horizontal base of length 1 yields total ordinate span <=2T by the two triangles on that base at extreme ordinates. A tent placement contains a vertical segment of length 1/2, so the two triangles on that segment at extreme abscissae yield width <=4T. Accordingly every shift lies in [-D,D] and the spread of all shifts, including the anchor shift 0, is <=D, D=4T-1. Every endpoint ordinate lies in [-2T,2T], so both the center and slope are in [-2T,2T] (slope is the difference of the two endpoint ordinates, bounded by the total span). Horizontal reflection about x=1/2 fixes P and exchanges the two zigzag orientations. The negative tent is excluded without any parameter restriction by the exact 13/28 mixed-area bound of [A89 section 1](vertical-mixed-area-agent89.md). Specifically the three CCW edge excesses tested at (0,0),(1,0),(1/2,3/7) sum to 3/7 for every placement, so area>=1/4+3/14=13/28.

Every branch is either a closed midpoint bisection of a center or slope interval (both closed children, including the common boundary), or addition of a new unit-energy graph with *every* distinct permitted orientation. Continuous horizontal shifts are never partitioned. Tightening is not a branch: exact lower bounds on x and -x, valid in the current capped LP, imply new interval endpoints, rounded outward on a 1/100000 grid. The checker recomputes these duals before rebuilding the tightened model. Rows are regenerated from exact rational geometry and the cut indices; the dual evaluator verifies each positive integer multiplier, takes the exact box minimum of the residual affine expression, and accepts a phase leaf only with positive infeasibility lower bound. The depth-first stack must be exhausted. Degenerate placements, ties, equal split endpoints between siblings, and any uncertainty in cut orientation are covered; unproven cuts cannot be used. The base chord ratio, width, path and product rows are justified in A89 sections 1--3, and the six-edge/sector rows in sections 1--3 above. This proof does not need the midpoint fallback.

**Executed result:** the complete fresh-root tree at T=73/200 has 79 nodes, 40 phase-infeasibility leaves, 38 vertical bisections, one witness addition (graph orbit 33, both orientations), maximum depth 8, no pending nodes. There are 32 nodes with certified tightening. All 79 nodes, including every tightening, cut and leaf multiplier, passed standard-library exact replay:

    TREE PASS -1 79 40 min 46366735580994181/5600000000000000000000

This is a full vertical-only companion proof of C>=73/200, independent of A89's 758-node prefix and 13-box frontier, not a local bound and not a new improvement of the strongest already known 46/125. This is an author-level proof (independent of the earlier horizontal calculation, not yet independently reviewed by another agent). The original exact-C problem and stronger bounds remain open.

### Reproduce the full root

Extract the two pinned archives from section 4 into a fresh directory, copy anchor68.py and vertical_tree68.py there, and run (Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0):

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python -u vertical_tree68.py --target 73/200 --rounds 8 --out global365.jsonl
    python -u vertical_tree68.py --target 73/200 --out global365.jsonl --verify

The generated local stream had 486861 bytes, SHA256 30513552155fd6317e7bb57fc9de7e54df1d836339e4ed4c41e27ccdde37a292. Generation can vary with floating LP implementations, but replay, not agreement with this hash, is the mathematical test. The complete stream was replayed locally; its literal bytes are not in Git at this checkpoint due to connector transfer size. The manual [regeneration workflow](../../../.github/workflows/worm-vertical68.yml) runs the generator and exact verifier and retains the literal stream as an artifact. Its result must be checked, not assumed.

### Saved frontier comparison

The earlier seven-box literal replay is preserved. Further standard-library replay completed five of the six remaining saved regions: box 5 (1 node/1 leaf), 8 (11/6), 10 (19/10), 11 (99/50), and 12 (51/26). This gives twelve out of thirteen saved boxes; box 9 is still being refined as of the full-root checkpoint. This continuation is secondary, because the new root proof covers the entire domain without requiring the original prefix. A full-root run at target 369/1000 is in progress, not a new bound.
