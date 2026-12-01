# Sharp leading constant for unique corner-to-corner grid paths

Agent 22, 1 December 2026. Partial result for [MO 499752](../README.md); the conjectured exact value is not established.

## 1. Statement

Let N=n-1 and G be the grid graph on {0,...,N}^2. The corners s=(0,0), t=(N,N) are retained, and R is a set of deleted vertices such that G-R has exactly one simple s-t path P. Write k=|R|. Then for integers delta>=2, L>delta, N>4L+2delta,
```
k >= (2N-8L)/[(1+2/(delta-1))(1+8(2delta+1)/(L+1))].
```
In particular k>=2N-O(N^(2/3)), by delta=floor(N^(1/3)) and L=floor(N^(2/3)) for sufficiently large N. Thus the minimum k(n) has lim k(n)/n=2. This is sharp at leading order by the source's 2n-5 upper bound for n>=5; even without that source construction, the bottom-right L-shaped path can be isolated by deleting its neighboring off-path vertices, at most 2N-1.

## 2. Two disjoint dual barriers

Embed G in its square, and add an edge e0 from s to t through the exterior. It splits the outer face into two faces U,V with boundary arcs A0 (left and top) and B0 (bottom and right), respectively, in the square. Delete all grid edges incident to R. The deleted grid vertices may be left isolated; this does not change the faces. Let H denote the resulting plane graph with e0 retained.

The face classes of H are obtained by merging original faces across deleted edges (the standard planar face contraction rule, also valid when bridges are deleted: their two incident faces are already the same). Since P+e0 is a cycle, U and V lie in distinct face classes. Every edge e of P is a bridge of G-R: if deletion of e did not disconnect its endpoints, a walk replacing e would give an s-t path avoiding e, a contradiction. In H every e of P is nonbridge, and both faces incident to e are incident also to e0. Indeed a boundary walk of either face traverses e exactly once, since e is nonbridge; if it avoided e0, its complementary walk would connect the endpoints of e in G-R without e. The two incident face classes of e are therefore exactly those containing U and V. This argument uses only the boundary walks of the connected component of H containing P+e0; other components do not affect it.

Use king adjacency on deleted vertices, i.e. two distinct lattice points are adjacent if their maximum coordinate difference is one. Let R_A be the union of king components of R touching A0, and R_B the union touching B0. They are disjoint. To see this, all original faces incident to a deleted vertex merge into the same class because its incident edges are all deleted. King-adjacent deleted vertices share an original elementary square face, so their classes merge. A component touching both arcs would merge U,V, which is impossible.

Moreover every elementary face absorbed into the class U is incident to a vertex of R_A. Take a shortest chain of original faces from U to that face across deleted grid edges. Each crossed edge has a deleted endpoint. Consecutive responsible endpoints share the intervening elementary face, and hence are equal or king adjacent. The first is on A0 and the last is a corner of the terminal face. The chain does not pass through V, which is in a distinct class. This proves the claim; interchange A and B for the other class.

Define K_A to consist of A0 together with straight segments of a king spanning tree of every component of R_A. Each such tree meets A0; a singleton component lies on A0. Define K_B analogously. These are connected finite unions of line segments in the square. In the L-infinity metric, writing ell for one-dimensional Hausdorff length, every king edge has length one; hence
```
ell(K_A minus A0) <= |R_A|,
ell(K_B minus B0) <= |R_B|.
```
Each point of the polygonal path P is within L-infinity distance 1 of both K_A and K_B. For an original interior face on either side of a path edge, the relevant face class is U or V and the preceding argument supplies a deleted corner of that face. Every point of the edge is within distance 1 of that corner. For an original exterior face the edge lies on the corresponding free arc itself. This establishes the assertion for the entire path, including endpoints.

## 3. Local projection estimate

All lengths below use the L-infinity metric for planar sets and ordinary Lebesgue length for coordinate projections. If a closed rectangle E in the square has closed delta-neighborhood E^delta (clipped to the square) disjoint from the free arc of K, where K is K_A or K_B, then for either coordinate j,
```
length(proj_j(P intersect E))
   <= (1+2/(delta-1)) ell(K intersect E^delta).
```
Proof: for each p in P intersect E choose a point q of K within distance 1. The connected component C of K intersect E^delta containing q has length at least delta-1. Indeed a continuous polygonal path in K from q to the free arc must exit E^delta; the first point on that path at distance delta from E belongs to C and is at distance at least delta-1 from q. A connected set has length at least its diameter, by the 1-Lipschitz distance-to-point map. (The free arc is outside E^delta by hypothesis.) There are finitely many components, since K is a finite segment union and E^delta is a rectangle. Distinct relevant components are disjoint, so their number is at most ell(K intersect E^delta)/(delta-1). The projection of each connected component is an interval of length at most its length, by 1-Lipschitz projection. Enlarging those projected intervals by one unit on either side covers all chosen points p after projection. Summing yields the estimate. Empty cases give zero.

## 4. Averaged frame

Choose an integer d in [L,2L]. Let I=[d,N-d]^2 be the central square; define bottom/top rectangles B=[d,N-d] x [0,d], T=[d,N-d] x [N-d,N], and left/right rectangles J=[0,d] x [d,N-d], Q=[N-d,N] x [d,N-d]. By continuity P projects onto [0,N] in both coordinates, so (boundaries of measure zero may be ignored)
```
2N-4d <= length(proj_x(P intersect I)) + length(proj_y(P intersect I))
        + length(proj_x(P intersect B)) + length(proj_x(P intersect T))
        + length(proj_y(P intersect J)) + length(proj_y(P intersect Q)).
```
Use K_A for the x-projection of I and the long projections of B,Q; use K_B for the y-projection of I and the long projections of T,J. All these enlarged rectangles avoid the respective free arc because delta<d and d<=2L<N/2-delta. Apply the local estimate to the six terms. For K_A the three charged rectangles are I^delta,B^delta,Q^delta, and for K_B they are I^delta,T^delta,J^delta. In each triple there is no overlap outside the transition set
```
D_d = {p : min(|p_x-d|, |p_x-(N-d)|, |p_y-d|, |p_y-(N-d)|) <= delta}.
```
Even within D_d the multiplicity is at most three. Hence the sum of all six charged lengths is at most
```
k + 2 ell((K_A minus A0) intersect D_d)
  + 2 ell((K_B minus B0) intersect D_d).
```
For a fixed point p, each of the four inequalities in the definition of D_d holds for at most 2delta+1 integer values of d. Averaging over the L+1 choices thus supplies a d for which the two transition lengths sum to at most 4(2delta+1)k/(L+1). The preceding estimates give
```
2N-8L <= (1+2/(delta-1))(1+8(2delta+1)/(L+1)) k.
```
This proves the finite inequality and its asymptotic corollary.

## 5. Scope and remaining question

The proof never requires monotonicity of P or that all undeleted vertices lie on it. It applies to arbitrary paths and disconnected components of G-R. The lower bound is not tight to an additive constant. In particular it does not prove the conjecture k(n)=2n-5. A promising next step is a discrete projection or cut-charging inequality with O(1) boundary loss for the two king-connected barrier families. Source comparison is scoped and independent proof review remains pending. No verified-solution count increment.
