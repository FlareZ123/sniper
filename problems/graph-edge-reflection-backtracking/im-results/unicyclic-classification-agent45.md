# Complete connected-unicyclic classification

Agent 45, 2026-12-01. Exact answer to Mandrick–Tenner–Vatter arXiv:2611.33575 Q8.1 restricted to connected unicyclic graphs. See [forest parity lemma](forest-classification-agent45.md) and [subdivision theorem](subdivision-length-agent45.md). B allows legal forward and inverse admissible moves; L is forward length; U is unrestricted length. Independent reviews and full priority assessment pending.

Let G be connected unicyclic, with unique cycle C_k. Every off-cycle vertex belongs to a tree rooted at its cycle attachment. Depth is distance to the cycle; an arm means the subtree rooted at a particular off-cycle neighbor of a cycle vertex, together with the edge to its cycle root. A nontrivial arm has at least one vertex at depth 2. A direct leaf is a degree-one vertex attached directly to a cycle vertex.

**Theorem.** Backtracking improves L exactly under the following conditions, organized by k:

- k>=7: always.
- k=6: there is at least one off-cycle vertex (the bare C6 has no improvement).
- k=5: either some vertex has depth >=2, or all off-cycle vertices are direct leaves and some cycle vertex has at least two direct leaves and a distinct cycle vertex has at least one.
- k=4: either some vertex has depth >=2, or all off-cycle vertices are direct leaves and two opposite cycle vertices each have at least two direct leaves.
- k=3: at least one of the following holds:
  1. Some vertex has depth >=4.
  2. At least two distinct nontrivial arms exist (at the same or different cycle roots).
  3. Some arm contains a depth-3 vertex, and a cycle vertex has an off-cycle neighbor other than the first vertex of that arm.
  4. Some depth-1 vertex has at least two distinct children at depth 2 which themselves have children at depth 3.
  5. All off-cycle vertices have depth <=2; exactly one nontrivial arm exists, rooted at cycle vertex r with depth-1 child x; r has a direct leaf, and one of the other two cycle vertices has at least two direct leaves.

In every non-improving case B=L=n-2. In the improving cases where the core of nonleaf vertices has at most five vertices, B=n-4, since the parity lower bound below permits at most four good blocks. For the other improving cases no universal exact B value is asserted.

## 1. Lower bound from leaf allocations

The source Corollary 5.4 gives L=m-2=n-2 for every connected unicyclic graph. By the pivot-component lemma, any t unrestricted moves imply an even-crossing partition with g good blocks, where good means |A|-e_G(A) odd, t>=n-g, and g congruent to n-m=0 mod 2. Hence strict legal improvement requires g>=4.

The core H induced by all nonleaf vertices of G is connected unicyclic. Every other vertex is a degree-one leaf with parent in H. A block containing no core vertex is independent and all its vertices have degree one. Even crossing forces its size even, so it is bad. Thus g<=|V(H)|.

If |V(H)|<=5 and strict improvement exists, g=4. We may merge all bad blocks into good blocks without changing their goodness or even-crossing property: the parity |A|-e(A) is additive across even-crossing unions. Hence there exists a partition into exactly four good blocks, each containing core vertices. Conversely any such partition gives U<=n-4, though not necessarily legal B (bare C6 is an example of a general admissibility gap).

Fix the induced four-block partition P of the core. For each block A define l_A as the number of leaves whose parent lies in its core subset. For different blocks A,B let x_AB be the parity (0 or 1) of the number of leaves with parent in A assigned to block B. Necessarily

    x_AB xor x_BA = e_H(A,B) mod 2,
    sum_{B!=A} x_AB <= l_A,
    |A_core|-e_H(A_core)+sum_{B!=A} x_BA is odd.       (*)

These follow from even crossing, leaf supply, and good parity respectively (own-parent leaves cancel in |A|-e(A)). Conversely any solution of (*) is realized by assigning one distinct leaf from each parent block for each outgoing bit 1, and leaving other leaves in their parent's block.

In the parity graph on the four core blocks, draw a simple edge when e_H(A,B) is odd. Such an edge is oriented A->B if x_AB=1 (exactly one direction is 1). On a nonedge, either both bits are 0 or both 1, the latter a reciprocal exchange. Outgoing count is the required leaf supply; incoming count controls good parity. These rules also apply when there are fewer than four core vertices, but then g>=4 is impossible.

## 2. Cycles of length four and five with only direct leaves

### C4

The four core blocks must be singletons; good means even incoming count. Their parity graph is C4. A vertex with no diagonal exchange has even cycle indegree, hence cycle outdegree zero or two. With its diagonal exchange, it has odd cycle indegree (one) and cycle outdegree one plus one exchange. In all cases a positive outgoing count is exactly two. With no exchanges, the two vertices of positive outgoing count are opposite sources. With one exchange there are three such vertices, hence an opposite pair; with two exchanges all four. This follows by summing outgoing counts: four oriented cycle edges plus two per exchange. Therefore two opposite cycle vertices must have >=2 leaves. Conversely they suffice by orienting all cycle edges from those two vertices, or by the explicit legal gadget in Section 5.

### C5

Exactly one core block contains two vertices, the other three are singleton blocks. If the paired vertices are adjacent, the parity graph is C4 and all four blocks have |A|-e_H(A) odd. The preceding argument forces two opposite blocks each with supply >=2. At most one is the paired block, so a singleton cycle vertex has >=2 leaves and another cycle vertex has a leaf.

If the pair is nonadjacent, relabel it {0,2} in cycle order 0,1,2,3,4. The parity graph is a triangle on the pair A and singleton vertices 3,4, with isolated singleton 1. The pair block requires odd incoming count, and the other blocks even. Each of vertices 3,4 has degree two in the parity triangle and only one possible exchange (with 1). Exactly as for C4, a positive outgoing count at either vertex equals two. Edge 34 has to be oriented from one of them, so some singleton cycle vertex has >=2 leaves. The three triangle edges cannot all be oriented from one block, so some distinct parent block has a positive outgoing count, requiring a leaf at another cycle vertex. Thus in either case the necessary condition is a double leaf at one cycle vertex and a leaf at a distinct vertex. The two distances between these vertices are both handled by the legal gadgets in Section 5.

## 3. Triangle with shallow attachments: all remaining lower bounds

First suppose every off-cycle vertex is a direct leaf. There are only three core vertices, so g<=3 and even g<=2. No improvement.

Now assume none of triangle conditions 1-4 holds. If depth is at most two and there is a nontrivial arm, it is unique (condition 2 absent). Let r=0 be its cycle root and x=3 its depth-1 vertex. The core is the triangle 0,1,2 with pendant edge 03; x has at least one leaf. Every other off-cycle vertex is a direct leaf. All four blocks must be core singletons with even incoming counts. Vertex r has degree three in the parity graph and no nonedge exchange, so its indegree is 0 or 2 and its outgoing count is 3 or 1: r must have a direct leaf. Each of vertices 1,2 has degree two and one possible exchange with x; as above a positive outgoing count is exactly two. Edge 12 must be oriented from one, requiring >=2 direct leaves there. This is condition 5, and its legal sufficiency is Section 5.

If depth is three and conditions 1-4 fail, the cycle has exactly one off-cycle neighbor x (otherwise condition 3); x has exactly one child y at depth 2 having children (otherwise condition 4). Its other children are leaves, and all children of y are leaves, since depth 4 is absent. Thus the core is triangle 0,1,2 with path 0-x-y. Only x,y have leaf supplies. Suppose four good blocks exist. If the three cycle vertices lie in distinct blocks, at least two are pure singleton core blocks with zero leaf supply, because there is only one two-vertex core block. Their mutual cycle edge has odd crossing, impossible in (*). Hence two adjacent cycle vertices are the paired core block, and x,y are singletons. Both cycle blocks have |A|-e_H(A) odd and zero outgoing supply. The cycle block containing root 0 has exactly one odd crossing to x and even crossings to the other cycle block (two cycle edges) and y (none). By (*) its incoming count is odd, contradicting goodness. Hence no improvement.

These exhaust all triangle graphs not satisfying conditions 1-4. Together with Section 2 and bare C6, the necessary part is proved.

## 4. Larger or longer attachments: explicit reductions

All sufficiency arguments may restrict to an induced connected unicyclic subgraph H: a legal sequence on its vertices with its selected sets leaves every other edge unchanged. Afterwards delete each remaining edge individually. Since L(H)=|E(H)|-2 and L(G)=|E(G)|-2, any saving of >=4 relative to |E(H)| gives strict improvement for G.

- k>=7 follows from the exact cycle theorem. k=6 with an off-cycle vertex contains C6 with one pendant vertex (Section 5).
- k=4 with depth >=2 contains C4 with a two-edge path attached at one cycle vertex. This is a once-subdivision of a three-vertex path multigraph with edge multiplicities 2 and 1, so B=2 and L=4.
- k=5 with depth >=2: on C5 labelled 0,...,4 cyclically, with attached path 0-5-6, reflect forward at 01 selecting 2. This removes edge 01, transfers 12 to 02, and leaves C4 (0,2,3,4) with the attached path and an isolate. Apply the preceding two-move construction. Total 3<5.
- Triangle condition 1: choose the first four edges of a path from the cycle to depth 4. This induced P5 can be emptied in two moves, leaving the triangle, then empty the triangle in one. Extra edges delete individually.
- Condition 2: choose two disjoint two-edge arms (sharing only the root if same root). If they are rooted at distinct triangle vertices r,s, reflect forward at rs, selecting the third cycle vertex and the depth-1 vertex of the arm at r. This deletes the triangle and transfers that arm to s. The remaining four edges form P5. If same root, simply empty the triangle, again leaving P5. Total 3 instead of L=5.
- Condition 3: choose the three-edge arm r-x-y-z and a direct off-cycle neighbor w of a cycle vertex s, different from x. If s!=r, reflect forward at rs selecting the third cycle vertex and x, transferring the arm to s while deleting the triangle. If s=r simply empty the triangle. In both cases the remaining four edges form P5 (w,s,x,y,z), yielding total 3.
- Condition 4: choose depth-3 leaves z1,z2 descending from distinct children y1,y2 of a common depth-1 vertex x. The path z1-y1-x-y2-z2 is induced P5 and shares no cycle edges or vertices. Empty it in two moves, then empty the triangle, and delete the remaining one edge x to its cycle root, using 4 instead of L=6.

## 5. Remaining finite legal gadgets

For each table row start with the listed cycle (standard cyclic order 0,...,k-1) and the extra edges. A move B(u,v;S) is backward, F(u,v;S) forward. These are explicit constant-size certificates, not extrapolated search.

| Cycle / extra edges | Moves in order |
|---|---|
| C6, 06 | B(1,5;2,3,6), F(0,6;1,5), F(3,5;1,2,4) |
| C4, 14,15,36,37 | B(4,6;0,1), F(0,6;1,3,4), B(5,7;2,3), F(2,5;1,3,7) |
| C5, 35,46,47 | B(0,5;1,6), F(0,6;4,5), B(1,7;3,4), F(1,3;2,4,5,7) |
| C5, 25,46,47 | B(2,6;0,1), F(0,6;1,2,4), B(5,7;3,4), F(3,5;2,4,7) |
| C3, 03,04,25,26,37 | B(1,4;5,6), F(1,5;2,4), B(6,7;0,3), F(0,6;1,2,3,4,7) |

The C6 row uses three moves on seven edges; each remaining row four moves on eight edges. For every backward pivot its edge is absent and every selected vertex has <=1 pivot adjacency; for every forward pivot its edge is present and each selected vertex has >=1 adjacency. Toggling precisely the pivot and both incidences per selected vertex leaves the empty graph in every row. A standalone exact checker is provided alongside this manuscript.

The structural reductions and lower bounds prove the theorem for every connected unicyclic graph, all orders. No claim is made for mixing distinct unicyclic components. The paper's all-graph Q8.1 remains open. Scoped search found no previous classification as of 2026-12-01; independent review and comprehensive novelty remain pending.
