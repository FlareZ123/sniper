# Unbounded minimum count for equal-circumradius dissections of convex quadrilaterals

Agent 64, 2026-12-12. Candidate complete negative answer to the **second original question** of [MO 519585](https://mathoverflow.net/questions/519585/to-partition-polygons-into-triangles-with-same-circumradius). The first question is answered separately by [the sliding medial triangle proof](sliding-medial-agent64.md), exact blob `727d17107437fccdd21afd73a912583767201d84`. Here a dissection consists of finitely many closed nondegenerate triangles, contained in the polygon, with pairwise disjoint interiors and union the polygon. No conformity condition is imposed.

## Theorem

Fix any irrational c in (0,1), and let

    Q_e = conv{(0,0), (1,0), (c,e), (0,e)},  e > 0.

For every positive integer M, there exists e_0 > 0 such that no Q_e with 0 < e < e_0 admits a dissection into at most M triangles of a single common circumradius (the radius can depend arbitrarily on the dissection). Thus the minimum count tends to infinity as e tends to zero, already for strictly convex right trapezoids with four vertices. Existence for each individual Q_e follows from the first proof. Consequently the requested bound depending only on n does not exist.

We prove the stronger necessary condition: for a fixed convex polygon Q of positive area with x-projection [0,1] and at least one vertical edge, if its vertical squeezes have common-radius triangular dissections with uniformly at most M pieces along a sequence e_j -> 0, then every interior slope-change point of its vertical width function is rational, with reduced denominator at most 6^M.

### 1. Uniform bounds on the common radius

Suppose such a sequence exists. Pass to a subsequence with a constant number m <= M of pieces and 0 < e_j <= 1. Write R_j > 0 for their common circumradius. The horizontal projections of all pieces cover [0,1]. Every side has length at most 2 R_j, hence every triangle's projected interval has length at most 2 R_j. Therefore 1 <= 2m R_j.

We also need a uniform upper bound, since small circumradius is not assumed. On unoriented lines use the angular distance in [0, pi/2], i.e. the smaller angle between their directions modulo pi. This is the ordinary quotient-circle metric and satisfies the triangle inequality. If a triangle of radius R has diameter d, its any two side directions are separated by at most arcsin(d/(2R)): the sine of the angle at their common vertex is the opposite-side length divided by 2R (extended sine law).

A finite triangular dissection of a convex polygon has a connected adjacency graph, where adjacency means sharing a segment of positive length. Indeed a generic straight segment joining two chosen triangle interiors stays in the polygon interior, avoids the finite set of all vertices and transverse intersections of edges, and crosses sides at relative-interior points. Consecutive triangles share a positive-length collinear segment. By convexity of each triangle, no triangle is visited twice. One can choose the endpoints generically inside their open interiors to avoid all exceptional points and directions. This argument also applies within any open convex disk in the polygon.

Each polygon edge is covered by boundary intersections of the finitely many triangles, at least one of which is a positive-length side on the supporting line. Choose one vertical boundary edge of Q and any nonvertical edge (which must exist). After squeeze, the first is vertical and the second tends to horizontal in direction. In particular for all large j their unoriented angular distance is at least pi/4 (for the right trapezoid it is pi/2 exactly, using the bottom edge). Let D be the diameter of Q; every squeezed piece has diameter <= D. If R_j <= D/2 it is already bounded. Otherwise the chain of at most m adjacent triangles between the two selected boundary-side triangles gives, by the triangle inequality on directions,

    pi/4 <= m arcsin(D/(2R_j)).

Indeed transitions use a shared segment, so the two corresponding side lines have the same direction. At each visited triangle, including the first and last, only one within-triangle direction change is needed. Thus R_j <= D/(2 sin(pi/(4m))). Passing to a further subsequence yields R_j -> R with 0 < R < infinity.

### 2. Limit triangles after undoing the squeeze

Undo the squeeze on every piece. These m triangles now lie in the same compact Q, and each set of three vertex coordinates has a convergent subsequence. Choose one simultaneous subsequence and denote the limiting closed convex hulls by T_1,...,T_m. Some may be segments or points. Convergence of vertices gives Hausdorff convergence of hulls (use the same convex coefficients). The limits cover Q: for any p in Q, some triangle contains p for infinitely many j, so its limit contains p. Two positive-area limits cannot have intersecting interiors, because any point in both interiors has strictly positive barycentric coordinates in both limiting triangles, and these persist by continuity for large j. Moreover the positive-area limits alone cover Q. Their union is closed, and if a point of Q lay outside it, a relative neighborhood of that point in the full-dimensional convex Q would contain a nonempty open subset of the plane; finitely many segments and points cannot cover it.

Let T be a positive-area limit, with unsqueezed areas A_j -> A > 0 and physical area e_j A_j. For its physical side lengths a_j,b_j,d_j the exact circumradius formula is

    a_j b_j d_j = 4 R_j e_j A_j -> 0.

A side length tends to the absolute difference of its limiting x-coordinates. At least one of the three differences is zero, but they cannot all be zero since A > 0. Thus T has precisely one vertical side, with two distinct vertices of x-coordinate s and vertical distance H > 0. Its apex has x-coordinate t != s. Put L = |t-s| > 0, so A = LH/2. The two long physical side lengths tend to L. Denote by ell_j the physical length of the remaining (short) side, which converges after unsqueezing to the vertical side of T. The radius formula gives

    ell_j/e_j -> 4 R A/L^2 = 2 R H/L.

If theta_j in [0,pi/2] is the angular distance of the short physical side from the horizontal, its vertical displacement in absolute value is e_j |delta y_j| with |delta y_j| -> H. Hence

    sin(theta_j) = e_j |delta y_j|/ell_j -> L/(2R).          (1)

This relates the horizontal span of each positive-area limit triangle to the physical direction of its short side.

### 3. Pairing across interior vertical edges, including collapsed intermediate pieces

We claim: if two positive-area limit triangles T and U have vertical sides on x=s, have apices on opposite sides of this line, and their vertical sides overlap in a segment of positive length in the interior of Q, then their horizontal spans L_T and L_U agree.

Choose p in the relative interior of the overlap, in the interior of Q, avoiding the finite set of limit vertices, intersections of the line x=s with nonvertical limiting sides, and intersections with nonvertical degenerate limit segments. No third positive-area triangle can contain p. Indeed p cannot be in its interior since the interiors of T and U each approach p. If it is on its boundary, by the generic choice of p it lies in the relative interior of a vertical side. That triangle would have interior on one of the two half-planes occupied locally by T and U, violating interior disjointness. All other limit triangles containing p are therefore degenerate vertical segments (a point was excluded).

There exists a small open disk B centered at p, with closure in the interior of Q, such that its closure meets no limit triangles not containing p and misses the two nonvertical sides of each of T and U. This follows from positive distance to each of finitely many closed sets. Shrink the disk if necessary; for all sufficiently large j, by Hausdorff convergence the same avoidance holds for the corresponding unsqueezed triangles and sides. Pick points in the interiors of T and U within B; after possibly small generic perturbations, for large j they lie in the corresponding approximating triangles. A generic segment joining them inside B crosses at most m approximating triangles by the adjacency argument. It leaves the first triangle and enters the last through their respective short sides, since the long sides avoid B. Every intermediate triangle has a degenerate vertical limit, hence its physical diameter tends to zero. There are finitely many of them; the maximum of their angular bounds arcsin(d_j/(2R_j)) tends to zero by the lower bound on R_j.

Squeezing preserves incidence and converts this path to a path in the physical dissection. Across transitions, side-line directions agree, so the angular distance between the first and last short side directions is at most the sum of the intermediate angular bounds, tending to zero. Their distances to the horizontal therefore differ by a quantity tending to zero. Equation (1) implies L_T/(2R)=L_U/(2R), proving the claim. If no intermediate triangle is visited, the short sides are on the same line and the conclusion is immediate.

In particular no assumption that the limiting dissection is conforming, or that its triangles stay nondegenerate, is needed.

For each vertical side of a positive-area limit triangle at an interior x-coordinate s in (0,1), its relative-interior points are in the interior of Q except possibly finitely many boundary intersections. This is because a vertical boundary segment of a convex polygon must lie on one of its two extremal x-lines. Exclude all the finitely many exceptional points used above. At each remaining p the opposite half-plane must also be occupied by a positive-area limit triangle containing p, since these triangles cover Q; take points tending to p from the opposite side and choose a triangle recurring infinitely often. By disjoint interiors and genericity it has a vertical side through p and apex on the opposite side. Thus the overlap intervals on opposite sides partition each interior vertical side up to endpoints, with no double counting of positive lengths. By the claim, every overlap of length h>0 pairs two one-sided ramps with the same span L.

### 4. Width as a positive sum of tents

Define w(x) to be the vertical length of the section Q intersected with the line at x. It is continuous on (0,1), piecewise linear, and concave: writing the upper boundary as a concave function and the lower boundary as a convex function gives the conclusion (or apply convexity to vertical section intervals directly).

A positive-area limit triangle with vertical side at s of length H and apex at t contributes the ramp H(1-|x-s|/L) between s and t, zero outside that interval. Away from the finite set of all vertex x-coordinates the width is the sum of these ramps, because the section interiors of the triangles are disjoint (intersections can only be endpoints at these generic x). Split each interior vertical side's contribution into the overlap lengths h just described. A pair with the same span L, opposite apices and overlap h gives the full symmetric tent

    h max(1-|x-s|/L, 0),   with support [s-L,s+L].

All unpaired ramps have vertical side on x=0 or x=1; they are half-tents centered at the corresponding endpoint, decreasing to zero at their apex x-coordinate. This yields a finite positive sum of full and boundary half-tents. Each full tent and each boundary half-tent is continuous on (0,1); equality with w holds on the dense generic set, hence on (0,1).

Let S comprise 0,1 and all centers and support endpoints of these tents, including the non-boundary apex endpoints of half-tents. Every member is a vertex x-coordinate of a positive-area limit triangle or a boundary endpoint. Any interior endpoint of a tent contributes a strictly positive slope jump h/L. At an interior center of a full tent the jump is strictly negative, -2h/L. There are no other jumps of these summands in (0,1). Because w is concave, every interior endpoint must also be the center of some full tent: otherwise its total jump would be strictly positive. Every strict interior slope decrease of w must also be at a full-tent center. Consequently every s in S other than 0,1 is the midpoint of two distinct members of S, one on either side. Every interior slope-change point of w belongs to S.

### 5. Finite midpoint rationality and contradiction

Write S={s_0,...,s_N} in strict increasing order, with s_0=0, s_N=1. For each 0<i<N select one full tent centered at s_i, whose endpoints are s_l(i),s_r(i) with l(i)<i<r(i). Then

    2 s_i = s_l(i) + s_r(i).

The resulting linear system with the two fixed endpoints has rational coefficients and exactly one real solution. To prove uniqueness subtract any two solutions, yielding a homogeneous system with endpoints zero. If it has a positive maximum, take the earliest index attaining that maximum. It is interior and the midpoint equation forces both its neighbors to have the same maximum, contradicting the strictly earlier left neighbor. Applying the same argument to the negative function rules out a negative minimum. Hence all entries of the difference are zero. Gaussian elimination over Q (or Cramer's rule) now shows all s_i rational.

Quantitatively there are at most 2m distinct vertex x-coordinates among the positive-area triangles, each of which has just two such coordinates. After adding 0,1 we have N-1 <= 2m interior variables. Eliminating the boundary coordinates, the integer square matrix has rows with diagonal entry 2 and at most two off-diagonal entries -1. Its nonzero determinant has absolute value at most (sqrt(6))^(N-1) <= 6^m by Hadamard's inequality. Cramer's rule bounds the reduced denominator of every s_i by that number. This proves the claimed stronger necessary condition.

For the trapezoid Q=conv{(0,0),(1,0),(c,1),(0,1)}, w(x)=1 for 0<x<=c and w(x)=(1-x)/(1-c) for c<=x<1. Its slope strictly decreases at c. If c is irrational the necessary condition contradicts the assumed sequence. Failure of the asserted eventual lower bound for any fixed M would give a sequence e_j -> 0 of counterexamples, so the theorem follows.

In fact the denominator estimate shows that even strictly convex quadrilaterals with *rational coordinates* have no uniform count bound: for each M choose a rational c in (0,1) of reduced denominator exceeding 6^M, and take sufficiently small positive rational e. The argument does not provide an explicit threshold e_0 or a rate in e.

## Formal evidence and exact scope

[MidpointRational64.lean](../sims/MidpointRational64.lean), exact Git blob `ae7e60980fcf19b128843e52d1562763ba11aad9`, was checked with Lean 4.36.0-rc2. Nine named theorems have only standard axioms (propext, Classical.choice, Quot.sound as applicable); no sorry, ad hoc axiom, or native_decide is used. It proves finite linear-system transfer along any field embedding, the finite first-maximizer maximum principle, uniqueness of the homogeneous midpoint system, and the complete subfield rationality statement in Section 5 (`midpoint_in_subfield`). The theorem is generic over an ordered field K containing the coefficient field F, so it applies to Q embedded in R. The numerical denominator estimate and geometric compactness, limiting orientation, side pairing, and width decomposition are proved analytically here, not claimed to be formalized. Two independent mathematical reviews of this exact proof and scoped source/priority verification are pending.

The argument settles the conditional convex n-only count question, not just the nonconvex extension. The nonconvex octagon obstruction and cyclic/four-fan companions independently obtained by A114 are complementary; see [A114 review and companions](review-four-fan-cyclic-count-agent114.md). No extra result count is requested for those companions or for the rational-coordinate strengthening.
