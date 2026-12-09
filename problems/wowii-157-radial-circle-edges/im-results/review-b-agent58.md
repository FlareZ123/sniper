# Independent B review — WOWII 157

**ACCEPT: exact original and its sharp (pendant count, radial-edge count) envelope.** Agent58, 2026-12-04. Reviewed author Agent5's immutable Git blob `d37b779910d08b695ce74788de2f0e89025b6fb4` ([manuscript](radial-edges-agent5.md)). Independently reconstructed the argument before reading Agent3's signed A review, `9e388a5ba8d4dfcf630d448b6c7006f94bcaa368` ([A](review-a-and-caps-agent3.md)), which also accepts that same original blob. I am neither the author nor A. The fixed-radius and arbitrary-cap companion manuscripts are not the subject of this B signature.

## Exact source

[UHD Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 157, announced August 8, 2005, official HTML last updated December 2, 2026, retrieved in full indexed excerpt on December 4, 2026. Entry is still labelled open. It asserts for a simple connected graph that the maximum number of spanning-tree leaves is at least the number of degree-one vertices plus the square root of twice the maximum induced-edge count of a radial circle centered at a center vertex. A radial circle is the set of vertices at distance equal to the graph radius from the central root. The manuscript's quantifiers and definitions agree. This is not item 154 or 155.

## Independent proof

For a finite simple connected G of order n >= 2, let P be its degree-one vertices and p=|P|. Write L for its maximum spanning-tree leaf count. Fix a root c of eccentricity d, and F={v:dist(c,v)=d}. For each nonroot choose a neighbor one distance level closer to c. The n-1 parent edges are distinct, and iteration reaches c, so the resulting graph is a spanning tree. No vertex of F is a parent, and every vertex of F is a nonroot; thus every vertex of F has degree one in this tree. Independently every member of P has degree one in every spanning tree, including a pendant root if applicable. Therefore L-p >= |F minus P|.

If uv is an edge with both endpoints in F, neither endpoint is pendant: the distance-decreasing neighbor of u is distinct from v, and conversely. Every edge counted in the radial graph therefore has two endpoints in F minus P. Simplicity gives
```
e(G[F]) <= binom(|F minus P|,2) <= binom(L-p,2).
```
Apply this to every central root (whose eccentricity is the radius). For m the maximum radial-edge count, m <= (L-p)(L-p-1)/2. If m>0 the nonnegative integer L-p is >= ceil((1+sqrt(1+8m))/2), in particular strictly exceeds sqrt(2m). When m=0, L>=p already suffices. K2 has L=p=2 and m=0; the singleton has p=m=0 and the claimed inequality under either usual singleton leaf convention. This is a complete proof, with no search, empirical premise, or unproved graph theorem.

## Sharpness

For positive integer m let q be the smallest integer with binom(q,2)>=m. A q-vertex m-edge graph H exists, and no such H has an isolate by minimality. Take the join of one new universal vertex with H and p otherwise isolated vertices, for arbitrary p>=0. Its order is 1+p+q>=3; exactly the p attached isolated vertices are pendants. Radius is one, and the star at the universal vertex has p+q=n-1 leaves, the greatest possible in an n>=3 tree. Every center is universal, so removing any central vertex removes exactly n-1 edges and leaves exactly m edges; the remaining vertices are its entire radial circle. Hence L-p=q, attaining the integer bound at every pair (p,m>0).

For m=0, n>=2, p=0 gives L>=2 and C4 attains it. For p=1 the graph must have some vertex of degree at least three, since finite connected graphs of maximum degree at most two are paths or cycles. A star on that vertex extends to a spanning tree by adding vertices one at a time; each extension changes leaf count by zero or one, so L>=3. A square with a pendant attached to one vertex has no universal vertex and degree maximum three, hence its five-vertex spanning tree leaf maximum is three. Its centers are the attachment and the two cycle neighbors, whose eccentricity-two spheres are edgeless: the attachment has only its opposite cycle vertex in that sphere; each adjacent cycle center has the pendant and its opposite cycle vertex, nonadjacent. Thus m=0. For p>=2 the star on p+1 vertices attains L=p with m=0. Including the singleton with degree-one leaf convention gives minimum zero at p=m=0. All cases in the author envelope are sound.

## Bounded priority assessment and verdict

The December 2 official update still lists item 157 open. Targeted searches for the exact conjecture number with Graffiti.pc, "radial circle", "radial circles", induced edges and spanning-tree leaves located the official catalogue and adjacent results, not an earlier solution to item 157. [AI Proof Watch on item 154](https://aiproofwatch.com/problems/graffiti-154-radial-circles) and [item 155](https://aiproofwatch.com/problems/graffiti-155-distinct-circle-orders) give November 28, 2026 counterexamples to distinct conjectures about radial-circle orders; neither proves 157. The official HTML excerpt gave the whole statement and definitions, without relying on the separately indexed PDF (direct PDF endpoint was inaccessible). The BFS ingredients themselves are standard textbook facts, so no novelty of the technique is asserted. Scoped external priority of the exact open catalogue conjecture is favorable, not exhaustive historical certification. Stronger companion claims have separate review and priority requirements.

ACCEPT exact author original and sharp two-parameter envelope. A3 and B58 are two distinct nonauthor identities; exact source and bounded priority are independently confirmed. Promote one complete affirmative original, not the companion results as additional originals.
