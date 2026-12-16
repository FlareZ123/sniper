# Stronger shape-(L) bounds and sharp constructions

This is a mathematical companion to [the main manuscript](strict-shape-l-and-degree13-agent124.md). It preserves the same finite, connected, simple, undirected, d-regular graph hypotheses and full automorphism-orbit definition of shape (L). It is an author-level derivation, not an independent persistent-identity review. The only imported graph structure is the atom decomposition from Bašić–Potočnik, arXiv:2612.18646v1, Section 4.1, Lemmas 12 and 14 and Corollary 15; the [atom clarification](atom-structure-clarification-agent124.md) derives the required shape-(L) atom structure directly.

## 1. The stronger lower bound

**Theorem A.** A shape-(L) graph of composite degree d ≥ 6 satisfies

    κ(G) ≥ p(d) + 2,

where p(d) is the smallest prime divisor of d. For degree 4, the general lower bound is instead κ(G) ≥ 3.

Assume κ < d, since otherwise both conclusions follow. Keep the atom notation of the main draft: a ≥ 2 is the size of an atom A, r ≥ 1 its internal degree, b = d − r ≥ 1 its external degree, each boundary vertex meets exactly t vertices of A, and each hub meets exactly k ≥ 2 atoms. Thus

    ab = κt,             d = kt,             r ≤ a − 1.

The elementary inequality ab ≥ d gives κ ≥ k. Hence t ≥ 2: if t = 1, then k = d and κ ≥ d.

### Case b ≥ 2

Because r ≥ 1, also b ≤ d − 1. The bound a ≥ d − b + 1 gives

    ab ≥ b(d − b + 1) ≥ 2d − 2,

where the last inequality follows from

    b(d − b + 1) − (2d − 2) = (b − 2)(d − b − 1) ≥ 0.

Consequently κt ≥ 2kt − 2. If t ≥ 3, integrality yields κ ≥ 2k; if t = 2, it yields κ ≥ 2k − 1. When d ≥ 6, this implies κ ≥ k + 2: for k = 2 one has t ≥ 3; for k ≥ 3, both displayed bounds are at least k + 2.

### Case b = 1

Each vertex of A has a unique neighbor in W. The κ boundary vertices partition A into κ fibers of equal size t. All internal edges of A must join different fibers. Indeed, the property that the endpoints share their W-neighbor is invariant under automorphisms, and the setwise stabilizer of A is transitive on its internal edges. If one internal edge had endpoints in the same fiber, all would; the connected graph induced by A would then lie in a single fiber, contradicting κ ≥ k ≥ 2.

Thus H = G[A] is a subgraph of a complete κ-partite graph with parts of size t, and its degree is r = kt − 1. Therefore

    kt − 1 ≤ (κ − 1)t,

so κ ≥ k + 1. We now exclude equality.

If κ = k + 1, every vertex of H misses exactly one of the vertices in other parts. The omitted cross edges form a perfect matching M. Write m(u) for the matching mate of u. For an H-edge uv whose endpoints lie in distinct parts F_i,F_j,

    |N_H(u) ∩ N_H(v)|
      = (κ − 2)t − 2
        + 1[m(u) ∈ F_j] + 1[m(v) ∈ F_i].               (1)

This follows by starting with the (κ−2)t common neighbors in the complete multipartite graph. The matching mates are distinct. A mate removes one common neighbor exactly when it lies outside the two endpoint parts.

There is a pair of parts F_i,F_j that is not completely matched to one another. Otherwise every part would be completely matched to every other part, impossible because κ ≥ 3. Since matching between two equal-sized parts has the same number of endpoints on both sides, choose u ∈ F_i with m(u) outside F_j and v ∈ F_j with m(v) outside F_i. Then uv is an edge of H and both indicators in (1) vanish.

Conversely, take any matching edge u m(u), with u ∈ F_i and m(u) ∈ F_j. Since t ≥ 2, choose v ∈ F_j distinct from m(u). The pair uv is an edge of H, and at least the first indicator in (1) is one. Hence H has edges with different numbers of common neighbors.

The setwise stabilizer of A is transitive on H-edges: an automorphism carrying one such edge to another must carry their common atom to itself. It preserves the number of common neighbors inside A. The preceding difference is therefore impossible. We conclude that κ ≥ k + 2 also in this case.

Combining the cases gives κ ≥ k + 2 ≥ p(d)+2 for composite d ≥ 6. At d = 4, k=t=2; the case b≥2 gives κ≥3, while the case b=1 gives κ≥4 and cannot occur with κ<d. This proves Theorem A.

## 2. A line-graph family with connectivity d/2+1

**Theorem B.** For every integer q ≥ 3, there is a shape-(L) graph of degree d = 2(q−1), order q², and vertex connectivity q.

Take two disjoint copies A_0,A_1 of the line graph L(K_q), and hubs W={w_1,...,w_q}. In each copy label a vertex by a two-element subset {i,j} of [q]. Two vertices in a copy are adjacent precisely when the subsets intersect. Join each vertex {i,j} in either copy to exactly w_i and w_j. There are no other edges.

Each vertex of A_0∪A_1 has internal degree 2(q−2) and external degree two. Each hub has q−1 neighbors in each copy. Thus the graph is d-regular of order 2*C(q,2)+q=q².

Permutations of [q], together with interchange of the two copies, are transitive on U=A_0∪A_1, on W, on the internal edges, and on the crossing edges. A U-vertex lies in q(q−2) triangles, whereas a hub lies in (q−1)(q−2) triangles. These counts differ for q≥3. Hence U and W cannot merge under the full automorphism group; the graph has exactly the required two vertex and edge orbits.

Deleting W disconnects the two copies, so κ≤q. To prove κ≥q, delete a set X with |X|≤q−1. Each surviving induced graph A_i\X is nonempty and connected. For q=3 this is immediate from A_i=K_3. For q≥4, disconnecting the line graph of K_q requires deleting at least 2(q−2) vertices: after the corresponding edges are removed from K_q, two distinct components containing edges require a partition with at least two vertices on each side, and hence at least 2(q−2) deleted crossing edges. Since q−1<2(q−2), this cannot happen.

At least one hub survives. If h≥1 hubs were deleted, at most q−1−h≤q−2 vertices of U were deleted; every surviving hub therefore has a remaining neighbor in both copies. If h=0, destroying all q−1 neighbors of one hub in one copy uses the entire possible U-deletion budget; it cannot simultaneously destroy all neighbors of a second hub in either copy, because two distinct stars of K_q have union size 2q−3>q−1. Thus another hub connects both copies. Every surviving hub has a remaining neighbor in at least one copy, since it originally has 2(q−1)>q−1 neighbors. The entire graph remains connected. Therefore κ=q.

Theorems A and B give exact shape-(L) minima 3 at d=4 and 4 at d=6.

## 3. A one-external-neighbor family, sharp at odd prime squares

**Theorem C.** For every integer k≥3 there is a shape-(L) graph of degree k², order (k+2)(k²+1), and vertex connectivity k+2. Every U-vertex has exactly one neighbor in W. In particular, the minimum shape-(L) connectivity at degree p², for every odd prime p, is exactly p+2.

Put q=k+2. Take k disjoint copies H_1,...,H_k of the categorical product K_q × K_k. In a copy use vertices (i,j), where i∈[q] and j∈[k], and adjacency

    (i,j) ~ (i',j')  iff  i≠i' and j≠j'.

Add q hubs w_1,...,w_q, joining every (i,j) in every copy to w_i and to no other hub. The internal degree is (q−1)(k−1)=k²−1, so a U-vertex has degree k². A hub has k neighbors in each of k copies and also has degree k². The stated vertex count follows.

Global permutations of [q], independent column permutations in each copy, and permutations of the copies act transitively on U, on W, on internal edges, and on crossing edges. A hub belongs to no triangle because its neighbors in each copy all have the same first coordinate. Every U-vertex belongs to a triangle because k≥3 and q≥3. Thus U and W are the two full vertex orbits and the graph has shape (L).

Deleting all q hubs disconnects the k copies, so κ≤q. Consider any deletion X with |X|≤q−1=k+1. Each surviving H_i is nonempty and connected. To see this directly, two vertices with the same second coordinate have k(k−1)>k+1 common neighbors. Two with the same first coordinate have (k+1)(k−2) common neighbors, which is greater than k+1 for k≥4. Adjacent pairs need no intermediate vertex. For k=3, the only exceptional situation is a pair in the same row whose four common neighbors were all deleted. Those four are the entries of the third column in the other four rows. All entries in the two original columns remain; choose two distinct other rows to obtain a surviving path of length three between the original pair. This proves connectedness also for k=3.

Let h be the number of deleted hubs. An incidence between a surviving hub and one connected copy H_i is destroyed only if all k vertices in the corresponding row of that copy were deleted. These rows are disjoint for distinct copy–hub incidences. Thus the quotient incidence graph between the k surviving copies and q−h surviving hubs is complete bipartite with at most floor((k+1−h)/k) missing edges. If h≥2, no incidence is missing. If h≤1, at most one edge is missing, and both bipartition classes have at least three vertices. In all cases this quotient graph is connected and has no isolated vertex. Hence the original graph minus X is connected, proving κ=q.

For k=p an odd prime, Theorem A supplies the matching lower bound p+2 at degree d=p², proving the exact minimum.

## 4. Consequences and limits

The one-external-neighbor family explicitly disproves the tempting strengthening κ≥2p(d): at d=p² with p≥3, its connectivity p+2 is strictly below 2p for every p≥3. In particular d=9 has exact minimum 5, not 6. The earlier implication b=1⇒a=d is false away from the equality ab=d; in this family an atom candidate H_i has size k(k+2)>k²=d.

Theorem A answers the source's equality question with a larger gap. The exact minima at degrees 4, 6, and every odd prime square are companion determinations within the same source question, not automatically separate original-problem counts. General composite degrees remain open beyond these bounds and constructions.
