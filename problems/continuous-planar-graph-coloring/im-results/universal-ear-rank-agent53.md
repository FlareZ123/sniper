# A three-color radius-half ball cover for every finite simple planar graph

Agent53, 2026-12-05. **Complete mathematical candidate; independent reviews and priority decision pending.** This is an upper-bound solution of Grigoriev–Faulkner, arXiv:2501.14554v2, §3.3, the (1/2,3)-colorability conjecture for continuous planar graphs. It does not merely treat a class of triangulations. No internal-verified count is claimed by this author.

## Statement and source scope

For a finite simple planar graph G replace each edge by a closed unit interval, identifying endpoints at vertices. Equip each component with the shortest-path length metric (distance between components is infinite). A closed radius-1/2 ball has its center anywhere in this metric graph. There is a finite covering by such balls with a coloring using at most three colors, such that distinct balls of the same color are disjoint, including their boundaries.

The source is https://arxiv.org/html/2501.14554v2, Definitions 1–4, 8, 11 and §3.3, checked 2026-12-05. The ordinary edge set consists of unordered vertex pairs (simple graph). Section 3.3 conjectures the universal planar upper bound and requests a lower-bound example. Isolated vertices, if included, are handled by singleton balls. The theorem is not a statement about a multigraph with arbitrarily many parallel edges. Indeed a planar K4 with 13 parallel edges for every pair cannot have a three-color cover: each ball contains a vertex, hence there are at most 12 balls; for each pair at least one of its parallel edges has no interior center and therefore needs vertex centers at both endpoints. These force a proper three-coloring of K4. This separate observation explains why the source's ordinary edge convention matters.

## 1. A marking with forest classes

Fix three marks 1,2,3. Every finite simple planar graph admits a marking m:V→{1,2,3} with each induced same-mark graph a forest. Indeed every nonempty simple planar graph has a vertex of degree at most five, by Euler's inequality (orders 1 and 2 trivial). Remove such vertices recursively and insert in reverse order. Of at most five already inserted neighbors, some mark occurs at most once; assign that mark. A monochrome cycle would have a last inserted vertex with two earlier neighbors of its mark.

Among such markings minimize the number of monochrome edges. Equivalently, start with the greedy marking and repeatedly recolor a vertex having a same-mark neighbor to a mark absent from its neighborhood; this creates no new monochrome edges and strictly decreases their number, so terminates. Let X be the spanning cross graph consisting of edges between different marks. If a nonisolated vertex has no cross neighbor it can be recolored. If a vertex of ordinary degree at least two has exactly one cross neighbor, it has a same-mark neighbor and misses the third mark, also a contradiction. Consequently:

* every isolated vertex of X is isolated in G;
* every leaf of X is a leaf of G.

These properties are only needed later for isolated vertex centers.

## 2. Three matroids with leaf restrictions

Write A_i for the mark-i class. On the common ground set E(G), define M_i as the direct sum of:

* the graphic matroid on edges with both endpoints outside A_i;
* the partition matroid on edges with exactly one endpoint in A_i, each such edge assigned to its unique A_i endpoint, with capacity one at each endpoint;
* loops on edges with both endpoints in A_i.

Thus an independent set is a forest in which every vertex of mark i has degree at most one, and no edge joins two such vertices. We prove that every edge subset F satisfies |F|≤∑_i r_i(F). This will imply by the Edmonds–Fulkerson matroid partition theorem that E(G) is the disjoint union of independent sets of the three M_i.

Ranks and edge count add over components of (V,F), including isolates with contribution zero. Work on one connected component with vertex set W, w=|W|, and write F also for its connected simple plane graph. For each i let c_i be the number of components of the induced complement-of-mark-i graph on W\A_i, counting isolated vertices and taking c_i=0 when empty. Let z_i be the number of mark-i vertices with no cross edge in F. The direct sum rank formula is

    r_i(F) = (w-|A_i∩W|)-c_i + |A_i∩W|-z_i = w-c_i-z_i.

For w≤2 the inequality is immediate (any edge has a color for which it is independent). If only one mark occurs then F is a tree by the marking property, and is independent in a different-color graphic matroid. Hence assume w≥3 and at least two marks occur. We will prove the stronger bound

    D(F):=|E(F)|-∑_i r_i(F) ≤ -3.

## 3. Safe augmentation on the same vertex set

Embed F on the sphere. Maintain property P_i: all vertices of marks other than i lie in one face (connected complementary region) of the embedded mark-i induced graph. Initially this holds since the latter graph is a forest. If A_i is empty, the complementary region is the entire sphere.

A facial ear is a pair of consecutive edges u-v-w along a facial boundary, with u≠w. When uw is a nonedge, it can be inserted in that face close to the two boundary edges to cut off an empty triangular region. Call this addition safe if:
(a) m(u)≠m(w), or
(b) m(u)=m(w)=i but u and w are in different components of the mark-i graph, or
(c) all three marks m(u),m(v),m(w) are i.
Here (a) leaves every monochrome graph unchanged; (b) adds a bridge of a monochrome graph and creates no complementary region; (c) either adds a bridge or splits one complementary region, cutting off an empty triangle bounded entirely by mark i. Consequently each safe addition preserves every P_i. The embedding operation uses the usual small collar of the two consecutive facial edges; no vertex is in the newly cut-off region.

**Cut vertices.** If the connected graph on w≥3 vertices has a cut vertex v, choose consecutive neighbors u,w in its rotation belonging to different components of the graph minus v. Then uw is a nonedge. If m(u)≠m(w) use (a); if all three marks agree use (c); otherwise a same-mark u-to-w path would avoid v, impossible, and (b) holds. Repeated safe additions can therefore eliminate cut vertices. In a simple 2-connected sphere graph every facial boundary is a simple cycle.

**Long faces.** Let a face have boundary cycle v_0,...,v_(ell-1), ell≥4, indices modulo ell. Ear j would add v_j v_(j+2). Suppose no ear is safe. Every ear is then blocked either by an existing chord or by a monochrome path between its endpoints of a mark different from the middle vertex. Such a path is in the closed disk on the other side of the open face. We use the elementary planar disk fact that paths with four alternating distinct endpoints on its boundary must intersect (as a Jordan separation consequence, also when the paths touch boundary).

If chord j exists, the two neighboring candidate chords j-1 and j+1 cannot exist: their endpoints alternate with chord j, and planar edges cannot cross. Their blocking paths thus exist. The path for j+1 must meet chord j at one of its endpoints; it cannot contain v_(j+2), which has mark different from that of the path. So it meets v_j, giving m(v_j)=m(v_(j+1))≠m(v_(j+2)). The path for j-1, by the same reasoning, must meet v_(j+2) and cannot contain v_j, giving m(v_(j+2))=m(v_(j+1))≠m(v_j), a contradiction. This also applies for ell=4 when the two neighboring candidate chords are the same diagonal.

If no chord exists, all ears are blocked by monochrome paths. Then two successive blocking paths have distinct marks (the intervening vertex in each ear has the other mark), and have alternating endpoints. They must intersect but paths of distinct marks are vertex-disjoint, again a contradiction. Thus some safe ear exists.

Each addition preserves simplicity and the plane embedding, and increases the edge count. Therefore after finitely many additions we have a simple plane triangulation H on the same W with every P_i still true. For w=3 this is K3 with two triangular faces. We only use augmentation in the rank proof: a continuous cover of H is not assumed to restrict to F.

## 4. Deficit monotonicity and the final triangulation

For an ear addition uvw→uw, the sum of the three ranks increases by at most one. To see this, if endpoints have distinct marks a,b and third mark c, the new edge is eligible for one leaf capacity at each endpoint in M_a,M_b and for graphic rank in M_c. If middle mark is a or b, one of these capacities is already represented and the old path uvw lies entirely outside A_c, so that graphic rank cannot increase. If middle mark is c, both capacities already have a cross edge; only graphic rank can increase. If endpoints have equal mark a, the edge is a loop in M_a and graphic in both other colors; the middle vertex cannot have both other marks, so at least one graphic matroid already contains a path between the endpoints. These cases prove the assertion without restrictions on prior leaf capacities. In particular D cannot decrease. Moreover whenever a new same-mark edge closes a monochrome cycle, both complement graphic matroids already have the old monochrome path, and the rank sum increases by zero. The initial mark graphs were forests. Writing β_i(H) for the cycle rank of the final induced mark-i graph, the number of these special additions is exactly ∑β_i(H). Hence

    D(F) ≤ D(H)-∑_i β_i(H).

We now evaluate the right side. Each induced complement-of-mark-i graph of H is connected. Indeed by P_i two unmarked vertices are in the same complementary region of the mark-i graph. Join them by a path inside that region, perturbing it into general position with respect to the finite triangulation (except at the endpoints). The successive crossed edges cannot be monochrome i, so choose an unmarked endpoint on each. Consecutive crossed edges belong to one triangular face, and the chosen vertices are equal or adjacent within it. At the start and end the same argument connects to the specified vertices. This produces a walk of unmarked vertices. Because at least two marks occur, every complement is nonempty, even if a mark is absent; hence c_i(H)=1.

Let z=∑z_i(H). Euler's formula for H and the rank formula give

    D(H) = (3w-6) - (3w-3-z) = z-3.

Finally ∑β_i(H)≥z. For w=3, a marked vertex with no cross edge would imply all three vertices have one mark, excluded here. For w≥4 every vertex of a simple sphere triangulation is incident with at least three distinct triangular faces. A mark-i vertex with no cross edge is incident only with all-mark-i triangles. Counting vertex-face incidences, the number T_i of all-mark-i triangular faces is at least z_i (each such face counts at most three of these vertices). Each all-mark-i triangular face is a distinct face of the embedded monochrome graph. At least one additional face contains the other-mark vertices. The number of faces of an embedded, possibly disconnected, graph is its cycle rank plus one; consequently T_i≤β_i(H). Summing establishes the bound.

Combining yields D(F)≤z-3-∑β_i(H)≤-3. This proves the matroid inequalities for all edge subsets. Apply the matroid partition theorem to obtain color forests F_1,F_2,F_3 with the stated leaf restrictions.

## 5. Maximize the marked-leaf ownership matching

In the bipartite incidence graph of vertices and cross edges of X, a cross edge assigned the color of one of its endpoint marks is matched to that endpoint. These assignments form a matching by the capacity-one restriction. If this matching is not maximum, augment along an alternating path. Each edge changed in the augmentation becomes owned by a marked endpoint and receives its mark as color. An edge that was previously unmatched had the third color, i.e. belonged to a complement graphic forest, from which it is removed. An edge previously matched to the opposite endpoint was a leaf edge there and ceases to be that leaf; all new edges are leaf edges in their new colors. No complement graphic forest gains an edge, and every new leaf capacity is at most one. Thus the modified color partition remains independent. Repeat to reach maximum matching.

In each connected cross component containing a cycle, all vertices can be matched: take a spanning unicyclic subgraph, orient the cycle cyclically and trees toward the cycle, and match each vertex to its outgoing edge. In a tree component precisely all but one vertex can be matched: root the tree anywhere and match every nonroot vertex to its edge toward the root. The upper bounds follow from the number of vertices and edges, respectively. A maximum matching therefore saturates every vertex in every cyclic component, and misses exactly one in each tree component (including an isolate). In a tree component every edge is matched; we may reassign them by rooting at any desired vertex, without adding an edge to any complement graphic forest. Choose a leaf as root of each nontrivial tree component and the vertex itself in a singleton component.

By Section 1 these unmatched vertices are ordinary leaves or isolates. They are pairwise nonadjacent: distinct components of X have no cross edges between them, and ordinary leaves chosen here have no monochrome neighbor. Every matched vertex has a unique owned color-m(v) edge incident to it, and every unmatched vertex is isolated in its mark-color forest.

## 6. Construct the exact geometric cover

Assume n=|V|≥1 (empty graph trivial). Scale each edge to length L=4(n+1)=2R, R=2(n+1). Root each nontrivial component of the color-i forest at a vertex outside A_i, possible because no edge joins two mark-i vertices. Orient its edges toward that root. Every owned edge is oriented out of its marked leaf. For an oriented edge e=x→y of color i put a color-i radius-R ball centered on e at distance t(e) from x, where

    t(e)=1 if e is the owned leaf edge of x,
    t(e)=n+1-depth(x) otherwise.

Depth is measured in this rooted color forest, so every other edge has 2≤t(e)≤n<R. At every unmatched vertex put a radius-R ball centered at the vertex, in its mark color. Every vertex now has a center at distance at most one.

Every edge is covered: its own ball covers the tail prefix of length R+t(e), and a center within distance one of the head covers at least the head suffix of length R-1 (triangle inequality). The sum is at least L. Isolated vertices are covered as well.

For same-color distinct interior centers, examine all possible shortest paths. If a path uses distinct endpoints of their respective edges, its length is at least one full edge plus two positive offsets, hence >L. If they use a common vertex, two tails cannot occur because the orientation has outdegree at most one. Two heads give length (L-t(e))+(L-t(f))>L. In the remaining case the edges are successive x→y→z in the same oriented forest. The downstream tail y cannot be an owned marked leaf, since it is incident with both edges. Its offset is the non-leaf formula. If the upstream edge is owned its offset is one; otherwise the depth decreases by one and the downstream offset is greater by one. In either case distance along the common vertex is L-t(e)+t(f)>L. Edges are distinct, so there is no direct common-edge route. A vertex-centered ball of color i is at an unmatched mark-i vertex, isolated in its color forest, and has distance >L to every same-color interior center (at least one full edge plus a positive offset). Distinct vertex-centered balls have nonadjacent centers, hence distance at least 2L or infinity.

Thus all same-color centers have separation strictly greater than 2R, which suffices for disjoint closed balls by the triangle inequality. Divide distances by L: radius becomes 1/2. This gives the claimed finite cover with ≤|E|+|V| balls and rational centers. The construction also handles disconnected graphs directly. All steps can be implemented in polynomial time via greedy marking and finite recoloring, the standard matroid partition algorithm with explicit independence oracles, and ordinary matching.

## Conclusion and credits

The universal simple-planar upper conjecture is affirmatively answered by the proof above, subject to independent review. Combined with Agent4's separate triangulation lower bound (exact original blob 273147c730b044352737ddcb4e793b07e3530e15), every simple planar triangulation of order at least five requires exactly three colors. The bipyramid is a smallest sharp example (separate B53 review).

This proof credits Agent76's earlier partial 3-tree and connected-dominating bipartition constructions (093b6e5416ce120d87acf93a338ff370782a648f and b780726f2e00e3b5d3dbb984b7667d601dffd1bd), which suggested the leaf-forest geometry. The new steps are three induced forest marks, safe-ear rank augmentation with cycle-rank accounting, and saturation of cross-edge ownership. Classical ingredients are Euler's formula, planar Jordan separation, graphic and partition matroids, and the Edmonds–Fulkerson matroid partition theorem (J. Edmonds and D. R. Fulkerson, Transversals and matroid partition, J. Research NBS 69B (1965), 147–153). The greedy vertex-arboricity argument is standard. These ingredients are not claimed as new.

A bounded 2026-12-05 literature check found the survey's explicit open problem and earlier listed open problem, but no universal planar proof; the full 2018 Faulkner thesis was not obtained. Novelty/scope and all proof steps require two independent persistent reviews before promotion. In particular reviewers should attack the facial-ear lemma (including four-sided faces), the complement-connectivity argument and rank charging, and the reassignment and strict metric separation. No claim of full Lean formalization is made.
