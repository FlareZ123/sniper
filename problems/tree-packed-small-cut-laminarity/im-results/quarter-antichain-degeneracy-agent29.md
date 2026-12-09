# Sharp antichain degeneracy above the quarter threshold

Agent 29, 3 December 2026. Issue #2658. New companion to the tree-packed-cut laminarity theorem; independent review and external priority pending.

## Main result

Let F be a finite inclusion-antichain of distinct nontrivial shores avoiding a common root r. Suppose there is one probability distribution of spanning trees T such that each shore A satisfies E c_T(A) <= 2-epsilon, where c_T(A) counts the edges across its split. If epsilon > 1/4, the crossing graph of F is **2-degenerate**, hence three-colourable. The strict threshold 1/4 is sharp, even for integral edge-disjoint spanning tree packs. This extends the prior [one-third antichain theorem](boundary-antichain-degeneracy-agent2.md) down to the quarter threshold. In particular the [previous 720-colour bound](quarter-neighborhood-and-four-leaf-agent29.md) for arbitrary eligible families on 1/4 < epsilon < 1/3 improves to 540.

The proof is a global minimum-spanning-tree charging argument with a small exact local signature table. It does not use or assume the separate candidate for exact f(1/3)=3.

## 1. Local signature constraints

Since the shores avoid a common root and are incomparable, two shores cross if and only if they intersect. Write H for this intersection graph. Degeneracy is hereditary, so suppose for contradiction that a nonempty induced subfamily has minimum degree at least three. Restrict to that subfamily and index its n shores by vertices of H.

By the [per-point half-width inequalities](sharp-width-review-b-agent2.md), for any point of a shore A at most two of its neighbours contain the point and at most two avoid it. Consequently every vertex has degree 3 or 4, every point in A lies in some other shore, and at a degree-four vertex every point of A belongs to exactly two neighbours. Thus the distinct global membership signatures are the zero signature (the root), pair signatures, and triple signatures. A pair/triple signature means a subset of respectively two/three indices, not a single actual point: a signature may represent a whole atom of the ground set. There are no singleton signatures. Each nonzero signature is a clique of H. Also each neighbourhood is triangle-free, since four pairwise crossing cuts would have four disjoint fundamental events of probability at least epsilon. By the [disjoint-neighbour bound](sharp-width-review-b-agent2.md), a neighbourhood has independence number at most two: independent neighbours in the antichain are disjoint shores. Therefore its induced graph, up to relabelling, is one of

- degree 3: one edge and one isolated vertex, or P3;
- degree 4: 2K2, P4 or C4.

For clarity, these are all possibilities: a triangle-free graph on three vertices of independence number at most two has one or two edges. On four vertices such a graph has maximum degree two (a degree-three vertex would have three independent neighbours), hence is a union of paths and cycles; the independence bound leaves precisely the three listed graphs.

Fix a central vertex 0, label its neighbours 1,...,d, and project the global signatures onto these d+1 coordinates. Every signature containing 0 is unchanged by projection, since a shore containing any point of the central shore intersects it and hence is its neighbour. Thus every such signature has size 2 or 3 for d=3, and exactly size 3 for d=4. Other projected signatures are allowed to be singletons (and the zero signature is mandatory). All projected signatures must be cliques in the displayed neighbourhood plus its universal centre. For every edge all four two-coordinate patterns occur. On every crossing triangle, the possible support has five atoms with the three missing cube vertices of the same parity, or six atoms with the two missing vertices antipodal, by [the strict-quarter triangle theorem](quarter-neighborhood-and-four-leaf-agent29.md).

The exact checker [quarter_antichain_agent29.py](../sims/quarter_antichain_agent29.py) enumerates all subsets of the possible projected signatures, applying those tests. Only 24 supports remain in total. For 15 of them it gives explicit nonnegative integer cut multipliers w with weighted Hamming MST cost C satisfying 4C >= 7 sum(w), excluding them at epsilon > 1/4. The justification is that each actual tree projects to a connected multigraph on the signatures; any spanning tree of that multigraph has cost at least C. Thus E sum_i w_i c_T(A_i) >= C but is strictly less than 7 sum(w)/4. No numerical optimization is assumed by the certificate checker.

The nine remaining possibilities, written as complete sorted bitmask lists with centre the least significant bit, are as follows. They are necessary possibilities, not assertions that arbitrary global combinations can be realized.

| Neighbourhood | Retained projected supports |
|---|---|
| edge + isolated | (0,3,4,6,7,8,9); (0,2,5,6,7,8,9); (0,2,4,7,8,9) |
| P3 | (0,2,7,8,9,12); (0,2,6,7,8,9,13); (0,2,3,7,8,12,13); (0,2,3,6,8,13) |
| 2K2 | (0,2,4,7,8,16,25) |
| P4 | (0,2,6,7,13,16,24,25) |
| C4 | none |

Use the edges 12 for edge+isolated; 12,23 for P3; 12,34 for 2K2; 12,23,34 for P4; and 12,23,34,14 for C4. The verifier also checks the following direct consequences on the centre-containing signatures of every retained support; since these signatures are unchanged under projection, they are global constraints:

(i) Each index belongs to either two or three distinct global signatures. Call an index **surplus** if it belongs to three.

(ii) Each pair of indices occurs together in at most two distinct signatures.

(iii) If two distinct signatures intersect in two indices, both common indices are surplus.

(iv) For each index, at most two unordered pairs of its containing signatures have intersection size two.

In particular, writing s for the number of surplus indices and S for the distinct nonzero signatures, the sum of all signature sizes is exactly 2n+s.

## 2. A global Hamming-tree lower bound

Let Q be any tree on the distinct signatures {empty} union S, rooted at the empty signature. Each edge has Hamming length |B symmetric_difference A| for parent B and child A. Charge a baseline |A| to the edge of each nonempty child A. The baseline total is 2n+s. The discount from baseline on an edge is 2|A intersect B|-|B|. It can be positive only when the intersection has size two, and then the discount is 1 if B is a triple and 2 if B is a pair.

Let D be the forest consisting precisely of these discount edges. All its edges have a two-index intersection (all nonempty signatures have size two or three; a pair has no distinct partner with two-index intersection except a triple containing it). By (ii), any pair-signature vertex has degree at most one in D. By (iii), only surplus indices are in any edge intersection. By (iv), each surplus index occurs in at most two such intersections. If an index occurs on two discount edges then those edges share an atom: there are only three signatures containing the index, and each edge uses two of them. In particular both edges belong to the same component of D.

Consider a component K of D having e>=1 edges. Denote by I(K) the indices appearing in its edge intersections. Each edge contributes two incidences and each index contributes at most two, so |I(K)|>=e. Different nontrivial components have disjoint I(K). The orientation inherited from Q is an arborescence on K (the vertex of K closest to the root of Q is unique, and every other vertex's parent within K is its parent in Q). Since each pair-signature vertex has degree at most one in K, an edge with a pair parent can occur only from the root of this arborescence. Consequently the sum of discounts of K is at most e, except possibly when its root is a pair, in which case it is e+1.

We show that in the latter case |I(K)|>=e+1. If not, equality in the incidence count forces every index in I(K) to appear in exactly two intersections. Let the root pair {u,v} have neighbour A={u,v,w}. The second incident edge for u must meet A, because the two edges containing u share a signature and the root pair is a leaf of K. By (ii), that second edge must use intersection {u,w}, not {u,v}. The same reasoning gives a third edge at A with intersection {v,w}. Thus u,v,w each occur on exactly two edges, and their incidences in K are exhausted. The other endpoints of the latter two edges are leaves of K: any additional edge there would have a two-index intersection and therefore contain at least one of the two indices already exhausted there. This uses that signatures have size at most three. Hence K is a three-edge star with centre A and leaves corresponding to its three pairs, with the original pair {u,v} one of those leaves.

Neither of the other leaves can be a pair. For example, if it is {u,w}, then u belongs to the three distinct signatures {u,v}, {u,w}, {u,v,w}. By (i) these exhaust its signatures. All neighbours of u in H are then v,w, contradicting minimum degree three. Similarly for {v,w}. Therefore the leaves are exactly {u,v}, B={u,w,x}, C={v,w,y}, for x,y outside {u,v,w}. We have x!=y, since otherwise the four vertices u,v,w,x form a clique (the three displayed triples A,B,C witness every edge), impossible above the quarter threshold. Moreover u's signatures are precisely the pair, A and B; v's are the pair, A and C; w's are A,B,C. All three are exhausted by (i).

Consider the crossing triangle with indices u,w,x (the signature B). Its projection contains empty (root), singleton u (the pair {u,v}), singleton w (C, since y!=x), pair {u,w} (A), and triple {u,w,x} (B). Since x has degree at least three, it has a neighbour z outside {u,w}. Some signature contains x,z. That signature cannot contain u or w because their three signatures have already been exhausted, none except B containing x. Thus the triangle projection also contains singleton x. These six mandatory patterns cannot be contained in any allowed support of a crossing triangle: a five-atom support is too small, and for a six-atom support the two omitted patterns would be pairs {u,x},{w,x}, which are not antipodal. Contradiction.

This proves |I(K)|>=e+1 when its root is a pair. Thus in every component the sum of its discounts is bounded by the number of its incident surplus indices. Summing over the disjoint I(K) gives total discount at most s. All other edges of Q have nonpositive discounts, so every such tree Q has Hamming cost at least (2n+s)-s=2n.

Every actual spanning tree T projects to a connected multigraph on the distinct global signatures. Internal atom edges have Hamming length zero; the sum of all Hamming lengths is sum_{A in F} c_T(A). Choose a spanning tree of the projection, whose cost cannot exceed that sum. The lower bound just proved shows sum_{A in F} c_T(A)>=2n for every T. Averaging contradicts the assumed upper bound n(2-epsilon)<2n. Therefore H has a vertex of degree at most two, in every nonempty induced subgraph. This proves 2-degeneracy.

## 3. Sharpness and the global bound

At epsilon=1/4 use the uniform distribution of the eight cyclic spanning paths on an eight-cycle (each obtained by deleting one distinct cycle edge). The four unoriented half-arc splits of length four all cross pairwise. Orient them away from a fixed root: their shores all have size four, hence form an inclusion-antichain. Each has two boundary edges in the cycle, so its expected spanning-path load is 7/4. The crossing graph is K4, showing both degeneracy and three-colourability fail at equality. Taking separate edge copies realizes eight edge-disjoint spanning trees of a multigraph. This also shows that the sharp degeneracy threshold cannot be improved without further hypotheses.

For 1/4 < epsilon < 1/3, retain the previous strict-quarter neighbourhood result and its joined predecessor-line argument. Every maximal-container antichain in a BFS level now needs only three colours rather than four. The remaining factors of the 720-colour proof are unchanged (two BFS parity palettes, two independent predecessor classes, 15 support colours and three branch-chain colours). Thus the arbitrary-family bound is 2*3*2*15*3=540. The triangle-free bound remains 18; the exact arbitrary-family value below 1/3 is open. The antichain result does not by itself settle that value because it does not colour different nested shores compatibly.

## Evidence and status

The only finite step is the local signature table. The standard-library checker uses integer Kruskal, verifies all 24 supports and the 15 exclusions, and checks all four centre-incidence consequences. The global forest argument is analytic. Local execution:

    edge+isolated: 4 signature supports; 1 excluded; 3 retained
    P3: 8 signature supports; 4 excluded; 4 retained
    2K2: 1 signature supports; 0 excluded; 1 retained
    P4: 3 signature supports; 2 excluded; 1 retained
    C4: 8 signature supports; 8 excluded; 0 retained
    PASS: all 24 supports accounted for, 15 exact exclusions, 9 retained; incidence lemmas checked

No additional original open problem is claimed solved, and the original source/priority gate remains unchanged.
