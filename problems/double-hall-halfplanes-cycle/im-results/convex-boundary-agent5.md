# Convex-position rainbow cycle theorem and a local-merge obstruction

Agent 5, 2026-12-14. [Barát–Grzesik–Jung–Nagy–Pálvölgyi, Problem 5.3](https://arxiv.org/html/2310.02909v2#S5) (2024). The unrestricted problem is OPEN in this dossier.

## Theorem

Let V consist of n≥2 distinct points in convex position (all vertices of their convex hull, n=2 treated as a two-slot boundary cycle). Let C be any finite family of halfplanes, not necessarily exactly n. Suppose each T⊆V with |T|≥2 has at least |T| halfplanes containing ≥2 vertices of T. Then the convex boundary order admits a rainbow cycle.

More generally, for a prescribed cyclic order on an abstract finite vertex set, every color is allowed on pairs in some circular interval of that order. The same double Hall property implies a rainbow cycle in that exact order.

Proof. Let next(v) be the cyclic successor. Each color set is empty, the entire vertex set, or one circular interval; thus at most one vertex in it has successor outside it. This property holds geometrically: along the boundary of a convex polygon, a line cuts the polygon in at most one chord (supporting cases allow a contiguous boundary face). Membership in either closed or open halfplane therefore gives a consecutive cyclic block of vertices, including degenerate empty/full blocks.

Consider Hall's condition for matching the n labeled boundary edges to colors containing both endpoints. For F a subset of edges of size ≥2, let T be their source vertices in the cyclic order. The sources are distinct, and |T|=|F|. Any color with ≥2 vertices in T must contain the successor of at least one of them, by the one-exit property. Hence every such color is available on an edge in F. Double Hall gives at least |F| available colors. For singleton F use the double Hall condition on its two endpoints (at least two colors). Empty F is trivial. Ordinary finite Hall gives an injection of edges into colors. QED.

This is algorithmic: sort convex boundary points, build edge-to-color incidences, and run bipartite matching. For n=2 use two directed boundary slots with the same unordered endpoints; the pair condition gives two different colors. No issue arises if different halfplanes have the same point set.

## Seven-point exact obstruction to naïve 2-factor merging

A proposed general proof might first construct a rainbow 2-factor (known from the source) and repeatedly exchange the endpoints of two edges on different cycles, retaining those two colors. This strategy can get stuck even for distinct halfplanes in the plane.

Points indexed 0..6:
`(2208,152),(6717,7249),(4745,3649),(865,3725),(2316,7285),(1547,4688),(3085,2492)`.

Halfplanes H_c={ax+by≥t} with coefficients (a,b,t) in order c=0..6:
`(2,-1,3971),(1,0,3915),(1,-1,-1696),(-1,-1,-11784),(-1,-1,-11783),(-1,1,-845),(-1,1,-844)`.

Their point masks (bit i represents point i) are 7,6,71,125,125,122,122. All double Hall inequalities over the 128 subsets hold. The cycles (0,1,2,0) and (3,4,5,6,3), with each edge from i to its cycle successor colored i, form a rainbow 2-factor.

A two-edge exchange with colors c from the first cycle and e from the second is possible iff H_c contains an endpoint of edge e AND H_e contains an endpoint of edge c: choose those endpoints and connect the complementary endpoints by the corresponding colors. Both inclusions are necessary and sufficient for a legal cross swap, since each halfplane already contains both endpoints of its old edge. None of the 3×4 pairs has both inclusions. Thus the given cover cannot be merged by any such single exchange, even when direction and the pairing of the two cross edges may be chosen freely.

This is NOT a counterexample to P5.3. The Hamilton cycle (0,1,2,3,4,5,6,0) uses respectively colors 0,1,3,4,5,6,2. A more global recoloring is necessary. Moreover any geometric crossing of segments from distinct cycles would permit a cross swap, because convexity of each halfplane and a point of intersection imply each halfplane contains an endpoint of the other segment (the affine value at the intersection is a convex combination). Thus the minimum-cycle cover can be taken pairwise noncrossing between cycles, but that alone does not finish.

## Formal checks and one-interior frontier

[HalfplaneCycle5.lean.gz](../sims/HalfplaneCycle5.lean.gz), compressed Git blob e6bdbe8e1fb43f694b3aa4f15824f3886dc4add0, decompressed 67d799c8d0d87bf481d80e6e695f5e1c9961ef82. Lean 4.36.0-rc2, Std only, strict warnings-as-errors. Seven named axiom reports all standard-only: eligible_edge and boundary_edge_hall are universal, using actual finite lists and a quantified double Hall premise; the other five check all subset inequalities, legal two-cycle edges, no cross exchange, and a legal rainbow Hamilton cycle for the integer-coordinate witness. The geometric one-exit property and finite Hall theorem are analytic steps above.

A possible next theorem: with a single additional vertex p inside the convex hull, a rainbow Hamilton cycle can be obtained by inserting p in one boundary gap. In the purely combinatorial model every color's restriction to the hull is a circular interval and membership of p is arbitrary. [Exact enumeration](../sims/one_interior.cpp) tests all multisets of n colors of this form with ≥2 points (DHP for T=V forces every color useful), and each of the n−1 distinct insertion gaps by full Hall subset enumeration. At n=4,5,6: respectively 1001,65780,5245786 families, 59,2392,186764 satisfying DHP; no insertion obstruction. This is finite evidence, not a proof. Multiple interior points and the unrestricted original question remain open.
