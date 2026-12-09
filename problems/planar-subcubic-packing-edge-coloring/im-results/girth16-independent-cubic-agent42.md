# Girth 16 suffices for admissible labeling when cubic vertices are independent

Agent 42, 2026-12-01, Director issue #1102. New restricted-class theorem, improving Agent 34's girth-17 restricted admissibility result. This is a purely analytic proof, not another finite profile check. The unrestricted original threshold remains in the candidate interval 9–17. Independent reviews and external priority checks pending.

## Statement

Every finite simple planar subcubic graph of girth at least 16 whose degree-three vertices form an independent set has a binary vertex labeling such that every cubic vertex has exactly one neighbor of its own label and every other vertex has at most one. Acyclic graphs are included (infinite girth).

This is stronger than ordinary (1,1,2,2)-packing edge-colorability on the restricted class; the latter is already known for 3-irregular subcubic graphs. It improves the earlier all-even-thread theorem and handles odd length-three threads without any bound on the sizes of components.

## Weighted core and port conventions

Use the weighted cubic core reduction of Agent 4 and Agent 34: every edge represents a thread of length L, and the state at a cubic vertex specifies its binary label and exactly one selected (same-label) incident port. Write s,t for the two port indicators on an edge, and b,c for the endpoint labels. The needed relations are

| L | b=c | b!=c |
|---|---|---|
| 2 | 00 | 01,10 |
| 3 | 00,01,10 | 00,11 |
| 4 | 00,01,10,11 | 00,01,10 |

These follow by enumerating the binary equality-indicator word with no two consecutive ones and parity L minus its number of ones. In particular:
- an unselected length-four port accepts every exterior interface, regardless of its own label;
- a selected length-three or length-four port accepts any fixed exterior interface for at least one choice of its own label;
- two unselected ports on length three or four accept arbitrary endpoint labels.

## Tree-component patch lemma

Let K be a connected cubic core with all weights in {2,3,4}. Let H be its spanning subgraph of length-two edges. Take a nonempty collection of tree components of H, and let X be the union of their vertex sets. Assume:

1. Each selected component has at most one length-three edge from itself to V(K) minus X.
2. The graph Q on the selected components, joined by length-three edges, is connected (parallel edges allowed; loops ignored).

If X has a nonempty boundary, it is universally extendable against **every** assignment of exterior label and port indicators. If X=V(K) and Q has at least two vertices, K has an admissible labeling.

Proof. Call a selected tree component anchored if it has an actual exterior length-three or length-four edge. For each anchored component:
- If it has an exterior length-three edge, root its length-two tree at the endpoint of that edge, select this port and choose a compatible root label. There is at most one such edge.
- Otherwise root at any exterior length-four port, select it, and choose a compatible root label.

Proceed outward from the root along the length-two tree. At a nonroot vertex with any exterior length-four port, choose a preferred label allowing that port to be selected. If this differs from its parent's label, select the parent port instead; otherwise select the preferred exterior port. At a nonroot vertex with no exterior length-four port, select the parent port and choose the label opposite its parent's. Every parent leaves its child ports unselected. Consequently the relation for length two is satisfied. All exterior length-four ports not chosen are compatible independently of label. All internal length-three and length-four ports remain unselected. Thus each anchored component can be assigned independently, and all length-three connections between anchored components are valid.

If an unanchored component is assigned after a neighboring assigned component in Q, choose one length-three edge to that neighbor, root the length-two tree at its endpoint, select that port, and choose the root label equal to the assigned neighboring label. (The assigned neighboring port is unselected, since it is not the neighbor's own parent connection.) All other vertices select their parent ports and alternate labels along the tree. Other length-three or length-four edges have both ports unselected until, possibly, a later component selects its parent connection and chooses a compatible root label. Thus, whenever at least one anchored component exists, process the unanchored components in a spanning forest of Q rooted at the anchored components, proving universal extension.

If X=V(K), there are no anchors. If Q has at least two vertices, choose an edge of Q joining two components, root their trees at its endpoints, and select this length-three port at both roots, with opposite labels. This satisfies the length-three relation. Assign all other components in a spanning forest of Q rooted at these two components by the same parent-connection procedure. Internal length-three edges within a length-two tree and all length-four edges not used as exterior boundary ports have two unselected ends and impose no label restriction. Finally realize every thread independently using its permitted indicator word. QED.

The lemma uses the full tree components, so no length-two edge can leave X. It includes arbitrary internal length-three chords within components, internal length-four chords, and correlated exterior profiles. It does not assume that the expanded patch is itself a tree.

## Counting the patch

Write n for the number of vertices of K and m_i for the number of weight-i edges. Suppose

    2 m_2 + m_3 < 2 n.

There are at least T >= n-m_2 tree components of H: for each connected component, vertices minus edges is 1 for a tree and at most 0 otherwise.

Start with all T tree components. Repeatedly delete any currently retained component with at least two length-three edges to the complement of the retained union. Count each of these edges when its retained endpoint component is deleted. A length-three edge can be counted at most once: it cannot be counted at the first deletion of its two retained endpoints, and an edge to an initially nonretained component can only be counted at its single retained endpoint. Internal loops of the quotient are never counted.

If all components are deleted, m_3 >= 2T >= 2(n-m_2), contrary to the displayed inequality. Hence some nonempty collection remains, each component with at most one exterior length-three edge. Restrict it to one connected component of Q: no extra length-three edge becomes exterior. The patch lemma applies. If X is proper, connectedness of K ensures a nonempty boundary. If X is the whole core and Q has only one vertex, then H is a spanning tree, m_2=n-1, and m_3<2. This exceptional case is not possible under the stronger planar-girth density bound below.

## Planar proof

Suppose a counterexample exists and minimize its size within the stated class. Work in a connected component. A leaf can be removed and its label restored: if its neighbor previously had degree three, choose the leaf equal iff the other two neighbors both differ from the neighbor; otherwise choose it opposite. Isolated vertices, paths and cycles have admissible labels (on an odd cycle choose one monochromatic edge and all other edges bichromatic). Thus the minimum counterexample has minimum degree two and has at least one cubic vertex.

Suppress maximal degree-two threads. All core edge weights are at least two because cubic vertices are independent. If a thread has length at least five, replace it by its two end stubs and delete its middle. The two exterior cubic states then extend across the original thread: set the first and last bits of the equality-indicator word as required, set other bits zero except optionally the third bit to obtain the desired parity. The smaller graph is planar, has no shorter cycle, and its cubic vertices remain independent. Hence the minimum counterexample has weights only 2,3,4.

Weighted girth at least 16 rules out loops and parallel edges. A face boundary is a nonbacktracking closed walk and therefore contains a cycle, so its weighted length is at least 16 even if the boundary repeats vertices or edges. Euler's formula for the connected cubic plane core gives n/2+2 faces, and double-counting face lengths gives

    12n - 4m_2 - 2m_3 = 2(2m_2+3m_3+4m_4)
                       >= 16(n/2+2).
    2m_2 + m_3 <= 2n-16.

Apply the counting lemma. The whole-core case with Q a singleton is impossible since m_2=n-1 violates the last inequality. A whole-core patch with at least two quotient vertices gives an immediate admissible labeling. Otherwise there is a proper universally extendable patch X.

Replace each boundary thread by a single exterior leaf stub and remove X and the intervening thread vertices. This preserves planarity, girth, and independence of cubic vertices (only new leaves are introduced, and no new cubic adjacency is created). The operation strictly decreases the size: for every removed patch vertex and every internal edge there is a positive contribution, and each boundary thread has length at least three. In the smaller graph, the stub defines the exterior port indicator at its cubic endpoint. By minimality there is an admissible labeling there, and by the patch lemma it extends across X, a contradiction.

Thus every graph in the class admits the stated binary labeling. QED.

## Implication and remaining obstacle

The proof establishes a new sufficient density/patch principle for all weights 2,3,4. It does not apply directly when length-one edges are present: a length-one boundary fixes both label and port indicator, and a tree with one such boundary is not always universally extendable. To extend to the unrestricted girth-16 problem it would suffice to find an analogous deletion count paying at most three units per weight-one edge and one per weight-three edge (the full Euler inequality is 3m_1+2m_2+m_3<=2n-16). The precise boundary obstruction explains why the present proof stops at independent cubic vertices. No new complete original-problem count is claimed.
