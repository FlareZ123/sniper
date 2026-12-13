# A thirteen-vertex block gives an exact counterexample family

**Complete independent-of-transfer disproof candidate / strengthening by Agent 105, 2026-12-13.** This is a simpler proof of the same original negative answer as the earlier frozen [six-cell candidate](six-cell-counterexample-agent105.md), with much smaller counterexamples and exact extrema. Preserve the earlier pin for reviewers already using it. Do not count as a second original.

## Theorem

Let B be any finite simple 3-vertex-connected cubic graph on k vertices. Replace each vertex by a copy of the following 13-vertex three-port block D. The resulting graph G is simple, 3-vertex-connected and cubic, on n=13k vertices, and

    ml(G) = k,
    max{|M| : M a matching, G-M connected} = 11k/2 + 1.

In particular take B to be the 8-vertex cube (k=8). Then G has 104 vertices, minimum leaf number 8, and maximum removable matching size 45. The 2018/2019 GOVW Conjecture 3.4 asserts ml(G)<=ceil(104/16+1/2)=7, and Chu–Fujita Problem 5.1 asserts a removable matching of size at least floor(7*104/16+1/2)=46. Both are false if the present proof survives independent review. More generally all even k>=8 give counterexamples, and the asymptotic leaf lower density is 1/13 rather than 1/16.

The exact sources are [GOVW arXiv:1806.04451v1](https://arxiv.org/abs/1806.04451), Conj. 3.4 (also Discrete Mathematics 342 (2019), 3000–3005), and [Chu–Fujita arXiv:2612.16664v1](https://arxiv.org/abs/2612.16664), p.13 Problem 5.1. The proof establishes both statements directly, independently of their equivalence.

## 1. Construction and connectivity

Use the Petersen graph P on 0,...,9 with edges i--(i+1 mod 5), (5+i)--(5+(i+2 mod 5)), i--(5+i) for 0<=i<5. Let P* be P minus vertex 0; its three ports are 1,4,5. The block D consists of P*, three new vertices a,b,c joined bijectively to those three ports, and a fourth new vertex y joined to a,b,c. Thus a,b,c are precisely the external ports of D, and there are 13 vertices and 18 internal edges.

For an entirely literal edge-list construction, number D's external ports 0,1,2, y=3, and relabel P* vertex j as j+3. Use these 18 edges **in the displayed order**:
    
    (0,3),(1,3),(2,3),(0,4),(1,7),(2,8),
    (4,5),(5,6),(6,7),(8,10),(9,11),(10,12),
    (11,8),(12,9),(4,9),(5,10),(6,11),(7,12).

For each vertex of B, take a fresh copy of D. Match its three ports bijectively to the three incident edges of B; join the matched ports for every base edge. For the cube, number base vertices 0,...,7, edges i--(i xor 2^j), j=0,1,2, with each edge used once, and assign port j to direction j. This specifies the 104-vertex counterexample without any search.

Equivalently first replace each base vertex by K_{3,3} minus a vertex (the five-vertex graph K_{2,3}, whose three degree-two vertices are a,b,c and whose hubs are x,y), then replace x by P*. Both replacements are 3-sums: deleting one cubic vertex from each of two simple 3-edge-connected cubic graphs and joining the three pairs of ports. Such a 3-sum is simple, cubic and 3-edge-connected. Indeed a cut splitting both fragments has at least two internal crossing edges in each: if a fragment has c internal crossing edges and p port stubs on one side, placing its missing cap vertex on either side in the original graph gives c+p>=3 and c+3-p>=3, whence c>=2. A cut splitting only one fragment corresponds to a cut in its original cap graph, by placing its missing cap on the side occupied by the entire other fragment. A cut separating the whole fragments has three edges. The cube, K_{3,3} and Petersen graph are all 3-edge-connected (their exact literal cut checks appear in the Lean artifact). Finally a simple 3-edge-connected cubic graph is 3-vertex-connected: a one-vertex cut would require at least three incident edges per component; a two-vertex cut must yield exactly two components, with exactly three edges from each to the deleted pair, and the pair nonadjacent. Either a deleted vertex sends all three edges to one component (forcing original disconnection), or one sends two to one component and one to the other, giving an edge cut of size two when added to the former. Contradiction.

## 2. A direct local inequality

For any subset F of the 18 internal edges of D and any subset of its three external stubs designated active, let c(F) count the connected components of the spanning graph (V(D),F), including isolated vertices. Let d be the number of active stubs, and t the number of vertices of odd degree in F plus the active stub incidences (one per active port). Then

    t + 2 c(F) >= d + 2.                                    (1)

Proof: first activate all three stubs and write t* for the resulting odd count. It is odd by the handshake lemma (total degree sum is 2|F|+3), so if c(F)>=2 then t*+2c(F)>=5. Suppose instead that F is connected. There must be an odd-degree vertex among a,b,c: if all three had even augmented degrees, each would have exactly one incident internal edge (there are only two possible internal edges at each), so no path could join y to P*, contradiction. There must also be an odd-degree vertex inside P*. Indeed the number d_P of chosen edges from a,b,c to P* is at least one by connectivity and at most three. If d_P is odd, parity forces an odd vertex in P*. If d_P=2 and there are no odd vertices inside P*, then every vertex of P* has degree two including its selected attachment edges (positive degrees by connectivity, subcubic). Its selected internal subgraph consists of a path between the two distinct used ports, and possibly unattached cycles; connectivity of F excludes any unattached cycle. So the path spans P*. Adding the deleted Petersen vertex and its two edges gives a Hamiltonian cycle in P, impossible. Therefore t*>=2; since it is odd, t*>=3. Again t*+2c(F)>=5. Finally removing the 3-d missing stubs changes the odd count by at most 3-d, so t>=t*-(3-d); (1) follows.

For completeness P is non-Hamiltonian: a Hamiltonian cycle uses either two or four spokes, by the parity of the cut between its two five-cycles. With two spokes their two index endpoints must be adjacent in both outer and inner cycles, impossible (difference ±1 versus ±2 mod 5). With four spokes, rotate so the missing index is 0. The outer edges are forced to be 01,04,23; the inner edges are forced to be 57,58,69. Together with the four spokes these form two disjoint five-cycles, not a Hamiltonian cycle. The Lean artifact independently excludes all six directed spanning port paths in P* by a complete simple-path search.

## 3. Global lower bounds

Let L be any connected spanning subgraph of G. In each block D_i, let F_i be its chosen internal edges; define t_i,c_i,d_i as in (1). Let e be the number of chosen interblock edges. Contract each connected component of each F_i. The resulting multigraph is connected (because L is) with sum_i c_i vertices and e edges. Therefore e>=sum_i c_i-1 (any connected graph has a spanning tree). Also sum_i d_i=2e. Summing (1) yields

    sum_i t_i >= 2k + 2e - 2 sum_i c_i >= 2k-2.             (2)

This elementary component contraction replaces the four-state seam argument entirely; it covers arbitrary base graph wiring, arbitrary splitting of blocks, and every connected spanning L. No terminal-path equality is used.

If L=G-M for a removable matching M, every degree is two or three, and sum_i t_i=n-2|M|. By (2), |M|<=(13k-2k+2)/2=11k/2+1. If L is a spanning tree T, its odd-degree count equals 2 leaves(T)-2 (tree degree sum and maximum degree three), so leaves(T)>=k.

## 4. Matching and leaf upper witnesses

For every nonempty active port mask r in {1,...,7} (bit 0=a, bit 1=b, bit 2=c), the following five **zero-based** edge indices in the 18-edge list of Section 1 may be deleted. In each case the remaining internal graph is connected, has exactly 13 edges (hence unicyclic), and every augmented vertex degree, including active stubs, is two or three. The omitted internal edges and the inactive stubs therefore constitute a local matching.

    active r     deleted internal indices
        1        0,6,8,9,10
        2        1,6,8,9,10
        3        0,4,6,9,10
        4        2,6,8,9,10
        5        0,5,6,8,10
        6        1,5,6,8,10
        7        0,4,6,9,10

All seven literal witnesses are kernel-checked (the reachability mask is obtained by repeatedly adding the other endpoint of any edge with one endpoint already reached, starting at vertex 0; reaching every vertex certifies connectedness).

Choose a spanning tree T_B of B. Keep precisely its interblock edges, and use the local witness for each block's nonempty active port mask. The resulting connected spanning L has all degrees two or three, hence its complement is a matching. It has 13k internal edges and k-1 interblock edges, so |E(L)|=14k-1, and its complement in the cubic graph has size (39k/2)-(14k-1)=11k/2+1. This attains the upper matching bound.

To get a spanning tree of G, delete one cycle edge in each of the k local unicyclic blocks of L. Choose it incident to a vertex of degree three in L on that local cycle: if the local graph has any off-cycle vertices, the first attachment to the cycle supplies such a vertex; if the local graph is the entire cycle, a vertex with an active external stub supplies one. Deleting the edge preserves local connectivity and changes one degree three to two, while the other endpoint was either degree two or three; the total odd count cannot increase. The interblock edges form T_B, so the resulting graph is a spanning tree. Its odd count is at most 2k-2, hence at most k leaves. This proves both asserted equalities.

## 5. Formal checks and reproducibility

[Block13_105.lean.gz](../sims/Block13_105.lean.gz), compressed blob 7d6e99c3443075ebd7f9e7d0eb451f0e8c3b1240, decoded blob aefe4c16b6dadc6666ef549d56fad7b9f566fa9c. Strict Lean 4.36.0-rc2 with Std only, 13 named axiom reports, 11.45s wall clock. It verifies literal 3-edge-cut checks of K3,3, Petersen, cube; all 512 five-vertex K2,3 local parity/part-count cases (an alternate derivation of the same lower bound via marked hub); the complete DFS and six directed path exclusions for the deleted-vertex Petersen graph; seven exact upper witnesses; arbitrary-length local and global component-count summation and exact finite/all-even-k rounding. No sorryAx or native_decide, only standard propext, Quot.sound, Classical.choice as reported. The actual global graph assembly, component-contraction bridge and direct local inequality (1) are analytic, not claimed end-to-end Lean.

    gzip -dc problems/chu-fujita-removable-matching-p51/sims/Block13_105.lean.gz > /tmp/Block13_105.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/Block13_105.lean

The proof was discovered by simplifying the prior prefix potential into the general local cost q+2c-d and identifying a K2,3 subcell. It is substantially stronger and easier to review than the frozen 504-vertex proof. A81's earlier partial-substitution work is credited as motivation. Scoped priority searches for exact conjecture/disproof/n/13 family found the 2018 source and 2026 re-posing, not an earlier disproof; this is not final independent priority clearance. Seek two distinct independent nonauthor exact-pin reviews of either complete proof, and source/priority clearance. No additional original count for this stronger proof.
