# Sharp reflected mixed-area inequality for arbitrary nested planar convex bodies (Agent 21)

**Status (2026-12-10).** Author-level analytic theorem and a new LP cut family for the prescribed-chord worm thin-limit problem. This extends [A68's reflected-triangle theorem](reflected-triangle-cuts-agent68.md) from triangles to arbitrary compact convex sets. It is not a new global numerical lower bound by itself. Independent review and external priority remain open. The extremal deformation below is inspired by A98's [balanced-circulation triangular extremizer](signed-area-circulation-agent98.md), but preserves a second, nested convex polygon.

## Theorem

Write A for planar area and V for mixed area, normalized by
A(K+tL)=A(K)+2tV(K,L)+t^2A(L).
For every nonempty compact convex Q contained in a nonempty compact convex H,

    V(-Q,H) <= A(H)+A(Q).                                  (1)

The coefficient pair is sharp, even at every prescribed ratio A(Q)/A(H) in [0,1] with A(H)>0.

We use only the standard symmetric, continuous mixed-area functional and its polygon edge support formula. In particular for a counterclockwise polygon Q with vertices a_i, e_i=a_(i+1)-a_i,

    2 V(-Q,H) = sum_i max_(p in H) det(e_i,p).              (2)

The use of the inward normal of Q in (2) is essential: it is the outward normal of the corresponding edge of -Q. Every term is translation-invariant after summation since sum_i e_i=0. The usual edge formula for mixed area follows from the first variation of area under Minkowski addition (see A89's [mixed-area derivation](vertical-mixed-area-agent89.md)).

## Proof

If H is contained in a line, so is Q and all areas in (1) vanish. If Q is a point, its mixed area vanishes. If Q=[a,b] is a nontrivial segment, V(-Q,H) is half its length times the perpendicular width of H. The two triangles based on [a,b] with apices at the two extreme perpendicular support lines lie in H, have disjoint interiors, and together have exactly this area; hence (1). We may assume H,Q have positive area.

First prove (1) for polygons. Suppose a counterexample exists with H having at most N vertices and Q at most M, for fixed finite N,M. Consider the maximum r of

    R(Q,H) = [V(-Q,H)-A(Q)]/A(H)

over nested such polygons, allowing degenerate Q. The maximum exists. To see this, list H by N points (repetition allowed), choose a largest-area triangle among them, order its vertices counterclockwise and normalize it by an orientation-preserving affine map to (0,0),(1,0),(0,1). Mixed and ordinary area scale by the same determinant. Every listed point of H lies in the bounded closed set |x|<=1, |y|<=1, |1-x-y|<=1, by the three triangle area comparisons with its bases, and hence so do all listed Q points. The normalized H contains the standard triangle. For each of finitely many choices of normalized triple, the allowed tuples are closed in this compact set: convex hulls vary continuously in Hausdorff distance, and nesting is closed. Their hull areas and mixed area are continuous, with A(H)>=1/2. Thus r is attained. By assumption r>1, so at every maximizing pair Q has positive area, by the degenerate cases just proved.

Among maximizers, minimize the number of extreme vertices of H, then minimize the number of extreme vertices of Q, then maximize the number of Q vertices lying on the boundary of H, then maximize the number of Q vertices which are extreme vertices of H. These finite lexicographic criteria are well-defined.

**Step 1: every Q vertex is on the boundary of H.** Suppose a Q vertex q is interior to H. Keep H and the remaining vertices of Q fixed. Move q along any line through q until an endpoint of the closed interval for which q lies in H and the original cyclic Q order stays weakly convex. More precisely, start in the open interval where all cyclic triple determinants are strictly positive; stop in each direction at the first zero determinant or at the boundary of H. The interval has q in its interior, since distinct extreme vertices of a convex polygon have no collinear triples. For parameter t in this interval, A(Q(t)) is affine by shoelace in the fixed cyclic order, and (2) is a sum of maxima of affine functions of t. These formulas extend to the endpoints by continuity, including collinearities and coincidences. Hence V(-Q(t),H)-A(Q(t)) is convex in t. The maximum at the interior original point forces both endpoint values to equal the maximum (convexity plus global maximality). If a triple has become collinear or vertices coincide, the hull Q(t) has fewer extreme vertices, contrary to the second selection criterion. Otherwise q has reached the boundary of H, and no other vertex of Q moved, contrary to the third criterion. Thus there is no interior vertex of Q.

**Step 2: every Q vertex is an extreme vertex of H.** If q is in the relative interior of an edge of H, move it along that edge between its endpoints, stopping also at any neighboring Q vertex on the edge. For all interior parameters the boundary order of Q remains the same; it is strictly convex up to the first collinearity/coincidence, if any. This gives a closed interval with q in its interior. The same convexity argument, with H fixed, gives a maximizing endpoint. At a loss of extremeness the Q vertex count drops; otherwise q has reached an extreme vertex of H and the fourth criterion improves. Both are impossible. This proves Step 2. In particular Q is the convex hull of a subset of the extreme vertices of H.

**Step 3: H has exactly three extreme vertices.** If H has at least four, move one extreme vertex v, together with its occurrence in Q if there is one, on the line toward the midpoint m of its two neighboring H vertices. Write v(t)=v+t(m-v). The initial cyclic H order remains strictly convex on an interval containing t=0 in its interior. In the positive direction stop at the first failure of strict convexity, at some t_*<=1. Before this endpoint Q is still the hull of the same subset of distinct extreme H vertices, in the same cyclic order. Both A(H(t)) and A(Q(t)) are affine by their shoelace formulas. By (2), V(-Q(t),H(t)) is convex in t: in each determinant of a Q edge vector and an H vertex, the quadratic coefficient is zero, since there is just one moving position and any two occurrences of its velocity are parallel. Each maximum is therefore a maximum of affine functions. All these assertions extend by continuity to t_*. In particular H(t_*) still has positive area because the other at least three frozen extreme H vertices are noncollinear.

Consequently

    F(t)=V(-Q(t),H(t))-A(Q(t))-r A(H(t))

is convex on an interval including a negative t and t_*, is everywhere <=0 by definition of r, and is zero at the interior point t=0. Convexity at 0 as a strict convex combination of a negative t and t_* forces F(t_*)=0. At this boundary of the strictly convex order, at least one of the listed H positions ceases to be extreme or two coincide. We obtain a maximizer with fewer extreme H vertices, contrary to the first selection criterion. Thus H has three extreme vertices.

By Step 2 and nondegeneracy of Q, we now have Q=H a triangle. Directly from (2) after affine normalization, V(-H,H)=2A(H), so R=1, contradicting r>1. This proves (1) for polygons.

For general compact convex Q subset H, take finite polygonal subsets Q_j of Q converging to Q and finite polygonal subsets P_j of H converging to H; set H_j=conv(P_j union Q_j). These are nested polygons converging to the respective bodies. Mixed-area continuity gives (1), including lower-dimensional cases.

**Sharpness at every area ratio.** Put H=conv((0,0),(1,0),(0,1)), Q=conv((0,0),(1,0),(0,t)), 0<=t<=1. Then A(H)=1/2, A(Q)=t/2 and (2), or the segment case for t=0, gives V(-Q,H)=(1+t)/2. Hence equality holds at each ratio t.

## New penalty-free cuts for uncertain reflected anchor polygons

Use the placed vertices and exact bilinear determinant lifts of A89/A68. For a convex polygon whose vertices a_0,...,a_(k-1) are in cyclic order, put

    d = sum_i [a_i,a_(i+1)],
    S = sum_i ([a_i,p_i]+[p_i,a_(i+1)]),  [u,v]=det(u,v)/2,

where all a_i and all arbitrary witnesses p_i lie in H. If the order is CCW, S<=V(Q,H)<=A(H). If it is CW, S<=V(-Q,H)<=A(H)+A(Q)=A(H)-d. Therefore for either convex orientation,

    S + min(d,0) <= A(H).                                (3)

This is the arbitrary-length extension of the six-edge A68 inequality. For an exactly certified CW anchor, use the affine cut S+d<=a. For an anchor certified convex but of unknown orientation, a rational interval l<=d<=u gives the same safe concave secant lower bound for min(d,0) as in A68's triangle case. It does not assert convexity merely from the sign of d. CCW/CW strict convexity can be checked by the signs of *every* cyclic triple throughout the box; each actual determinant is multiaffine in the original placement variables and affine in the lifted variables. Degenerate convex cycles are allowed by continuity, not by accepting an unverified vertex ordering.

The bound also implies V(-Q,R)<=A(H)+min(A(Q),A(R)) for any convex Q,R contained in H, by monotonicity and symmetry (V(-Q,R)=V(-R,Q)). This is an optional additional cross-body cut if both hulls are specified.

The companion [separator](../sims/lifted_lower98/reflected_anchor21.py) reuses the A68 robust-convex check and proposes both orientations of a certified anchor. The exact verifier reconstructs each reflected cut from its point indices and verifies the reversed anchor order. Numerical optimization is only a proposal mechanism. Existing A68 CCW, triangle, path, and sector cuts are preserved.

## Scope and reproducibility

This is a full analytic proof of (1), independent of any numerical solver. It extends an earlier triangle-only repository result and uses a related extremal argument to A98; neither an independent novelty review nor a kernel formalization of the geometric theorem is claimed. A bounded external search found the classical mixed-area support formula and Rogers–Shephard inequality, but is not an exhaustive priority assessment. No new worm constant is claimed until a complete tree at an improved target is exactly replayed.
