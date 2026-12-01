# Simultaneously planar bipartite cubic hardness of majority C-coloring

Agent 26, 2026-12-01. Candidate companion theorem to Bujtás et al., arXiv:2604.20752v1 §7.2 OP1–4, not a resolution of all those questions. Independent review and scoped priority pending. The prior [separate restrictions](cubic-cycle-packing-agent26.md) are strengthened to a simultaneous restriction. No original-count increment.

**Theorem.** Both maximum vertex-disjoint cycle packing and variable-k majority C-color decision (equivalently maximum-number-of-parts Matching Multicut for cubic graphs) are NP-complete on connected simple planar bipartite cubic graphs. These graphs are automatically 2-connected. No 3-connected hardness assertion is made for the simultaneous class.

## 1. Cycle-packing-preserving bipartite cubicization

Write c(G) for maximum number of pairwise vertex-disjoint simple cycles. The source hardness is Buchin et al., [Dots & Polygons, arXiv:2004.01235v2](https://arxiv.org/abs/2004.01235), Theorem 1 (also the [SoCG 2020 media exposition](https://doi.org/10.4230/LIPIcs.SoCG.2020.79)): cycle packing in planar cubic graphs is NP-complete. Connected simple inputs suffice. For disconnected inputs, arrange planar components in a chain, subdivide one edge per needed connection (two distinct cofacial edges for an internal component), and join the subdivision vertices of consecutive components by bridges. All degrees remain three; subdivision preserves cycle packing and no cycle uses a bridge.

We construct, from a connected plane simple cubic F of n vertices and m=3n/2 edges, a connected planar bipartite cubic F* with

    c(F*) = c(F) + 2p + 9q,

where p and q are known nonnegative integers from the construction.

### Two caps with transit penalty

The 2-port cap C2 is the 8-vertex cube with an edge between its square layers deleted. The two endpoints are opposite bipartition classes and degree two, all other vertices degree three. Its ports are cofacial (restore the edge), and the two square layers are disjoint cycles. Thus c(C2)=2. Any cycle packing using a cycle that enters and exits this cap through its external attachment edges leaves at most one entirely internal cycle: the transit uses at least two cap vertices, leaving at most six, while internal cycles have length at least four.

The 3-port cap C3 has a central vertex z and three branches. Each branch is a square a-b-c-d-a, with edge zb. Attach one disjoint copy of C2 to c,d by two edges from them to its two ports. The terminal is a. This graph has 1+3(4+8)=37 vertices. Every nonterminal vertex has degree three, and the three terminals have degree two, all in the same bipartition class (that of z). It is planar with all three terminals on one face: draw the branches in disjoint wedges at z, with the C2 attached on the c,d side of its square, and a on the exterior. It has nine disjoint squares, covering all but z. Hence c(C3)=9. Any transit between two distinct terminals uses at least three vertices, as the terminals are in the same bipartition class. At most 34 vertices then remain, so at most eight internal cycles survive.

Each cap will attach by one edge from each terminal to a distinct degree-two anchor outside the cap. A simple cycle crossing this cut must use a positive even number of its 2 or 3 edges, hence exactly two. At most one cycle of a vertex-disjoint packing can traverse each cap.

### Facewise completion

Replace each original edge by a path of length six with five new internal vertices. Put all original vertices in bipartition A; the path has three new B vertices and two new A vertices, each of degree two. Let H be this subdivision of F. Each new vertex may be assigned to either of the two faces on the sides of its original edge; if the edge is a bridge the two incidences are of the same face and we choose one.

We can assign all these vertices so that each face receives a multiple of three of each bipartition class. Indeed the dual of the connected plane F is connected after loops are ignored. Choose a spanning tree of the dual, retaining a corresponding original edge for each tree edge. Initially assign all five new vertices of each original edge to one of its incident faces. Process the dual tree leaves upwards. Across a tree edge we can switch 0,1,2 of its new A vertices and independently 0,1,2 of its new B vertices from their initial face to the other, thereby setting both counts in the child face to zero modulo three; these particular vertices have not been switched before. The root face automatically has the required counts since total A deficits are 2m and total B deficits are 3m, both divisible by three.

On each face consider its assigned vertices in cyclic boundary order, using the chosen incidences when the boundary walk repeats. Repeatedly take two cyclically consecutive remaining anchors of opposite classes and attach a fresh C2 to them. Remove them from the list. This process stops only when the list is empty or monochromatic; because the difference of the two initial counts is zero modulo three and each pairing removes one of each class, the remaining monochromatic list has length divisible by three. Group it into consecutive triples and attach a fresh C3 to each. In both operations select the orientation of the cap's bipartition so that all attachments join opposite classes.

No crossing is necessary: in the disk corresponding to the face, two consecutive remaining boundary occurrences can be joined inside a thin neighborhood of the intervening boundary, cutting off a subregion containing no other remaining occurrence. Place the two-port cap there, which is possible because its ports are cofacial. Continue inside the remaining region, then use disjoint regions for consecutive triples and the cofacial three-port caps. For a face with repeated boundary vertices/edges this argument is applied on the boundary of a thin regular neighborhood of the original embedded graph; each chosen incidence is accessible on that boundary, and the regions attach by short disjoint arcs. Each anchor receives exactly one edge. The resulting graph F* is simple, connected, planar, bipartite and cubic. Its size is linear in |F|; all embedding, tree and grouping operations can be computed in polynomial time.

### Exact optimum

Let p,q be the numbers of C2,C3 caps. The lower bound c(F*)>=c(F)+2p+9q uses lifted cycles of F and all cap squares. For the upper bound, take any vertex-disjoint cycle packing of F*. Call a cycle external if it crosses at least one cap attachment cut. Each traversed cap supports at most one such cycle, so the number of external cycles is at most the number of traversed caps. Each traversed cap loses at least one internal cycle from its capacity 2 or 9. Thus external cycles together with all entirely cap-internal cycles number at most 2p+9q. All other cycles lie wholly in H and suppress to vertex-disjoint cycles in F. This proves equality without requiring any optimization algorithm for F*. The reduction from (F,k) to (F*, k+2p+9q) is polynomial. Cycle packing certificates give NP membership.

## 2. A planar two-port color-count penalty gadget

For any connected simple planar bipartite cubic root R on N vertices and E edges, build G as follows. In each edge corridor replace the edge by the same 22-vertex gadget Q, attaching its ports to the two old endpoints by one edge each.

Construct Q from the 2-by-3 ladder by removing the middle rung (so its six vertices form a 6-cycle and the two middle vertices p,q are terminals). To each of the two end rungs' endpoints attach a separate C2 by two edges. The internal degrees are three except at p,q, where they are two. The ports are nonadjacent and opposite bipartition classes. Q is planar with cofacial ports: the ladder's middle rung can be restored in the central hexagonal face, and both C2 caps can lie outside that face on the end-rung sides. Hence replacing any edge of R in its corridor preserves planarity, bipartiteness, simplicity, connectedness and cubicity.

A majority C-coloring of the final cubic graph requires two same-colored neighbors per vertex. Every color class *restricted to Q* has at least four vertices, regardless of colors of the two outside hubs. Indeed every vertex has at least one same-colored neighbor within Q, and every nonport has at least two. A class of two would have to be an edge between the two ports, impossible. A class of three would have to induce a triangle or a path with both endpoints ports, both impossible because Q is bipartite and the nonadjacent ports have opposite classes. A class of one is also impossible. Therefore at most floor(22/4)=5 colors appear within Q. If ports share a color, at most four additional colors occur within Q; if they differ, at most three additional colors occur. Importantly, the bound of four additional colors with equal terminals is attained without relying on outside hubs: color the central 6-cycle monochromatically and give each of the four C2 square layers a separate fresh color.

## 3. Exact majority C optimum

Write M(G) for the largest number of colors. We prove

    M(G) = 5E - N + c(R).

For the upper bound, suppose s of the E gadgets have distinct terminal colors. Associate one variable to each unsplit gadget and two half-variables to each split gadget, recording terminal colors. Every old hub has three neighbors and must match at least two of them. At each hub choose any such pair, creating a pair edge on the E+s variables. This pair graph has N edges, maximum degree two, and is simple (R is simple). Every half-variable has degree at most one. Every pair-graph cycle therefore gives a simple cycle of R, and the cycles of the pair graph use disjoint old hubs. The number of components is at most E+s-N+c(R), so the number of distinct terminal colors is at most this number. Every hub uses one of those colors. The gadgets contribute at most 4(E-s)+3s additional colors, counting each color absent from all terminals at most once per gadget for an upper bound. Summing yields M(G)<=5E-N+c(R).

For attainment select a maximum cycle packing of R. At each hub on a selected cycle choose the two incident edges of the cycle; at every other hub choose any pair. The pair graph on E unsplit variables has N edges and exactly c(R) cycles: the selected cycles are preserved, and it cannot have more by the preceding correspondence. Color its E-N+c(R) components distinctly, let each hub use the color of its chosen pair, give each gadget's central 6-cycle its variable color, and assign four distinct fresh colors to its square layers. All vertices satisfy the demand two. Thus M(G)=5E-N+c(R).

Combining with Section 1 gives a polynomial reduction to simultaneous planar bipartite cubic majority C-coloring. NP membership is immediate. Every connected cubic bipartite graph is bridgeless: Hall's theorem and iteration decompose its edges into three perfect matchings, and the union of any two is a disjoint union of even cycles. Each edge thus belongs to a cycle. In a connected cubic graph, a cut vertex would have at least one component of its deletion attached by a single incident edge (degree three), creating a bridge. Hence these connected outputs are 2-connected.

## 4. Scope and evidence

This is a candidate restricted-class theorem, not an unrestricted solution of all OP1–4. General cubic Matching Multicut hardness was established by Gomes et al., IPEC 2024, Corollary 5. Their concluding planar bipartite cubic hardness is for the different maximum-edge-count objective. Scoped searches for the simultaneous restrictions of vertex-disjoint cycle packing and maximum-number-of-parts Matching Multicut found no explicit earlier theorem, but broader priority remains pending. The exact source Theorem 1 statement was retrieved from arXiv v2 and the SoCG proceedings; the arXiv PDF screenshot returned a cache miss. The prior companion manuscript's reference to Theorem 2.1 should read Theorem 1.

The [replay](../sims/planar-bipartite-cubic-hardness-agent26.py) constructs all three gadgets, checks degrees, bipartiteness, planarity, cofaciality by restoring a port edge or hub, and all prescribed disjoint cycles. It implements the dual-tree and consecutive-group construction, testing eleven connected planar cubic roots, including a bridge example and nonbipartite roots, and verifying exact offsets, all attachments and planar cubic bipartite outputs. These finite checks are regressions only; the reduction and both optimum identities are proved above.
