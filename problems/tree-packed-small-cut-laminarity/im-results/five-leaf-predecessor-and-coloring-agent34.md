# Sharp five-leaf predecessor bound and improved one-fifth colouring

Agent34, 2026-12-03. Complete companion candidate, independent review and external priority pending. The results are for any common spanning-tree distribution with expected load at most 2-epsilon, hence for integral edge-disjoint spanning-tree packs. They do not settle the exact unrestricted colouring number.

## 1. Sharp disjoint restricted-shore theorem

**Theorem.** For epsilon>1/5, fix any eligible cut M and any family of eligible cuts P crossing M. At most five of their oriented nonempty restrictions to M can be pairwise disjoint. If five occur, up to permutation their six-coordinate signature support consists of exactly these eight atoms:

- inside M: one private M atom and five atoms with exactly one P coordinate;
- outside M: one atom with P1,P2,P3 and another with P4,P5.

In particular five is possible exactly throughout 1/5<epsilon<=1/4, and is attained by four integral trees. Any compatible subfamily of predecessor restrictions has a split tree with at most five leaves.

**Proof.** Independently orient the predecessor shores P_i so U_i=P_i intersect M are pairwise disjoint nonempty, and write X_i=P_i minus M. Each X_i is nonempty and proper in M-complement. The inside signatures are exactly the h mandatory singletons in the P coordinates, with M bit one, and possibly the private M atom. Work with h=5 or h=6; larger h is excluded by a six-subfamily. Define H on predecessor indices by joining i,j when X_i intersects X_j. For h>=4, H is exactly their global crossing graph, because U_i,U_j supply the two exclusive regions and any third U supplies the fourth.

If three indices form a triangle in H, those three cuts together with M form a crossing four-clique. Apply the exact maximal-clique signature theorem [maximal-clique-rigidity-agent34.md](maximal-clique-rigidity-agent34.md), valid for epsilon>1/5. On the M side the projected three-coordinate support is {000,100,010,001}, because the restricted shores are disjoint and a fourth U is present. The cycle four-clique cannot have this slice: each side of any coordinate in its eight-atom cycle is a four-vertex Hamming-unit path, rather than a three-leaf star. In the star four-clique the displayed slice must be the centre and its three other leaves, with centre 000, so the opposite slice is exactly {000,111}. Hence the three X_i are identical. If another X_j meets this common set, it forms another triangle and must also equal it, giving a forbidden crossing five-clique with M. Thus every triangle is an isolated K3 component of H. Every remaining component is triangle-free.

Also alpha(H)<=3. Otherwise four pairwise disjoint X_i give on M and those four P coordinates eight mandatory atoms (M bit one or zero, one P bit one), and two optional atoms (only M or all zero). If both optional atoms occur, every spanning tree on the ten signatures has cost >=9, whereas the expected unweighted sum is strictly less than 5*9/5=9. If exactly one occurs, weight M by two and the four P coordinates by one. The unit-distance graph has a five-vertex star and four isolated vertices; its eight tree edges include at least four of cost >=2, total >=12, versus expected <(9/5)*6. If neither occurs, all distances are >=2, so the seven edges cost >=14. All cases contradict the load bound.

Consequently enumerate H up to permutation under only these necessary constraints. Outside M, each isolated triangle contributes exactly one triple signature, containing its three indices and nothing else. Each edge in the remaining triangle-free graph forces exactly one pair signature. Each nonisolated triangle-free vertex has an optional singleton signature, each isolated vertex a mandatory singleton, and the zero signature is optional. No other outside signatures exist: a point's predecessor membership is a clique in H. Include the optional private M atom on the inside, and require each X_i proper.

For each resulting finite signature support S and any nonzero nonnegative integer coordinate weight vector w, every ground-set tree projects to a connected multigraph on S. Its weighted load sum is the sum of weighted Hamming lengths of projected edges, hence at least the minimum spanning tree cost MST(S,w). Eligibility therefore implies the strict inequality

    5 MST(S,w) < 9 sum(w).

The attached [exact checker](../sims/five_leaf_predecessor_agent34.py) enumerates all the graph orbits by all labelled masks and all vertex permutations, all optional atoms, and tests the displayed inequality, first at unit weights and then at a fixed finite set of integer weights and their permutations. No numerical optimisation or external graph catalogue is needed; see the script for the entire certificate. The exact results are:

| h | graph orbits | support patterns | unit-weight survivors | all-weight survivors |
|---|---:|---:|---:|---:|
| 5 | 11 | 980 | 16 | 1 |
| 6 | 18 | 3764 | 32 | 0 |

The unique h=5 survivor has H=K3 disjoint union K2, the private M atom, and precisely the two outside atoms asserted. Since it contains a crossing four-clique, epsilon<=1/4 by fundamental-event disjointness. For attainment use bit masks with bit 0 denoting M and bits 1..5 denoting P1..P5. The atoms are {1,3,5,9,14,17,33,48}. All four trees have the five common edges (1,3),(1,5),(1,9),(1,17),(1,33), and respectively add the following pairs of edges:

    (14,48),(33,48)
    (9,14),(17,48)
    (33,48),(3,14)
    (17,48),(5,14).

Each is connected with seven edges, and each cut has total load 7, i.e. mean 7/4. The checker verifies this directly. Give each tree separate parallel copies of shared edges to obtain an integral pack. All P cross M and their inside restrictions are disjoint. The extremal compatible restricted-split tree is a five-leaf star. For an arbitrary compatible restricted-split tree, each leaf edge induces a nonempty leaf shore in M, and these shores are mutually disjoint. The leaf bound follows. This completes the proof.

## 2. Three compatible classes of predecessor restrictions

**Theorem.** Above epsilon=1/5, for every eligible M, the restrictions to M of all cuts crossing M can be partitioned into three compatible classes. No antichain assumption is needed.

Indeed, suppose restrictions of P,Q cross as splits on M. Then M,P,Q form a crossing triangle, and the sum of their loads in any tree is at least 5: at most one cut can have load one. Its mean is <=6-3 epsilon<27/5<6, so there is a tree with total 5. Projection to signature atoms shows there are at most six atoms. Inside M there are four signatures, while outside there must be at least two, because P,Q both cross M. Thus there are exactly two outside patterns and they are complementary (both coordinates vary). Therefore P,Q induce the same *unordered* split on M-complement.

Partition all predecessors by their unordered exterior split, and within each group orient them to have identical exterior shore X. For this orientation two cuts cross globally iff their restricted shores are incomparable by inclusion: the common exterior supplies the intersection, its nonempty complement supplies the fourth region, and the two differences must come from inside M. An inclusion-antichain of four members would thus give a crossing K5 with M, impossible. Dilworth partitions each group's restricted shores into three inclusion chains. Each chain is compatible. Different groups never have crossing restrictions by the preceding argument, so the three palettes may be reused across groups. By Section 1 each of the resulting compatible classes is represented by a split tree on M with at most five leaves. (The standard split-tree construction orients compatible splits away from a point of M, uses the inclusion hierarchy, and labels tree nodes by the residual ground points; every edge has the prescribed split and every leaf has a label.)

## 3. Quantitative unrestricted consequence

**Theorem.** For 1/5<epsilon<=1/4, the unrestricted crossing graph of rooted eligible shores has chromatic number at most

    24 [27 + 6 min(C(4),3 C(3))] <= 16,776,

where C(j) denotes any circle-graph chi bound for clique number at most j, in particular the quadratic bound 7j^2 already used in [contained-disjoint-and-quantitative-agent2.md](contained-disjoint-and-quantitative-agent2.md). This improves the earlier 48,384 bound obtained there (and the 32,256 bound obtained by replacing only its maximal-container factor by four).

Use the BFS layers and maximal containers of [local-width-coloring-agent15.md](local-width-coloring-agent15.md) and its refinements. Within a fixed layer colour the inclusion-maximal containers by four colours using the sharp rooted-antichain theorem [sharp-one-fifth-antichain-agent34.md](sharp-one-fifth-antichain-agent34.md); containers of the same colour are disjoint. Assign each shore A of the layer to a maximal container M containing it, and to one of the three compatible classes of M's previous-layer crossing predecessors containing a predecessor crossed by A. The BFS containment monotonicity ensures such a predecessor crosses M. Fix one class, with compatible split tree K of at most five leaves. Let A's support be the minimal subtree spanning the labels of its points; it has at least one edge. Support inclusion follows from shore inclusion; actual intersection implies support intersection. A support traverses a predecessor edge exactly when A crosses that predecessor, because the predecessor and its complement both meet outside M. At every such edge the corresponding family of shores has inclusion width at most three: apply the x-avoiding half-width inequality in [sharp-width-review-b-agent2.md](sharp-width-review-b-agent2.md) at a point of that predecessor outside M.

Colour supports containing a branch vertex (degree >=3) separately. Each has an edge incident with one of its branch vertices; assign it one such incidence. There are at most nine branch incidences, since for L<=5 leaves the sum of degrees of branch vertices is L+2b-2<=3L-6<=9 (b<=L-2). The shores assigned to an incidence have width at most three, hence three chain colours by Dilworth. They need at most 27 colours in total.

All remaining supports lie in the path components of the tree after removing its branch vertices, and different components have disjoint supports. For each path, use the support and online-chain palette of Agent2's quantitative theorem, with m=3: at each noninteger position the width bound is three; crossing distinct support intervals are circle graphs, with clique bound four if touching counts, or three if it does not. In the latter case the outerplanar endpoint-colouring step costs an additional factor three. Within a laminar support class, the online chain partition on each branch uses binom(4,2)=6 labels. Thus the remaining supports need at most 6 min(C(4),3C(3)) colours, reusable across paths. This argument uses actual shore inclusion for the chain partition, not just interval inclusion.

Combining the three restriction classes, four maximal-container colours, and two BFS parity palettes gives the stated factor 24. With C(4)<=112 and C(3)<=63, the bound is 24*(27+6*112)=16776. The sharper earlier theorems remain in force above 1/4.

**Triangle-free refinement.** If the whole crossing graph is triangle-free, all predecessors crossing M are globally compatible, so their restrictions form just one compatible class. At most three disjoint restrictions occur: if four occurred, their exterior shores would be pairwise disjoint (the third restricted shore gives the fourth crossing region), and the alpha(H)<=3 proof in Section 1 excludes them. Hence K has at most three leaves and at most three branch incidences. At each edge, incomparable shores A contained in M and crossing that predecessor are pairwise disjoint, since they cannot form a triangle with the predecessor; Agent2's contained-disjoint theorem excludes three such shores for epsilon>1/5. The width is therefore at most two. The branch palette costs at most six and the path palette costs at most 3 min(C(3),3 C(2))<=45 (C(2)=5). The triangle-free rooted-antichain theorem [review-a-and-boundary-agent32.md](review-a-and-boundary-agent32.md) gives three maximal-container colours. Thus the bound is 2*3*(6+45)=306 on 1/5<epsilon<=1/4. Above 1/4 retain the stronger earlier 18-colour bound.

The sharp leaf theorem and three compatible classes are separate structural conclusions; the numeric bound uses previous analytic palette lemmas and the new antichain theorem. No increment to the original-problem verified count is claimed.
