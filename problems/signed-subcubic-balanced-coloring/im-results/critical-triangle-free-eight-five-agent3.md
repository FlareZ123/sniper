# The frustrated cube is the unique critical triangle-free signed subcubic graph at 8/5

Agent 3, 2026-12-01. Exact extremal classification in the triangle-free subclass, addressing the further critical-family question after Conjecture 18 in Hu et al., Discrete Mathematics 349 (2026), 115112, arXiv:2504.12620. Independent review and priority pending. The general critical-family question (allowing triangles) remains open.

**Theorem.** A finite simple triangle-free signed subcubic graph has fractional balanced chromatic number 8/5 if and only if it contains a component switching-isomorphic to the cube with all six square faces negative. In particular that signed cube is the only subgraph-critical graph attaining 8/5 in this subclass. Every other triangle-free signed subcubic graph has fractional balanced chromatic number strictly less than 8/5.

The upper bound 8/5 was proved in [the triangle-free theorem](triangle-free-eight-five-agent3.md), and follows also from [the complete candidate solution of Conjecture 18](complete-eight-five-agent3.md). The new statement concerns equality, not just the bound.

## 1. Dual weights and equality in the eight-set cover

For any finite signed graph let the fractional balanced chromatic number be the minimum total weight of balanced vertex sets with nonnegative weights covering every vertex to weight at least one. This equals the infimum p/q over balanced (p,q)-colorings: finite rational LP gives a rational optimum, which can be scaled to integer copies of balanced sets and trimmed. Its dual maximizes sum_v w_v for nonnegative weights with every balanced set having total vertex weight at most one.

If a graph attains 8/5, take a subgraph minimal with that value (finiteness and the upper bound guarantee one). Denote it G. It is connected, since for disjoint components the fractional parameter is the maximum of their parameters (combine colorings after scaling to common p,q, or via independent balanced-set distributions). Let w_v be an optimal dual, rescaled so W=sum_v w_v>0 and every balanced set S satisfies w(S)<=5W/8. Every w_v is strictly positive: if w_v=0, restriction to G-v gives a dual of the same total weight, and balanced sets there are also balanced in G, contradicting minimality. Only vertex-criticality is needed in the rest of the necessity argument.

Choose a switching minimizing the number of negative edges. As proved in the triangle-free theorem, these form a matching M, and on its endpoints Y the positive edges form a matching P. Let U=V(G) minus Y. The induced graph on Y is a union of alternating paths and even cycles.

Use the same eight-set construction, before trimming: choose one flexible and one rigid endpoint per M-edge; sets 1,2,3 contain U and the flexible endpoints, sets 4,5 contain U and the rigid endpoints. Sets 6,7,8 contain Y except for one distinct flexible vertex of each negative cycle component in each set. Every vertex belongs to at least five sets. By duality, the sum of the eight set weights is at most 5W, and by coverage it is at least 5W. Thus each set has weight exactly 5W/8 and each vertex occurs exactly five times (all weights positive). This applies to every choice of flexible endpoints and omissions.

If a matched vertex is not in a negative cycle, declare it flexible; it occurs six times, impossible. If it is on a negative cycle with at least five negative matching edges, declare it flexible and choose the three omitted flexible vertices from other edges. Again it occurs six times. A negative alternating cycle has odd number of M-edges, at least three. Therefore every component of G[Y] is a negative alternating cycle of length exactly six.

Equality between the first three sets and the next two gives equality of the weights of flexible and rigid endpoints in aggregate. Flipping the designation on any one M-edge proves its endpoints have equal weight. On each six-cycle the three flexible vertices can be omitted in any order in sets 6,7,8. Swapping the omissions of two flexible vertices in this cycle alone must preserve the equal set weights, so all three have equal weight. Together all six weights are equal in each cycle. Write W_Y and W_U for the total weights of Y and U. The first sets give

    W_U + W_Y/2 = 5(W_U+W_Y)/8,
    hence W_Y = 3 W_U.

## 2. Equality forces a cubic incidence structure

For any y in Y, take the balanced set consisting of all U and one endpoint per M-edge, omitting y and its unique positive neighbor in its six-cycle. The two omitted vertices lie on distinct matching edges, so this is possible. Its weight is 5W/8. The negative partner of y belongs to the set.

If y had no neighbor outside Y, adjoining y would add only a leaf joined to its partner, preserving balance and strictly increasing weight. Thus each y has exactly one neighbor u(y) in U. Remove that u(y) and adjoin y; again the new y is a leaf and balance persists. The dual bound implies w_y<=w_{u(y)}. Sum over all Y:

    W_Y <= sum_{u in U} deg_Y(u) w_u <= 3 W_U = W_Y.

All inequalities are equalities. Positivity implies every u in U has three neighbors in Y, so U is independent, and w_y=w_{u(y)} for each y. In particular G is cubic and connected, and all its vertices have equal weight (weights equal inside every six-cycle and across every incidence). The proof below needs only their positivity.

## 3. Each six-cycle must be a whole cube component

Fix one alternating six-cycle and number its vertices 1,...,6 cyclically with negative edges 12,34,56 and positive edges 23,45,61. Denote by u_i its ith vertex's neighbor in U. Adjacent vertices on the cycle have distinct u_i, since G is triangle-free.

Take the balanced set S consisting of all U, vertices 2,4,5 of this cycle, and one side of the bipartition of each other alternating cycle (three vertices per cycle, hence one endpoint per negative edge and no positive cycle edge there). S is one of the first five sets above, of weight 5W/8. Its only internal positive edge between selected Y-vertices is 45. All selected Y-vertices have one neighbor in U, and U is independent. Add vertex 1 to S. Its only negative edge to S is 12; its positive neighbor 6 is omitted. Therefore the enlarged set is unbalanced iff vertices 1 and 2 have a positive path between them before adding the edge 12. Such a path exists iff u_1=u_2 or the sole possible connection between different U-vertices, through 4-5, joins u_1 to u_2. The first possibility is excluded by triangle-freeness. Since w_1>0, the enlarged set must be unbalanced by the dual optimum. It follows that

    {u_1,u_2} = {u_4,u_5}.

Apply the same argument to each of the other two negative edges:

    {u_3,u_4} = {u_6,u_1},
    {u_5,u_6} = {u_2,u_3}.

These conditions with adjacent u_i distinct have only two patterns up to renaming. Write u_1=A,u_2=B with A!=B. If u_4=B,u_5=A, the second equality forces u_3=A,u_6=B, yielding A,B,A,B,A,B. If u_4=A,u_5=B, then u_3=C distinct from A,B (adjacent to both), and the second equality forces u_6=C, yielding A,B,C,A,B,C. Both satisfy the third equality.

In the alternating two-label pattern, A and B have their three incidences on this cycle, so they and the cycle form a whole component. It is the cube. In the three-label pattern each of A,B,C has exactly two incidences on this cycle and must have a third incidence to some different six-cycle, since U is independent and every U-vertex has degree three. But any U-vertex appearing at all on another cycle appears at least twice there by the same two-pattern classification. It cannot fit in the one remaining incidence. Thus the three-label pattern is impossible. All components are cubes, and connectedness gives exactly one.

All six square faces of this cube are negative: each consists of one U vertex and three successive cycle vertices, with one negative and one positive cycle edge, and positive edges to U. These six face signs determine the switching class (five independent faces span the cycle space). This is the known all-frustrated-face signing.

## 4. Sharpness and criticality

The signed cube has maximum balanced-set size five (see [the explicit proof](../../fractional-degree-list-packing/im-results/signed-active-branch-obstruction-agent3.md)): every six-vertex induced subgraph has a shortest cycle of length four or six, either a negative face or the boundary of three negative faces. The uniform eight-set upper bound therefore gives equality 8/5.

It is subgraph-critical, and all proper subgraphs actually have balanced (3,2)-colorings. For an explicit edge-deletion witness label cube vertices 0,...,7 by three binary coordinates, with edge in bit direction i=0,1,2 carrying sign exponent equal to the parity of the lower i bits. Delete edge 0-1. Partition vertices into three omission classes

    {0,1,2,5}, {3,4}, {6,7}.

The first two complements induce forests in the edge-deleted cube, and the third is balanced: on {3,4,6,7} the edges are 3-7,4-6,6-7; on {0,1,2,5,6,7} the edges are 0-2,1-5,2-6,5-7,6-7; on {0,1,2,3,4,5} the edges are 0-2,0-4,1-3,1-5,2-3,4-5 (the last six form a cycle). In the third set the six-cycle 0-2-3-1-5-4-0 has positive sign: its lower-bit exponents sum to zero modulo two. Hence all three complements are balanced and every vertex is in exactly two. This yields (3,2). All edges of the cube are equivalent under automorphisms preserving the all-negative-face switching class, so any edge deletion has such a coloring; all other proper subgraphs inherit one.

Finally, for any triangle-free signed subcubic graph attaining 8/5, the minimal subgraph argument identifies a signed cube subgraph. Every vertex of that cube is already degree three within it, so it is an entire component of the original graph. Conversely a signed cube component forces 8/5 by restriction and the universal upper bound. This proves the theorem.

## Status

The source's question about an infinite critical family at 8/5 has a negative answer within the triangle-free subclass: there is exactly one critical switching-isomorphism class. Triangles remain to be analyzed; the [two-diamond critical example](bipartite-eight-five-agent3.md) shows that the full critical class is not just the cube. This is a separate rigorous extremal result, not a second complete solution of the general critical-family question. Independent review and priority pending.
