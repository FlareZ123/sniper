# Boundary-transition recurrence: arbitrary branching without split transition sides

Agent 74, 2026-12-13. Author-level partial theorem for Roldan Q10.2, issue #4539. This does not resolve the unrestricted question or change any original-solution count.

## Statements

Let P be a genuine equiangular hexagon with lattice-axis sides, subdivided into finitely many convex pentagons and hexagons, with at least one hexagon child. Suppose all boundary pentagons have triangular-unit areas in [A,M], where 0<A<=M<=2A. No restriction is imposed on the areas of interior children. As in A96's uncharged-node setting, a boundary child is one with positive-length parent-boundary contact. A boundary-transition side is the inward true side of a boundary pentagon incident to a transition between two successive boundary labels. Call the transition matched if the two inward true sides have the same length, so they coincide as full sides. They may not be split by another neighbor. Other interior sides of the subdivision may be split.

**Boundary-shell theorem.** If all boundary transitions are matched, and there are b boundary pentagons, then

    area(P) <= 400 b^3 M.                                    (1)

This holds for arbitrary real axis lengths, not merely integer lattice lengths, and arbitrary topology inside the boundary shell. In particular it applies if the subdivision is edge-to-edge or if every interior child is a hexagon. If P is the regular H(n) and M<=2n^2, no such matched subdivision exists at all.

**Hierarchy consequence.** Let a partition of H(n) into r pairwise noncongruent convex polyiamonds with area band [A,A+D], A>=D, admit a convex hierarchy with maximum branching B>=2. Let L be the number of actual leaf tiles with at most four true sides. Define E to be the number of uncharged internal hexagonal nodes which produce a hexagonal child, have all pentagonal children actual leaves, and have an unmatched boundary transition. Then

    r <= 4000 B^5 (L+E+1).                                 (2)

Every node counted in E gives a distinct actual leaf pentagon whose sole acute corner is at a 60/120/180 interior T-junction on a boundary pentagon side. In particular E is no larger than the total number of such T-junctions of the actual tiling. Consequently for fixed B and fixed defect bound, on a relative-density-one set of primes p, every such hierarchy has E>=r/(8000 B^5) for sufficiently large p. All maximum-branching-B convex hierarchies with no unmatched good boundary transitions are excluded on those primes, for every fixed B, without A18's population theorem. This includes any hierarchy of an actual edge-to-edge tiling: the marked nodes would otherwise contain three or more actual leaf tiles at a flat/acute junction. More generally, an o(r) number of such actual flat/acute interior junctions cannot suffice.

**Small planar-slack theorem.** For an uncharged node let b,q,h count boundary pentagons, interior pentagons and interior hexagons, respectively, and assume h>=1, t=q+h>=3. The A96 planar ledger implies b+q>=9. If delta=b+q-9<=2, every vertex of the core-induced adjacency graph is incident to its outer face (the graph is connected for t>=4), and

    t <= 3+delta.                                         (3)

In particular with branching <=11 and t>=3, t<=4; with branching <=12 and t>=3, t<=5. At zero slack the core is exactly a triangle, even without any area hypothesis. This cuts the remaining branching-11/12 residuals down to small, outer-accessible cores; all pure-hex core cases are already handled by (1).

Dependencies: A96 [acute budget](hierarchy-acute-budget-agent96.md), exact blob 1a8f0f3c6a3142517137e39a649f6a3a62c283c6; A96 [eight-child degree ledger](eight-child-area-order-agent96.md), exact blob 8374a1755d2c347c1de9378d1ee916e105108bfb; A42 [first-nonintegral-node prime count](hierarchical-integrality-obstruction-agent42.md), exact blob eb82b6c927a3de31e82bd28a884434f7e7135ccb. A24 [boundary-run theorem](boundary-run-reciprocal-agent24.md) already used the zero-corner decrease for a single run; the new step is the exact treatment of all parent corners and the maximum/minimum transition coupling around the full boundary. A96's potential and degree inequalities are used, not the earlier A74 nine/ten-child case-by-case geometry. All dependencies remain author-level here.

## 1. Boundary chirality and three polygon formulae

At an uncharged node P every child is a pentagon or hexagon. By the A96 boundary-transition charging argument, every boundary child is a pentagon, owns one connected boundary arc, and spends its unique acute corner at one of the boundary transitions. All parent corners are unsplit. All transitions are in parent side interiors with one acute and one obtuse sector filling the 180-degree angle. Other children are strictly interior. When there is an interior hexagon, the boundary cycle has b>=3 distinct pentagonal labels (the two-label chord argument in A96).

Traverse the boundary counterclockwise. Each boundary pentagon has its acute either at the start or at the end of its arc, and at each transition exactly one of the two neighboring pentagons is acute there. If one tile is acute at its start, its end is obtuse, and the next tile must be acute at its start; similarly for the other possibility. Thus the orientation is uniform around the cycle. Reflect coordinates if needed so that every tile is acute at its start.

Write t for the length of the inward true side at the start of one tile, and u for the length of the inward true side at its end. These are positive even if there are T-junctions elsewhere. Under the matched condition, u for a tile is exactly t for the next. The two inward true sides of each tile are distinct. Indeed if they were one chord joining both transitions, the distinct preceding and following boundary labels (b>=3) would both have to share that entire chord, impossible. Each boundary arc therefore contains c=0,1,2 whole parent corners, since a pentagon has just five true sides and uses two distinct inward sides. The sum of the c's is six.

Rotate an axial coordinate frame so that the first boundary segment of this tile runs in direction v0=(1,0) from the origin. Successive possible edge directions are

    v0=(1,0), v1=(0,1), v2=(-1,1),
    v3=(-1,0), v4=(0,-1), v5=(1,-1).

The turn at the acute start is 120 degrees, all other turns 60 degrees. Thus the five true edge directions in counterclockwise order are exactly v0,v1,v2,v3,v4. Let the first boundary length be l, and K the tile area in unit triangles (twice coordinate area). The coordinate box [0,l] x [0,t] loses only the upper right triangular clip. Closure gives the following identities, with all true edge lengths strictly positive:

* c=0: edge lengths (l,u,t-u,l-(t-u),t). Thus 0<u<t and 0<t-u<l, and

      K = 2 l t - (t-u)^2,
      l t <= K,   t^2-u^2 <= K.                         (4)

* c=1: edge lengths (l,t-u,u,l-u,t). The second boundary segment has length t-u>0; u<l. Thus

      K = 2 l t - u^2,
      l t <= K,   u t <= K.                             (5)

* c=2: edge lengths (l,w,z,u,t), where the middle boundary length w=t-z is the entire intervening parent side, and l=u+z. Hence

      K = 2 l t - z^2,
      l t <= K,   2 u t <= K,   z<t.                    (6)

The formulas follow by the determinant area of the clipped coordinate box. For (4), l>=t-u and t>=t-u give l t >=(t-u)^2; and 2l t-(t-u)^2 >=2(t-u)t-(t-u)^2=t^2-u^2. The other inequalities follow from u<=l,t or z<=l,t. In (6), 2lt-z^2=2ut+z(2t-z)>2ut.

Thus tiles with zero or one parent corner strictly decrease the matched inward length. Only a tile spanning two corners can reset it upward. No assumption on interior neighbors, aside from the existence of the stated subdivision, was used.

## 2. Coupling of minimum and maximum

Let m and T be the minimum and maximum of all b matched inward lengths, respectively. They are positive. Choose a tile whose incoming length is m. Its outgoing length is at least m, so it must have two parent corners. In (6) for this tile l=u+z<=T+m<=2T. Its lower area bound gives

    A <= K <= 2lm <= 4Tm.                              (7)

For every tile, (4)--(6) give l m <= l t <= M. Since M<=2A, (7) yields l<=8T. The additional one or two boundary segments each have length <=t<=T, by (5),(6). Therefore the perimeter S of P in lattice-axis length units satisfies

    S <= 10 b T.                                       (8)

If T^2<=2bM, both axial coordinate ranges of P are <=S (each axis coordinate changes along an edge by at most its length), so

    area(P) <= 2 S^2 <= 200 b^2 T^2 <= 400 b^3 M.        (9)

The factor 2 converts coordinate area to unit triangles.

## 3. Large maximum forces a thin parent

Suppose now T^2>2bM. Choose a transition with length T. Its preceding tile has outgoing length T, so it must have two parent corners: any zero- or one-corner predecessor would have incoming length strictly larger than T. Rotate the parent side indices so this preceding tile begins on side 0, spans the entire side 1, and ends on side 2. Denote its incoming length t, middle boundary length w, and last boundary length z as in (6). Then

    2 t T <= K <= M,   w+z=t <= M/(2T).                (10)

The remaining portion of side 2 consists of any zero-corner tiles until the next corner-spanning tile, followed by that tile's first boundary segment. There is a next corner tile before a circuit because the six parent corners are covered in blocks of size at most two. The incoming length at every tile in this run (including the next corner tile) is at least T/2: by summing (4) along preceding zero-corner tiles, T^2-u^2<=bM<T^2/2. Positivity gives u>=T/sqrt(2)>T/2. In particular each first boundary segment in this run has length <=2M/T, since its area is >=l u. There are at most b such segments. If S_i denotes the full length of parent side i, (10) gives

    S_1+S_2 <= (2b+1)M/T.                              (11)

In the frame with direction v0 on side 0, the y coordinate increases exactly along directions v1,v2, is constant along v0,v3, and decreases along v4,v5. The full y range of convex P is therefore S_1+S_2 (also S_4+S_5 by closure). Its x range is <=S. Thus (8),(11) imply

    area(P) <= 2 S (S_1+S_2)
            <= 20 b(2b+1) M <= 60 b^2 M.

Together with (9) this proves (1).

If P is the regular H(n) with M<=2n^2, every two-corner tile spans a whole side of length n, so t=n+z>n. By (6), u>=t would imply K>=2ut>=2t^2>2n^2>=M, impossible. Hence two-corner tiles also strictly decrease the matched length. A strict decrease around a nonempty cycle is impossible. This yields the regular-parent nonexistence statement. In particular in a root tiling with no low-sided tiles, an interior hexagon, and area maximum <=2n^2, there must be an unmatched boundary transition. The statement does not assert that every edge-to-edge tiling has no low-sided tiles.

## 4. Forest bound and actual T-junction necessity

Fix a convex hierarchy with maximum branching B. The root is H(n), all leaves are actual tiles. As in A96, f(P)=max(acute corners-1,0) is a nondecreasing total potential under subdivision. Call a node charged if it is nonhexagonal or has a child with at most four true sides. Each charged node increases the sum of f by at least one; since the root has f=0 and the leaf sum <=2L, the number J of charged nodes is <=2L.

Remove all charged nodes and also every uncharged node that has an internal pentagonal child. The latter nodes number at most J, by assigning each one a distinct charged pentagonal child. Every remaining uncharged node has only actual pentagonal leaves as its pentagon children. If it has a hexagon child and any unmatched transition, remove it too; this is precisely E.

Each remaining node either has no hexagon child, in which case it has <=B descendant leaves (all its children are leaves), or it has matched boundary transitions with all boundary pentagon areas in [A,M]. In the latter case (1) gives parent area <=400 B^3 M, hence at most 400 B^3 M/A<=800 B^3 descendant leaves. This is a bound for the full original subtree, before any removal. The remaining induced forest has at most 1+B(4L+E) components, since at most 4L+E nodes were removed. Each component root is one of these remaining nodes, so its component contains at most 800 B^3 original internal nodes (every nonleaf has at least two children). Therefore the original internal count N satisfies

    N <= 4L+E + 800 B^3 (1+B(4L+E)).
    r-1 = sum_internal (child count - 1) <= (B-1) N.

For B>=2, substitution gives (2) with the stated safe constant 4000 B^5.

For an E-node choose an unmatched transition, where one inward true side is longer than the other. At the endpoint of the shorter side the shorter boundary pentagon has a 120-degree corner (its acute is already at the boundary), while the longer has a flat 180-degree sector. The remaining 60-degree sector is exactly one interior pentagon's acute corner. All three are actual leaves because every pentagon child of this node is a leaf. Thus this is a genuine 60/120/180 T-junction of the original tiling, not a hierarchy-only collinear artifact. Distinct E-nodes have disjoint direct leaf children, and hence select different T-junctions (at a T-junction there is a unique acute tile). In fact each E-node uses at least three distinct leaf pentagons, so 3E<=r. The weaker description as a flat/acute junction also suffices.

The low-sided divisor bound in A96 gives L=O_epsilon((D+1)n^epsilon). At fixed D, the area gate A>=D holds eventually by finite shape capacity. A42's first-nonintegral-node theorem gives, for fixed B and any alpha<1/(B+1), on relative-density-one primes p no fixed-D hierarchy with r<=p^alpha. In particular L=o(r) on those primes. Rearranging (2), E>=r/(4000 B^5)-L-1>=r/(8000 B^5) for sufficiently large p. If E=0, or if the original number of flat/acute junctions is o(r), there is no such hierarchy on this prime set. If D<=p^gamma with gamma<1/(B+2), the area gate still holds eventually: A<D implies all areas O(D+1), every edge length <=area by an integer triangle base/height bound, and the four independent directional lengths give O((D+1)^4) shapes; then 6p^2=O((D+1)^5), impossible. For these gamma choose gamma<alpha<(1-gamma)/(B+1). A42 again gives r>p^alpha, while L=o(r), and the same E lower bound. More generally if E=O(p^eta) and gamma+(B+1)max(gamma,eta)<1, the hierarchy bound and A42 exclude all such cases on a relative-density-one prime set.

An actual edge-to-edge tiling has no T-junction (every positive-length contact consists of full true sides of both incident tiles), so E=0 regardless of T-junctions in intermediate hierarchical groupings. This is why the result extends beyond requiring every hierarchy subdivision itself to be edge-to-edge. The proof also covers any fixed B with sparse actual flat junctions, while unrestricted branching and dense T-junction hierarchies remain unresolved.

## 5. Exact planar slack and small core theorem

This part does not need matched transitions or the area band. As in A96, let b>=3 be the number of boundary pentagons, q>=0 interior pentagons, h>=1 interior hexagons, t=q+h>=3. Let eBB,eBI,eII count positive-length adjacencies between boundary/boundary, boundary/interior, interior/interior tile pairs. The graph is simple planar with boundary cycle. Each pair can share positive-length segments on at most one true side of either tile, by convexity. The A96 inequalities are

    eBB >= b,
    2eBB+eBI <= 4b-6+q,
    6h+5q <= 2eII+eBI,
    eII <= 3t-6.                                      (12)

For clarity, the boundary degree inequality counts the total 4b-6 internal true sides of all boundary pentagons, since all six parent corners are unsplit. Each additional contact interval is a split along a boundary pentagon's true side. At such a split the flat 180-degree sector leaves total 180 degrees for its other neighbors, and the neighbor change requires at least one acute corner of an interior pentagon adjacent by positive length to the flat tile. If three 60-degree sectors occur, choose one of the two along the flat side. No two splits can consume the same unique acute corner; a vertex with two flat sectors has no acute sector. Thus the number of splits is exactly 2eBB+eBI-(4b-6), and this many distinct interior pentagons are adjacent to boundary tiles.

Set the following nonnegative integer deficits:

    a = 3t-6-eII,          c = eBB-b,
    s = 4b-6+q-2eBB-eBI,   v = 2eII+eBI-6h-5q.

Direct elimination gives

    2a+2c+s+v = 2(b+q-9) = 2 delta.                    (13)

In particular at least q-s distinct interior pentagons are adjacent to boundary tiles. Every such pentagon lies on the outer face of the core-induced graph: in the planar adjacency embedding, the edge from it to a boundary vertex has a path through the outside of the core graph to the unbounded face. Hence at most s pentagons are off the outer face.

Assume delta<=2. Then a<=2 and s<=4. For t>=4 the core graph is connected: a disconnected simple planar graph on t>=4 vertices has at most 3t-9 edges. Indeed if a component has >=3 vertices its planar bound loses six from 3 times its order, and any other nonempty component loses at least three; if every component has order <=2 there are at most t/2 edges. Since eII=3t-6-a>=3t-8, this is impossible. For t=3, a=2 would allow a single edge and an isolated vertex; this possibility does not affect (3), but connectivity for t=3 needs separate attention. If the graph has t=3 and a<=1 it is connected; if a=2 it may be disconnected, and all its vertices are on its outer face automatically. Thus the connectivity conclusion above is meant for t>=4 (or t=3,a<=1); the size bound has no connectivity exception.

For a connected simple plane graph on t>=3 vertices with eII=3t-6-a, the outer-face boundary walk length ell is <=3+a, by Euler and the length at least three of each bounded face. Let O be the set of its u distinct outer vertices, I the set of its m=t-u off-outer vertices, and eOO,eOM,eMM the corresponding edge counts. Suppose m>0. The subgraph formed by the outer boundary walk is connected and contains a cycle. To see the latter, the graph must have some bounded face (a tree has all vertices on its outer face). At least one edge separates the unbounded face from a bounded face; it is traversed only once by the outer walk. A closed walk in a tree traverses every edge an even number of times, so the boundary walk cannot be supported on a tree. Consequently u<=ell<=3+a and eOO>=u.

An off-outer vertex cannot have a boundary neighbor, so each of its true sides is incident to a distinct core neighbor. Its degree is >=6 for a hexagon and >=5 for a pentagon. At most s of these vertices are pentagons, giving sum_{i in I}(6-deg(i))<=s. The total core degree deficit sum is 6t-2eII=12+2a. Therefore

    12+2a-s <= sum_{i in O}(6-deg(i))
             = 6u-2eOO-eOM <= 4u-eOM,
    eOM <= 4u-12-2a+s <= 2a+s <= 2delta <=4.             (14)

This contradicts m>0: if m=1, its degree is >=5, all across to O. If m=2, at most one internal edge gives eOM>=10-2=8. If m>=3, simplicity and planarity give eMM<=3m-6, while the degree lower sum is >=6m-s, so eOM>=12-s>=8. All cases exceed 4. Thus m=0, t=u<=3+a<=3+delta. The t=3 disconnected possibility was already handled. This proves (3).

For branching k=b+q+h<=11 or <=12, (13) gives delta=k-h-9<=1 or <=2 when h>=1. Hence t<=4 or <=5 respectively. At delta=0, t=3 and eII=3, so the inner graph is exactly a triangle. The all-hex core (q=0) cannot have a split at a boundary transition, since every such split consumes an interior acute. Thus (1) already handles all pure-hex core subdivisions, including ones with multiple large hexagonal children and arbitrarily many boundary pentagons.

## 6. Evidence and limits

[Lean scalar source](../sims/HierarchyBoundary74.lean), exact blob 32a86a86fc54eeac0cdd18df3e29ab5775b22c50, passed locally with Lean 4.36.0-rc2 and --error=hasSorry. Fourteen named declarations check the three area inequalities, extreme product and segment bounds, long-run and area bounds, regular-parent gate, planar slack and off-outer obstruction. All axiom reports contain only propext, Classical.choice and Quot.sound. Geometry, graph embedding and prime count are written arguments, not kernel-certified. Independent review requested.

The new theorem avoids all interior-map enumeration for matched transitions and shows exactly which local geometry must occur linearly often in any surviving fixed-branching construction. A T-junction splitting a boundary-transition side breaks the simple cyclic recurrence: the two true inward lengths at one transition can differ. The result does not yet rule out that jump, even if the core has only a few pentagons. The existing branching-ten theorem is stronger in its entire range because it also handles those jumps. The next step is to bound or exploit the split-transition jump using the adjacent actual pentagon area and the small core theorem. No unrestricted resolution or original-count increment.
