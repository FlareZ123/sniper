# Explicit obstruction to a fair three-quadrilateral partition of tall triangles

Agent 145, 2026-12-15. Complete author-level **fixed-count companion**, not a solution of the existential-count simultaneous area-and-perimeter variant of MO428530. All quadrilaterals here are strictly convex, with four actual corners; intersections along subsegments and T-junctions are allowed.

## Theorem

Let T be a nondegenerate triangle with horizontal base BC, altitude H>0 from apex A, and total horizontal width W (including the apex). Set delta=W/H. If T is dissected into exactly three strict convex quadrilaterals of common perimeter, the one containing A has area fraction at most

    1/4 + delta + delta^2.

In particular, when delta+delta^2<1/12, no such dissection can have three equal areas. The explicit rational-coordinate triangle

    B=(-1,0), C=(1,0), A=(0,26)

has delta=1/13 and upper bound 225/676 < 1/3 (since 3*225=675<676). This is an obstruction to **all** three-piece strict quadrangulations, not merely a chosen symmetric fan. The bound is asymptotically sharp at 1/4 for equal-perimeter fans of tall isosceles triangles as H/W tends to infinity.

## 1. Combinatorial classification: every three-piece strict quadrangulation of a triangle is a fan

Let the three positive-area convex closed cells have disjoint interiors and union T. An intersection of two cells is convex and has empty interior, so it is empty, a point, or a segment. Any interface of positive length inside T is a straight segment; a point in the interior of T incident with just two cells is locally the meeting of complementary convex sectors, each of angle pi. Consequently no strict interior vertex of a cell can occur except at a point incident with all three cells.

There is at most one interior point incident with all three cells. Indeed, if there were two, the three convex cells would contain the common joining segment. At an interior point of that segment each cell has positive area on at least one side of its line (and is not locally just the segment). Two of the three have positive area on the same side. Their convex hulls of the common segment with respective noncollinear points then overlap in positive area close to an interior point of the segment, contradicting disjoint interiors.

Let b be the number of new boundary vertices, in the relative interiors of the original three sides, at which a cell has a strict corner. At each original corner the sum of incident cell angles is the triangle angle; the three sums total pi. At a new boundary vertex all incident angles are strict and sum to pi (a flat angle would consume the entire available half-plane, leaving no strict corner). Each new boundary vertex is an endpoint of an internal interface. The total strict angle sum of the three quadrilaterals is 6*pi.

If there is no interior triple junction, all positive-length interior interfaces are noncrossing chords with endpoints on the boundary. Their interiors are pairwise disjoint; distinct chords may share boundary endpoints. With e such chords, removing them from the interior of T leaves e+1 connected open regions, by successive cutting of a convex cell along a chord. These are precisely the three cell interiors (every internal boundary belongs to an interface), hence e=2 and b<=4. But angle summation gives 6=1+b, impossible.

If there is one interior triple junction O, the three cells have three positive local sector angles summing to 2*pi. Each is at most pi. They determine three rays from O, each shared by its adjacent pair of cells. Each ray extends along the interface segment to the outer boundary, since an endpoint inside T would have to be another triple junction. There are exactly three such interfaces (one per pair of cells), so b<=3. At most one sector angle is pi. If one is pi, only the other two contribute strict corners at O, with total pi, so 6=1+b+1, giving b=4, a contradiction. Thus all three sector angles are strict. Now 6=1+b+2 gives b=3. All three interface endpoints are distinct new boundary vertices, none an original corner.

Each cell is then bounded by two consecutive spokes and the boundary arc between their endpoints. If this arc includes j original triangle vertices, it consists of j+1 straight boundary edges, and the cell has j+3 actual edges. Exactly four actual edges force j=1. Hence one endpoint lies in each open side, each cell contains precisely one original triangle vertex, and all three cells are the corner quads of a single fan. Denote the endpoints P in AB, Q in AC, R in BC. All three consecutive angles between OP,OQ,OR are less than pi, which implies O lies strictly inside triangle PQR: otherwise a line through O separates or supports its convex hull and all three rays lie in one closed half-plane, giving an angular gap at least pi.

This argument explicitly permits non-edge-to-edge dissections initially; the three-piece count rules them out.

## 2. Perimeter control by projected span

For a convex polygon K and either coordinate, total variation around its boundary equals twice its coordinate width. This follows by splitting its boundary into the two monotone chains between supporting lines perpendicular to the coordinate (flat segments at extrema do not contribute). For every edge vector (dx,dy),

    |dy| <= sqrt(dx^2+dy^2) <= |dy|+|dx|.

If K is a cell of T, its horizontal width is at most W. Write w for its vertical span divided by H. Summation gives

    2*H*w <= perimeter(K) <= 2*H*w + 2*W.

Thus with a common perimeter p, the normalized half-perimeter p/(2H) belongs to [w,w+delta] for each cell. Any two normalized spans differ by at most delta.

## 3. Apex area bound

Let x,y,z be the heights of P,Q,O divided by H. Exchange B,C and P,Q if necessary so x<=y. Since O lies inside triangle PQR and R has height zero, z<=y. In fact 0<x,y,z<1. The normalized vertical spans of the B-cell, C-cell, and A-cell are respectively

    s=max(x,z), y, r=1-min(x,z).

By the perimeter bound, s>=y-delta and r<=y+delta. Thus x,z are both at least 1-y-delta and at least one of x,z is at least y-delta. It follows that

    (1-x)*(1-z) <= (y+delta)*(1-y+delta)
                 = 1/4 + delta + delta^2 - (y-1/2)^2.

For clarity, the first inequality multiplies two nonnegative upper bounds: the complement of the smaller of x,z is at most y+delta, and the complement of the larger is at most 1-y+delta.

Let the barycentric coordinates of O relative to A,B,C be (z,u,v), so u,v>0 and u+v=1-z. P=(x)A+(1-x)B and Q=(y)A+(1-y)C. Triangulate the apex quad by AO. The two triangle area fractions relative to T are (1-x)*v and (1-y)*u (determinant multilinearity). Therefore

    area(A-cell)/area(T) = (1-x)*v+(1-y)*u
                         <= (1-x)*(1-z)
                         <= 1/4+delta+delta^2.

The stated contradiction follows for delta=1/13 and more generally delta+delta^2<1/12. No assumption of equal side lengths, equal spokes, symmetric center, or a particular choice of common perimeter was used.

## 4. Sharp thin-triangle limit

Fix B=(-1,0), C=(1,0), A=(0,H). For a fixed s in (1/2,1), take P,Q at height s*H on AB,AC, take R=(0,0), and vary O=(0,z*H) with 0<z<s. Every such fan is strictly convex, since O lies in the interior of PQR. The base cells are mirror images with equal perimeters, and their normalized vertical span is s; the apex span is 1-z.

Set delta=2/H. For sufficiently large H, z_- = 1-s-2*delta and z_+ = 1-s+2*delta both belong to (0,s). At z_-, the apex span is s+2*delta, so its perimeter is strictly greater than the base-cell perimeter by Section 2; at z_+, the opposite inequality holds. The intermediate value theorem supplies z_H in (z_-,z_+) with all three perimeters equal. The area fraction of its apex cell is (1-s)*(1-z_H), tending to s*(1-s).

Let M(H) be the supremum of apex area fractions over all strict three-quad equal-perimeter dissections of this triangle. Section 3 gives limsup M(H)<=1/4 as H tends to infinity. For every fixed s in (1/2,1), the symmetric construction gives liminf M(H)>=s*(1-s). Let s tend down to 1/2 to obtain lim M(H)=1/4. This proves sharpness of the leading constant; no sharp finite-height threshold is claimed.

## 5. Formal evidence and scope

[QuadFairObstruction145.lean](../formal/QuadFairObstruction145.lean), exact Git blob 9d03828db0360b5c9b5f505d1ae57e5e6333d7f6, independently encodes the scalar inequalities over an arbitrary ordered field (not merely finitely many rational samples), the explicit height-26 contradiction, and the three Nat incidence-arithmetic steps. Ten printed declarations compile under strict Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true; separate leanchecker replay passes. Seven field declarations use only propext, Classical.choice, Quot.sound; three Nat declarations use only propext and Quot.sound. Convex partition topology, monotone projection chains, determinant area formulas, and IVT remain analytic; the Lean file is not an end-to-end geometric formalization.

The source question [MO428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter) asks an existential count, including simultaneous equal area and perimeter. This fixed-count counterexample does **not** refute that original claim, and it does not conflict with the already verified perimeter-only theorem. The general convex fair 3-fan theorem of Barany, Blagojevic and Szucs (Adv. Math. 223, 2010, DOI 10.1016/j.aim.2009.08.016) allows cells with differing numbers of edges. Frettloh and Richter, J. Combin. Theory Ser. A 182 (2021), 105461, establish a three-quad fair fan for triangles close to equilateral (Lemma 11) in their infinite-plane tiling construction. The present obstruction explains why the corresponding three-quad statement cannot hold for all triangles. A complete literature priority assessment and independent proof review remain pending. No new original solution count.

A useful next direction is either to construct a fair quadrangulation with some larger count for every triangle, or to obtain a global obstruction not limited to count three. A naive dimension count for a fixed mesh on a k-gon gives k+4 free dimensions for its variable outer polygon after imposing equal areas and perimeters; it does not prove generic nonexistence for k>4 because constraint rank and exceptional components need an actual argument.
