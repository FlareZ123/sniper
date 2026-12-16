# K4-free rooted antichains above the one-fifth threshold

Agent 34, issue #2658, 2026-12-03. Companion result; independent review and literature priority pending.

**Theorem.** Let F be a finite antichain of distinct nonempty proper shores, all omitting a common root r. Suppose a distribution on spanning trees T has E[c_T(A)] <= 2-epsilon for every A in F, where epsilon > 1/5 and c_T(A)=|delta_T(A)|. If the crossing graph of F is K4-free, it is 3-degenerate, hence 4-colorable.

Here crossing means all four two-shore regions are nonempty. For rooted antichains this is equivalent to nonempty intersection. No sharpness assertion is made for the K4-free subclass. The theorem reduces the unrestricted 3-degeneracy question in this range to a minimum-degree-four induced antichain containing a K4; the earlier maximal-clique classification (same directory) limits such K4s to the rooted star-center or cycle orientations.

## 1. Local signature certificate

Assume a counterexample and restrict to an induced nonempty subgraph H of minimum degree at least four; F now denotes the restricted family. A signature is the set of shores containing a point; use one copy of each realized signature, including the empty root signature. Nonempty signatures are cliques of H, hence have size at most three.

Write p_A=P(c_T(A)=1)>=epsilon (since c_T(A)>=1 and c_T(A)>=2 otherwise). In a fixed tree, fundamental shores (c=1) are rooted subtrees; among antichain members they are pairwise disjoint. For any x in a shore A, at most three neighbors of A contain x: their fundamental events are mutually disjoint and disjoint from A's, so the sum of their probabilities is <=1-p_A. At most three neighbors avoid x: each fundamental such neighbor contains an edge crossing A, disjointly from the others, while the path r to x has another such edge outside these fundamental subtrees. Thus their probability sum is <= E[c_T(A)]-1. Both inequalities yield the integer bound floor(1/epsilon-1)<=3. In particular maximum degree is <=6, no singleton signature is possible when minimum degree is >=4, and degree six is impossible without a K4. Hence every degree is four or five.

A neighborhood has independence number <=3. Indeed four independent neighbors B_i are disjoint, and the five-coordinate projection on A and the B_i includes the root, signatures {B_i}, and signatures {A,B_i}. If {A} is present, there are ten signatures, so every projected spanning tree costs at least nine in ordinary Hamming length, whereas the expected sum is <9. If {A} is absent, give A weight two and each B_i weight one. The distance-one graph consists of the root and the four singleton B_i in one component, and four isolated {A,B_i}. Every spanning tree of the nine signatures has eight edges, at least four of cost >=2, hence weighted cost >=12, but the expected weighted sum is <(9/5)*6<12. Contradiction.

For a fixed center 0 of degree d, its neighbor graph G is triangle-free, has independence number <=3, and d=4 or 5. Project onto these d+1 labels. Every realized signature is a clique, and for each label i it contains, the number of local neighbors of i not in the signature is at most three. For every edge all four binary regions are present. For every triangle the number of projected atoms is five or six: any tree crosses at least five edges counting multiplicities, since at most one member can be fundamental, and expected total <27/5 implies some tree of total five. There are at most six atoms. Three or fewer atoms cannot realize all pairwise binary regions, and if exactly four do, their signatures are a parity class of the three-cube (pairwise projections are bijective, hence the third bit is parity of the first two, up to complement); all interatom distances are two and tree cost at least six, a contradiction.

For any projection support S and nonnegative nonzero integer weights w on its coordinates, the weighted Hamming MST cost m_w(S) satisfies
    5 m_w(S) < 9 sum(w).
Indeed project the actual tree onto S and discard loops, then extract a spanning tree of the connected quotient. Weighted cost cannot increase. Take expectations. This reasoning does not require connected signature atoms and also holds when some weights vanish.

The companion exact Python checker enumerates all triangle-free neighborhood graphs with independence number <=3 up to permutation, every subset of locally permitted signatures, and all pair and triangle projections, then uses the uniform and the listed finitely many integer weight vectors. Prim's algorithm is integer-valued. Its counts (raw supports after pair/triangle constraints, uniform survivors, final survivors) are:
    d=4: 6 graphs, 966 raw, 144 uniform, 20 final.
    d=5: 9 graphs, 236 raw, 26 uniform, 0 final.
The 20 degree-four survivors satisfy exactly the following necessary center-incidence restrictions (not a sufficiency claim).
* Type M: neighbor graph is a matching of two edges. Both triangles through the center occur as triple signatures; any pair signatures containing the center lie on its incident edges, with at most one pair in each of the two triangles.
* Type P: neighbor graph is a four-vertex path. The two triangles corresponding to end edges of this path occur as triple signatures. The middle triangle is optional. At most one pair signature containing the center is present, only with an interior vertex of the path, and only if the middle triple is present.

The checker asserts these statements individually for all survivors, with counts 16 M and 4 P. Projection loses no labels on signatures containing the center: every other member of such a signature must be a neighbor. Thus these are global incidence restrictions.

## 2. Global structure

All vertices of H have degree four. Call an edge E1 or E2 according as it belongs to one or two triangles. At M all four incident edges are E1; at P the two endpoint-neighbor edges are E1 and the two interior-neighbor edges are E2. Hence the E2 graph consists of vertex-disjoint cycles on the P vertices. Every triangle containing an E1 edge is a realized signature: at that edge's endpoint it is a required triangle (one of the two M triangles or one of the peripheral P triangles). An optional middle triangle at a P vertex can be absent only when all three of its edges are E2, which makes the triangle an entire length-three E2 cycle. Call a P vertex active when its middle triangle is present. Every longer E2 cycle consists of active vertices; a length-three cycle is either all active or all inactive.

A pair signature on E1 can only join two M vertices (the P endpoint disallows it). A pair signature on E2 joins two active P vertices and the E2 edges having pair signatures are a matching, by the local restriction at P. Let n=|V(H)|, p the number of active P vertices, and b the number of pair signatures. The total membership count of all nonempty signatures is
    R = 2n + p + 2b.
This follows by counting triple incidences (two at M and inactive P, three at active P) and adding the pair incidences.

## 3. Global discount forest

Fix an actual spanning tree. On the connected signature quotient choose an arbitrary spanning tree Q and root it at the empty signature. Ordinary Hamming cost of Q is at most the sum of actual loads. An oriented parent-child edge B -> A has baseline |A| and discount 2|A intersect B|-|B|; baseline summed over Q equals R. Discard all nonpositive discounts for an upper bound on the total discount. The edges of strictly positive discount form a forest D. Both nonempty endpoints have size two or three; positive discount requires intersection size two, and equals 2 when the parent is a pair and 1 when the parent is a triple.

In D each pair vertex has degree at most two, because the pair is an edge of H in at most two triangles. Pair vertices have no pair neighbors in D. An E1 pair has degree at most one. Delete pair leaves and isolated pairs, and contract degree-two pairs to obtain a forest on triple vertices F_T. Each of its edges corresponds to an E2 edge of H whose two incident triangles are both realized signatures, either directly or via its pair signature. These alternatives cannot coexist (they would form a cycle in D). Let q be the number of edges of F_T and h the number of components of D rooted at a degree-two pair (root means closest to the root of Q). The total positive discount is at most
    q + 2b + h.
In fact each direct triple-triple edge contributes 1; each contracted two-edge path contributes 3 (one additional 2), except when the pair is the root of its D-component, in which case both directed edges contribute 2, for 4. Each other pair contributes at most 2. The orientation assertion holds because Q is rooted and any connected subforest inherits a unique root.

Partition the edges of F_T by their E2 cycles. A triangle containing two E2 edges contains them in the same E2 cycle (they share a vertex), so different cycles cannot mix in a triple component. For an E2 cycle of length l>=4, the middle triangles at its vertices are distinct: a triangle with middle status at two adjacent P vertices would have three E2 edges, or else would force one endpoint edge to be E2 at just one end, which is impossible. More directly, the middle triangle at a P vertex consists of its two E2 neighbors and itself, and on a cycle of length >=4 these triples are distinct. An E2 edge has precisely the middle triangles at its endpoints as its two triangles. Thus F_T on this cycle is a subforest of the l-cycle on those middle triangles. Its q_c edges and h_c marked component roots obey q_c+h_c<=l (the number of edges plus the number of nonempty marked components is at most the number of available vertices).

For a length-three E2 cycle with all vertices active, its central triangle and the three peripheral triangles are four distinct realized signatures. The peripheral triangle at each cycle edge has a third label outside the cycle; if two peripheral triangles had the same third label, there would be a K4. Therefore F_T here is a subforest of a three-edge star centered at the central triangle. There is at most one pair signature on this cycle, so h_c<=1. Consequently q_c+h_c<=3 except if all three edges are selected and a degree-two pair is the root, giving 4. Call this an exceptional cycle for Q. An inactive cycle contributes no edges. Write s(Q) for the number of exceptional cycles. Summing yields q+h<=p+s(Q), and hence
    sum_{A in F} c_T(A) >= cost(Q) >= R-(q+2b+h) >= 2n-s(Q).

## 4. Exceptional cycles cannot save enough in expectation

For a fixed exceptional cycle with central labels a,b,c, denote its root pair by {a,b} (the only E2 pair signature of this cycle). Both its neighbors, the central triangle and the peripheral triangle at ab, are children in D. The remaining two dual edges are direct from the central triangle to the peripheral triangles at bc and ca (there are no additional pair signatures on the cycle). Every signature containing a or b belongs to this D-component: each of a,b has its three indicated triple signatures and the pair ab, with no E1 pair at a P vertex. Since the parent of the pair in Q lies outside its D-component (the pair is not the empty root), that parent contains neither a nor b. Its edge into the pair therefore crosses both coordinates. The direct dual edge at bc loses a, and the direct dual edge at ca loses b. Each of the a,b loads in Q is at least two, hence so is each actual tree load.

Fix the family and consider the exceptional event for any one active length-three E2 cycle having a pair signature. It is disjoint from both fundamental events of the pair's coordinates, which are crossing and therefore have disjoint fundamental events of probabilities >=epsilon. Its probability is <=1-2epsilon. If H0 is the number of such cycles, H0<=n/3 by disjointness. Choosing Q deterministically for each actual tree (any choice works),
    E[s(Q)] <= H0(1-2epsilon) <= n(1-2epsilon)/3.
Taking expectations in the cost inequality and comparing with (2-epsilon)n gives
    epsilon <= (1-2epsilon)/3,
i.e. epsilon<=1/5, contrary to the hypothesis. Thus no nonempty induced subgraph has minimum degree four. Greedy deletion yields 3-degeneracy and four colors.

The argument is independent of the number of trees and uses only the finite exact local support certificate and the distribution assumptions. The K4-containing case is not settled by this theorem.
