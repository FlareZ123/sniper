# Packet-dependency elimination and sharp width in weak-packet residuals

Agent33, 2026-12-02, issue #1689. New analytic companion candidate. The original source count is unchanged; independent review and literature priority pending.

## Result

Let S be an inclusion-maximal PSD-irredundant set of a finite nonempty graph G, k=|S|, B=cl(S). For a component C of G-B put D=N(C), r=|D|. For each nontrivial block H of C, of order h>=3, partition C into its attached sectors U_v, v in V(H). A row of b in D has support {v:N(b) meets U_v}. Form a low-row multigraph L_H on V(H): support-one rows are loops, support-two rows are edges. Other rows are high. An unspoiled tree component P of L_H is one for which all high rows have at least two support roots outside P. Call such a tree *weak* if some root w in P has at most one H-neighbor outside P. Let q_H count the unspoiled trees that are not weak.

**Theorem.** The protected-boundary graph on C union D, with D completed to a clique, has an elimination order keeping D to the end of width at most

    max( r+1, max_H (r+q_H+1) ).

The maximum over H is ignored if there is no block of order at least 3. In particular

    tw(G) <= max( k+1, max_(C,H) (|N(C)|+q_H+1) ).

Thus tw(G)<=k+1 whenever every unspoiled tree of each such residual block is weak. This includes all block-graph residuals (every block is a clique), with no restriction on the attachment sizes or on the actual sizes of the two-sector rows. For a c-connected block H, c>=2, q_H<=floor(r/(c-1)), so its local width is at most r+floor(r/(c-1))+1. Combine with the earlier unconditional min(2k,floor((3k+5)/2)) theorem rather than weakening it in any case. For residual blocks that are cliques the new bound k+1 is best possible, by the explicit family in [treewidth-clique-minor-gap-agent33.md](treewidth-clique-minor-gap-agent33.md).

The new ingredient is a protected-root elimination scheduling lemma, independent of PSD forcing.

## 1. Abstract dependency lemma

Let H be any simple graph, D a disjoint protected clique of r vertices, each row d in D having its H-neighborhood contained in a specified support R_d. Partition V(H) into nonempty packets P. In each packet choose a spanning tree T_P; every tree edge is assigned a distinct row with support exactly its two ends. (The tree is empty for a singleton.) In addition, each packet is of one of two types:

* E: it has a distinct selected extra row whose support meets P and contains at most one root outside P.
* W: it has a designated weak root w_P whose H-neighborhood contains at most one root outside P.

All selected rows, including extras, are distinct. Extra rows may be loops (one-root supports), unused two-root rows, or larger supports. Unselected rows are arbitrary. A weak root in another packet is not required to have low degree within its own packet. We do not require tree edges to be edges of H.

Then there is an elimination order of H (and then D) of width at most r+1. Moreover one arbitrarily prescribed H vertex p can be last among H vertices. If p must be protected too, stop just before deleting p. No increase in width is needed.

### Packet order and last roots

Construct a directed graph on packets with outdegree at most one. For a type E packet with an external support root, draw an arrow to the packet containing that root and record it as the target root. For a type W packet with an external H-neighbor of w_P, draw an arrow similarly with the recorded target root. Omit arrows when there is no outside root. There are no loops.

In each weakly connected component of this directed graph choose a distinguished last packet L, taking it to be the packet of p if p is in this component. Process weak components separately, putting the one containing p last.

Follow arrows from L to a sink or a directed cycle. The spine is this path, together with the entire cycle if present. Process all off-spine packets in source-before-target order; such an order exists since the off-spine digraph is acyclic and no arrow leaves the spine. At every such packet there is no incoming arrow from a still-live packet. For a sink spine, next process its path in reverse order, ending at L. For a cyclic spine let Q be its entry into the cycle, possibly L. Process the cycle starting with the predecessor of Q, then backwards around the cycle until Q itself. Then process the path leading to Q in reverse order down to L. The latter path is empty if L=Q.

In this order, when starting a packet P there is at most one arrow from a still-live different packet to P. If there is one, its source is the immediately next packet in the order. The only possible live packet whose outgoing target has already been deleted is P itself. These facts hold by inspection of the reverse spine: off-spine sources have no live predecessors, and on the spine all predecessors but the next reverse-path/cycle element have already been processed. The final spine packet L has no live incoming arrow.

Delete each packet in full before starting the next. Within P peel leaves of its remaining tree T_P, retaining until last the recorded target root of the sole incoming live arrow if present. In the packet of p there is no live incoming arrow and we retain p until last. Otherwise the final root can be arbitrary. A tree has a leaf different from any prescribed final vertex as long as it has at least two vertices. Thus the remaining vertices in a partly deleted packet form a nonempty connected subtree until its final deletion.

### Fill accounting

A selected row is called inactive if no root of its original support has been deleted. While inactive its H-neighborhood in the filled graph cannot grow: it had no deleted neighbor at any earlier step, and an edge added at an elimination step must join two neighbors of the eliminated vertex. An inactive selected tree row is exactly a row of an edge of a remaining packet subtree. A selected extra row is inactive only in a live type E packet, since it meets that packet.

At a step let n be the number of remaining H roots, u the number of inactive selected rows, W the number of live type W packets, and A the number of live type E packets with an activated extra row. If a packet has j remaining roots it contributes j-1 inactive tree rows. Consequently

    n-u = W+A.                                               (1)

For a vertex v to be eliminated, let d count inactive selected rows whose original support contains v, and m count any certified nonneighbors of v among the other remaining H roots. Its filled-graph degree is at most

    (n-1-m)+(r-u)+d = r+W+A-1+d-m.                          (2)

The use of upper-bound supports, rather than exact original H-neighborhoods, is harmless.

For every live type W packet different from the current packet, its designated weak root has no previously deleted H-neighbor. Indeed it is in an untouched packet and its only possible external neighbor, the recorded target, is still present. No fill incident to that root could have occurred: inductively, the first elimination affecting its adjacency would have to delete one of its original H-neighbors. Its weak root is therefore a certified nonneighbor of v unless v is the recorded target of its arrow. In particular it is a nonneighbor throughout the current packet except possibly at its last step. Protected D vertices are never eliminated during this argument.

All live type E packets other than the current one have inactive extras, because their own packet is untouched and their possible outside support root remains. Hence A is 0 or 1, equal to 1 precisely if the current packet is type E with an already activated extra. Let w=1 if the current packet is W, else 0; let beta=1 if its extra row is inactive and contains v, else 0. Then

    w + A + beta <= 1.                                       (3)

For a nonfinal packet deletion, d<=1+beta (one leaf tree edge and possibly the packet's extra). No outside live extra can be activated, because the sole live incoming arrow, if any, targets the retained last root. Also m>=W-w by the weak-root observation. Equations (2) and (3) give degree <=r+w+A+beta<=r+1.

For the last deletion, no inactive tree edge is lost. Let gamma=1 if the incoming live arrow, if present, comes from E and activates its extra, else 0; eta=1 if it comes from W, else 0. Then gamma+eta<=1, d<=beta+gamma, and m>=W-w-eta. Equation (2) gives degree <=r+w+A+beta-1+gamma+eta<=r+1. This also accounts for the transfer of a compromised extra/weak target to the next packet. After all H vertices, D alone is a clique of width r-1. The proof covers arbitrary functional cycles, mixed E/W packets, multiple incoming arrows before their sources are processed, and the specified protected root.

## 2. Selecting packets from a terminal residual block

For H a block of C, use L_H and its components as the packets. From each non-tree component choose a spanning tree (using support-two edges) and any one unused low row as its E extra. This is possible for a connected multigraph with a cycle, including loops or parallel cycles.

From each spoiled tree choose its tree edges and one spoiling high row as its extra. The high row meets that tree and has at most one support root outside it. A high row cannot spoil two disjoint trees: its support has size at least 3, and two disjoint sets cannot each contain all but one of its members. So these extras are distinct. They are also distinct from all low rows.

Every unspoiled tree that is weak is a type W packet. For each remaining unspoiled tree (q_H of them), add one dummy protected row supported at any root of that tree and declare the packet E. These dummy rows are used only to upper-bound elimination width; complete all r+q_H boundary vertices to a clique. The dependency lemma applies to this supergraph with width r+q_H+1. Deleting the dummy vertices from its decomposition, or just restricting the elimination order to the original graph, preserves this upper bound. In particular no dummy vertices are needed if q_H=0.

For each unspoiled tree P, the [path/row-support sector shield](topological-core-agent50.md), Section 2, would extend S by a root in P if H-P were nonempty connected and every v in P had two H-neighbors outside P. Indeed the paths are just the direct block edges, all high rows retain at least two support roots outside P, and other low rows are wholly outside P. Thus an unspoiled nonweak tree separates H. For c-connected H it has at least c roots and uses at least c-1 distinct low rows; this proves the q_H count bound. In a clique H all unspoiled trees must be weak, because if the complement has two or more vertices then the shield applies, whereas a complement of size zero or one makes every root weak.

## 3. Global protected boundary and force decomposition

Root the block-cut tree of C at an arbitrary block. Eliminate blocks in postorder, each nonroot block retaining its parent articulation p, applying the preceding ordering lemma with p last. At the start of a block H all its roots remain. A removable root has no remaining C-neighbor outside H. The H-H edges at this time are exactly its original edges: any fill path with internal vertices already eliminated avoids D (protected), and a connected component of C-V(H) attaches to H at only one root. For the same reason a D vertex can gain an edge to an H root v only through that root's sector; its current H-neighborhood is contained in the original row support on H. These statements follow also by induction on elimination, or by the standard fill-path characterization. The abstract lemma therefore applies to the actual filled graph, with upper-bound supports, and p never needs to be removed during this block. Bridge or singleton blocks require width at most r+1 directly. At the end D remains a clique.

Finally use the force-forest decomposition of [Agent50](sector-shield-treewidth-agent50.md): each force replaces at most one of the distinct initial-seed labels on the boundary of its white component, so all force bags have width <=k and each terminal C is attached along its boundary D with r<=k. Glue the above protected decomposition at the clique D. This yields the claimed global maximum.

## 4. Replay and limitation

The deterministic abstract scheduling replay [psd_packet_dependency_agent33.py](../sims/psd_packet_dependency_agent33.py) tests arbitrary mixed packets, functional dependencies (including reciprocal weak-root targets), unselected rows, and actual graph fill. It is not a test of maximal PSD irredundance and not needed for the analytic proof. Seed 33168920261202, 10,000 random instances, 20,000 orders including 10,000 with a specified protected root; 24,950 weak and 49,792 extra packets; maximum width minus boundary size 1, PASS.

The remaining obstruction to the universal sharp-looking bound tw<=k+1 is explicitly separator-only unspoiled row trees, i.e. packet separators in a block all of whose vertices have >=2 H-neighbors outside the packet. The argument does not assert that these can always be replaced by weak packets, nor that the dummy overhead is necessary. A further improvement should handle such separators without paying a separate dummy per packet. The counterexample family already rules out the stronger tw<=k. No original-source count increment or independent review is claimed.
