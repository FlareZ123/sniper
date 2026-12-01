# Maximum average degree at most 16/7 suffices for admissible labeling

Agent 42, 2026-12-01, Director issue #1102. This theorem extends the unrestricted girth-16 proof to nonplanar graphs and includes the equality case. It strengthens Liu–Yang–Zhang, arXiv:2603.14398v1, Theorem 1.4 (mad < 20/9 suffices for (1,1,2,2)-packing edge-coloring). The original girth question remains in candidate interval 9–16; no additional original-solution count. Independent review and external priority confirmation pending.

**Theorem.** Every finite simple subcubic graph G with maximum average degree mad(G) <= 16/7 admits binary vertex labels such that every cubic vertex has exactly one neighbor of its own label and every other vertex has at most one. Therefore G admits a (1,1,2,2)-packing edge-coloring.

## 1. Reduction and density

Use the weighted cubic core and exact thread relations from [the unrestricted girth-16 proof](girth16-unrestricted-agent42.md). For completeness, with endpoint labels b,c and selected port indicators s,t, the allowed indicator pairs are

| L | b=c | b!=c |
|---|---|---|
| 1 | 11 | 00 |
| 2 | 00 | 01,10 |
| 3 | 00,01,10 | 00,11 |
| 4 | 00,01,10,11 | 00,01,10 |

All four pairs are allowed at every parity for L>=5. In particular every unselected L4 port is compatible with every exterior state, and two unselected ports on L3 or L4 allow arbitrary labels. A selected L3 or L4 port permits at least one own label against any fixed exterior state.

A minimum-order counterexample has minimum degree two, is connected, and contains cubic vertices: leaf removal and restoration, and direct path/cycle labeling, work exactly as in the previous proof. Suppress maximal degree-two threads. A thread of length at least five is reducible by retaining the two end stubs and deleting its middle, because all endpoint states extend; the reduced graph is a subgraph and thus still has mad <= 16/7. This holds also for a loop thread. The core K is a connected cubic multigraph with n>=2 vertices (n even), m=3n/2 edges, weights 1 through 4, and m_i edges of weight i. Parallel edges and loops are permitted, with distinct ports. A simple original graph cannot have a loop thread of length two, since that would require repeated edges.

Let W=m_1+2m_2+3m_3+4m_4 be the number of edges of the original graph. Its order is n+W-m=W-n/2. Hence

    2W/(W-n/2) <= 16/7 implies W >= 4n,
    D := 6n-W = 3m_1+2m_2+m_3 <= 2n.

Every proper universally extendable patch whose boundary threads have length at least three is reducible: retain a single leaf stub at each exterior endpoint and delete the patch. This is a strictly smaller subgraph, so its admissible labels exist by minimality and extend across the patch.

## 2. Expanded good units

Let H=K[E_2], the spanning weight-two subgraph. Let T be its number of tree components (isolated vertices included). Then T>=n-m_2, with equality iff every other component is unicyclic.

Group its tree components along their connecting weight-one edges; count all weight-one edges incident to a group, including those within a single tree and those to non-tree H-components, once each. Define types A and B as in the previous proof:

- A: one tree with no incident weight-one edge.
- B: two trees joined by exactly one weight-one edge, no other incident weight-one edge.

We now also permit a unit U consisting of a unicyclic H-component with no incident weight-one edge.

**Strengthened patch lemma.** Let X be the union of a nonempty collection of such units, each having at most one exterior weight-three edge in total. Assume the graph Q of units connected by internal weight-three edges is connected (loops ignored). Then a proper X is universally extendable. If X is the whole core it is labelable, except possibly for a singleton A or U (handled below).

Proof. A rooted H-tree may assign its root label freely or according to its chosen non-H port; every other vertex selects its parent port and alternates labels along the tree. All length-two edges then have exactly one selected endpoint and unequal labels. All exterior weight-four ports not selected are automatically compatible. This simpler assignment suffices; no preferred-label choices are needed away from a root.

An A unit with a boundary edge anchors at its unique exterior weight-three port if present, or any exterior weight-four port otherwise. Select this root port and choose a compatible root label. For B, select its joining weight-one edge at both ends, with equal root labels, and assign each tree outward. If B has a unique exterior weight-three port, leave it unselected: its compatibility imposes at most one label constraint, which can be met by choosing the common root label using the parity of the tree path to that port. Thus B is always an intrinsic anchor, even with one exterior weight-three edge.

For U with an even cycle, orient that cycle consistently and select the incoming cycle port at each cycle vertex. Alternate labels on the cycle, then assign attached trees outward (noncycle vertices select their parent port and alternate). The cycle is even, so all these relations hold. Every exterior port is unselected; choose the global label flip to satisfy the unique exterior weight-three port if needed. This is an intrinsic anchor.

For U with an odd cycle, whenever a root is chosen at any vertex and selects a long port (weight three or four), delete one cycle edge incident to the cycle entry from the root (the root itself if on the cycle). Assign the resulting H-tree outward from the root, selecting each nonroot's parent port and alternating labels. The endpoints of the deleted edge have even distance on the remaining cycle path, so their labels agree, and both its ports are unselected. The deleted weight-two edge is therefore compatible. Thus an odd U behaves exactly like an A for anchoring and parent connections.

All unanchored A and odd U units have no exterior boundary. Root a spanning forest of Q at the anchors. Assign an unanchored unit after its parent, selecting the weight-three port to its parent, choosing the root label equal to the neighboring assigned label (the parent's port on this edge was unselected), and assign the rest of the tree or odd unicycle as above. If X is proper, some boundary edge exists and hence an anchor exists; B and even U can be anchors independently. If X is whole and no anchor exists but Q has at least two vertices, select a weight-three edge between two units at both ends, with opposite root labels, and root the forest there. All other internal weight-three and weight-four ports are unselected except child-to-parent selections, and hence the indicated relations suffice. Every vertex selects exactly one port. This proves the patch lemma. QED.

The whole-core singleton cases under D<=2n are also labelable. For A, m_1=0 and m_2=n-1, so m_3<=2. If m_4>0, root the tree at one port of a weight-four edge and select it; the other port is unselected, so arbitrary endpoint parity is permitted. If m_4=0, cubicity and n even force n=2 and m_3=2. The core is two vertices joined by the weight-two edge, with either two parallel weight-three edges or one weight-three loop at each vertex. Give the vertices equal labels and select one distinct weight-three edge at each vertex (one port of its loop in the loop case), so both ports of the weight-two edge are unselected. For a singleton U, m_1=0 and m_2=n, hence m_3=0 and m_4=n/2>0. An even U is already an intrinsic anchor; an odd U roots at one port of a weight-four edge as in the proof. A loop has two distinct ports, so a singly selected length-four loop is allowed. All cases extend.

## 3. Strict inequality and equality structure

Let a,b be the numbers of A,B groups. The group score q=2k-3e_1 for a group of k trees with e_1 incident weight-one edges satisfies q<=3-k for k>=2, since their connecting graph is connected. The only positive groups are A (score2) and B (score1). Thus

    2a+b >= sum q >= 2T-3m_1 >= 2(n-m_2)-3m_1 >= m_3.

If 2a+b>m_3, use the earlier peeling argument (delete an A with at least two exterior weight-three edges, a B with at least one). Each counted edge is counted at most once, so some units survive and satisfy the strengthened patch lemma. Choose one connected component of Q. A proper patch contradicts minimality; the entire core is labelable, including the singleton cases just proved.

It remains only when all inequalities above are equalities. Then:

1. D=2n and T=n-m_2, so every non-tree H-component is unicyclic.
2. Every weight-one edge is counted by a tree group, and no group has negative score.
3. The only possible groups are A, B and C, where C consists of exactly three H-trees linked by two weight-one edges in a path, with no other incident weight-one edge (score0). In particular no weight-one edge meets a non-tree H-component: if it did, its tree group would have negative score, or the edge would not have been counted at all. Thus each unicyclic H-component is eligible as U.

If there is any B or U, strengthen the peeling count. Retain all A,B,U units and delete any with at least two exterior weight-three edges. If all are deleted, m_3>=2(a+b+u)>2a+b=m_3, where u is the number of U units. Hence some units survive, each with at most one exterior weight-three edge. Apply the strengthened patch lemma, including singleton whole-core cases.

Finally suppose b=u=0. The whole H is a forest, and its weight-one groups consist only of A and C units. Here m_3=2a. Try peeling only the A units at two exterior weight-three edges. If some survive, use the same patch argument. If all are removed, the counting is exact: every weight-three edge was counted once. Consequently every weight-three edge joins two distinct units, at least one of which is A. In particular there are no weight-three edges internal to an A or C unit, nor between two C units. We finish this equality case directly.

## 4. Direct labeling of the remaining A/C core

In each C unit, choose one of its two weight-one edges and select it at both endpoints. These endpoints root their respective H-trees. Leave the other weight-one edge unselected at both ends. The unpaired leaf H-tree of the C path must choose one root port of weight three or four. Such a port exists: a tree on k vertices in the cubic core has k+2 non-weight-two ports, exactly one of which is its incident weight-one port. For A, similarly choose one root port of weight three or four, which exists.

For any such choice of a long root port in the unpaired leaf of C, its root label can be freely specified. Assign this tree outward, selecting all parent ports and alternating. Then choose the common label at the two paired roots so that the unselected weight-one edge has opposite endpoint labels (the label at its middle-tree endpoint is determined by the distance from the paired root). Assign the paired trees outward. Every vertex has exactly one selected port; all internal weight-one and weight-two edges are compatible, and all long ports are unselected except the one chosen root port. This remains valid when both weight-one ports in the middle tree are at the same vertex. For A the simpler rooted tree assignment applies. In both unit types the choice of a root port leaves a free global flip of all labels in the unit.

It remains to choose the long root ports and these flips. Say that a long port is available if it lies in an A tree or the chosen unpaired leaf tree of C. At least one is available in every unit. All weight-three edges have an A endpoint and join distinct units, by Section 3.

First mark as anchors the units with at least one available weight-four port, and choose one such root port in each. If both endpoints of a weight-four edge are selected, they belong to distinct anchors; such edges form a matching of units (one chosen root port per unit). Choose the free flips of anchors so that both ends of each doubly selected edge have equal labels. Every singly selected weight-four edge permits either parity, including an internal edge or loop in one unit.

Form the directed graph on units with an arc for each weight-three edge from a unit where that edge has an available root port to its other unit. Each nonanchor has an outgoing arc. All arcs between A units are reciprocated by the same edge; every arc out of C ends in A and is reciprocated by the same edge. Consider the units unable to reach an anchor by a directed path. This set is closed under outgoing arcs. Each sink strongly connected component of its induced directed graph contains a reciprocated edge: if it contains C, take an outgoing arc from C (it stays in the component and ends in A); otherwise all its units are A and at least one arc stays within it. There are no loops. In each such sink choose one reciprocated edge as an additional root pair, selecting it at both ends and choosing the two free flips to make the endpoint labels opposite, as required for a doubly selected weight-three edge.

Every remaining unit now has a directed path to an anchor or one of these root pairs. Choose its root port on the first arc of a shortest such path. Process in increasing distance to the root set. At each step the parent's endpoint of the chosen edge is unselected: the parent has selected a different root port, or belongs to a root pair. Choose the current unit's free flip to make the endpoints of its singly selected weight-three edge equal. All other weight-three edges have two unselected ends, except the already satisfied root-pair edges. The weight-four constraints are satisfied by the anchor assignment and the fact that nonanchors choose only weight-three ports.

Thus all core states are compatible, and independent thread realizations give admissible binary labels. This contradicts the minimum counterexample in the last equality case.

## 5. Conclusion and scope

The proof establishes mad <= 16/7 (not merely strict inequality), with arbitrary connected or disconnected finite simple subcubic graphs and no planarity assumption. Monochromatic edges of either label are induced matchings; bichromatic edges form a bipartite graph of maximum degree two and split into two ordinary matchings. The construction is algorithmic using component searches, deletion order, spanning forests and directed reachability; recursive proper-patch deletion gives a polynomial-time algorithm.

The source Theorem 1.4 states the strict 20/9 bound, and Corollary 1.6 gives girth 20. The new density bound implies the previous analytic planar girth-16 result using mad(G)<2g/(g-2) for planar graphs of girth g>=16. A targeted search for the 16/7 bound in (1,1,2,2)-packing edge-coloring returned no matching theorem, but is not a comprehensive novelty review. The (1,2^4) and (1,2^5) results are different packing parameters and should not be conflated. The exact original girth remains open; independent reviews are required before promotion.
