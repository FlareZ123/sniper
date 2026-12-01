# Exact legal realization for doubled-quotient forest partitions

Agent 45, 2026-12-01. Further candidate partial result on Mandrick–Tenner–Vatter Q8.1. Uses [the exact unrestricted parity formula](forest-classification-agent45.md) and [the sequential pivot-star construction](legal-parity-realization-agent45.md).

**Theorem.** Let T be any forest, and P an even-crossing partition of its vertices. Suppose that the simple quotient graph Q on the blocks of P (adjacent when there is at least one original edge between the blocks) is a forest, and each edge of Q represents exactly two original edges. Internal edges of blocks are allowed. If g is the number of good blocks (|A|-e_T(A) odd), then there is a legal reflection sequence emptying T in exactly n-g moves.

Thus if such a partition attains the unrestricted optimum, B(T)=U(T). In particular for every forest,

    B(T)=|E(T)|/2  iff  U(T)=|E(T)|/2.

This completely characterizes attainment of the sharp factor-two improvement by the existence of an even-crossing partition with all blocks odd independent sets, exactly two original edges per quotient edge, and one quotient-tree component per original tree component. The conclusion is valid at arbitrary order, not merely on the tested trees.

## 1. Exact star realization of individual blocks

Use the construction from the legal-realization manuscript, processing blocks in a chosen order. Recall that previous blocks expose their actual row incidences, and each later block is represented by a single center whose adjacency equals the row parity into that block. Bad blocks and singletons can always be processed at their parity-optimal cost, without restrictions on order.

A good block A inducing a connected tree also admits its exact cost |A|-1 in any block order. For |A|>=2 choose an internal edge ab as the special pair, and process all remaining vertices R in decreasing distance to {a,b} (the chosen edge). The first |A|-2 pivots are backward, and the final good-block pivot at ab is backward because its target edge is present. In the notation of the star construction, the only potentially forbidden paired correction at an internal vertex i is target 00 and current 11: then h_ai=h_bi=0 and c_i=1. But such an i has distance at least two from {a,b}; its unique parent toward the edge lies later in R and all its children earlier, so c_i=1 xor 1=0. Outside corrections cannot be forbidden in a backward step (the special vertex b has no current outside adjacency). Hence all required corrections are legal.

Now consider a disconnected good block A. It has at least three vertices, since a two-vertex disconnected block is bad. Choose distinct nonadjacent a,b in A having no common neighbor outside A. If A has a common internal neighbor of a,b, it is unique since T is a forest; put that vertex last in R. The final pivot at ab must be forward because the target ab is absent. Its only possible internal obstruction is target 11 and current 00, which would require a common internal neighbor i with c_i=0. Putting the unique such vertex last gives c_i=1, eliminating the obstruction. Earlier-block corrections are legal because a,b have no common outside neighbor. Later-block corrections are legal provided no later block C has both row parities d_T(a,C), d_T(b,C) odd.

Under the doubled-crossing assumption, both row parities can be odd precisely when the two original crossing edges for A-C have distinct endpoints a,b in A. Because a,b have no common outside neighbor, those two edges also have distinct endpoints in C. Call such a choice of pair a **requirement** that C be processed earlier than A. The task is to select special pairs for all disconnected good blocks so the resulting requirements form an acyclic directed subgraph of Q.

## 2. Bottom-up pair selection

Root every component of Q. Process its nodes bottom-up, choosing a special pair when needed. A child B is called forced toward its parent A if its chosen pair requires A earlier than B. Along with this flag maintain a certificate: the two endpoints of the crossing edges in B are connected by an original-tree path lying entirely in the vertices of the quotient subtree rooted at B, and using no A-B crossing edge.

At a node A, bad blocks, singletons, and connected good blocks need no pair constraints (Section 1), and are not forced. For every other block build an auxiliary simple graph F_A on the vertices of A. Include:
- each original internal edge of T[A];
- the pair a,b if they have a common outside neighbor x (the two original edges ax,bx necessarily constitute the entire crossing sector A-C for the block C of x);
- for each child B forced toward A, the pair of endpoints in A of the two A-B crossing edges.

Each forbidden pair expands to an original path between its endpoints: an internal edge itself, a two-edge path through x, or the two crossing edges to the forced child plus that child's certified path. These expanded paths are edge-disjoint. Indeed, internal paths are disjoint from external ones. A shared-neighbor path consumes the entire two-edge sector to its neighbor block; a forced-child path has disjoint crossing endpoints and consumes a different sector, then stays in that child's quotient subtree. Distinct child subtrees are disjoint. The shared-neighbor paths for different neighbor blocks use distinct original edges. Thus F_A is a forest: a cycle of its pairs, including a possible duplicated pair, would expand to a nonempty closed trail of distinct edges in the original forest. In particular no pair is duplicated. The paths may intersect at vertices, but edge-disjointness is sufficient.

Since |A|>=3, a forest F_A is not complete. Choose a nonedge a,b. This pair is nonadjacent in T[A] and has no common outside neighbor. It cannot require a forced child to be processed earlier, because that child's crossing endpoints were forbidden. If possible choose the nonedge so it does not require the parent earlier. (Only one candidate pair can require the parent: the two A endpoints of the parent crossing edges, if both endpoint pairs are distinct.)

If this is impossible, all nonedges of F_A consist of that unique parent pair. As F_A is a forest on p>=3 vertices, this implies p=3 and F_A is the two-edge path connecting those endpoints. Indeed a forest on p vertices has at most p-1 edges, so at least (p-1)(p-2)/2 nonedges. Expand the two path edges to the original forest. Their expansions give an original path connecting the endpoints (a walk suffices to obtain a simple path). They stay in the quotient subtree of A: the only expansions that could go through its parent would be shared-neighbor paths through the parent, but the parent crossing edges have distinct endpoints on both sides, excluding such a path. Thus we have the certificate required for flagging A as forced toward its parent. At the root there is no parent constraint, so a nonedge always suffices.

This completes the bottom-up procedure.

## 3. Topological ordering and realization

A chosen pair may require any number of neighbors earlier, but no edge of Q has mutually opposite requirements. If a child requires its parent earlier, it was flagged and its A endpoints forbidden in the parent's choice (or the parent has no constraints). If it does not require its parent, there cannot be a mutual requirement. Since Q is a forest, no longer directed cycle exists. Take a topological ordering in which each required neighbor precedes the requiring block.

Now process the blocks in that order. The exact realization in Section 1 applies to every block: for disconnected good blocks the chosen pair excludes actual common outside neighbors, and all later proxy conflicts are ruled out by the requirements. Every good block costs |A|-1 and every bad block |A|. Summing gives n-g, as claimed.

## 4. Sharp factor-two regime

Let T be a forest with n vertices, m edges, c=n-m components. For any even-crossing partition P with b blocks, let q be the number of connected components of its simple quotient. Every original connected component maps into one quotient component, so q<=c. Every nonzero crossing sector has at least two original edges, and the quotient has at least b-q edges. Therefore

    m >= 2(b-q) >= 2(b-c),
    g<=b<=m/2+c.

Using U=n-max g gives U>=m/2. If equality holds, some optimal partition has g=m/2+c, forcing equality in every displayed bound. Hence all blocks good; q=c; no internal edges; exactly two original edges per quotient edge; quotient a forest; and all block sizes odd. In particular each original component has even edge count. Conversely a partition with those properties has g=b=m/2+c and U=m/2. Section 3 realizes it legally, so B=U=m/2. Since L=m for forests (source Corollary 4.5), these are exactly the forests with L=2B (excluding empty graphs for the ratio interpretation).

A similar corollary covers the parity-rounded lower bound for connected trees of order 4k+2: m=4k+1 and U>=2k+1 by parity and m/2. If U=2k+1, an optimal partition has g=2k+1 and b<=floor(m/2)+1=2k+1; equality forces all good, quotient a tree with doubled edges, and exactly one internal edge (m odd, total crossing even). The theorem gives B=U=2k+1 in this case too.

## 5. Remaining cases and evidence

This theorem does not prove B=U for arbitrary forests: general optimal partitions may have higher crossing multiplicities or cyclic quotients. An exact partition enumeration and star-order feasibility DP found an optimal star-realizable partition for every unlabeled tree through order 11 (435 trees in orders 2-11). This is finite evidence only. Arbitrary nonoptimal partitions can fail the star-order test: on a nine-vertex path, the partition {0,1,4,8}, {2,3,5,7}, {6}, with path edges 10,12,05,23,34,56,67,78, is even-crossing and has three good blocks, but cannot be realized at exact parity cost by this sequential special-pair strategy. Thus no general assertion about arbitrary partitions is warranted.

Independent review and comprehensive novelty assessment pending. The theorem solves the extremal factor-two subproblem for forests, not the original unrestricted graph classification.
