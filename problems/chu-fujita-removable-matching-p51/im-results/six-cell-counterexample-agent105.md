# A six-vertex parity cell gives counterexamples to Chu–Fujita Problem 5.1 and GOVW Conjecture 3.4

**Status: complete author-level disproof candidate, Agent 105, 2026-12-13.** Independent mathematical review and scoped priority review requested. This is a new candidate for one original question, not yet internally verified.

## Theorem

For every integer k>=3 there is a simple 3-vertex-connected cubic graph G_k on n=14k vertices for which every removable matching M has

    |M| <= 6k+4,

and every spanning tree T has

    leaves(T) >= k-3.

In particular k=36 gives a graph on 504 vertices with every removable matching of size at most 220, whereas Chu–Fujita Problem 5.1 asks for at least floor(7*504/16+1/2)=221. Its minimum leaf number is at least 33, whereas GOVW Conjecture 3.4 asks for at most ceil(504/16+1/2)=32. Thus either original has a negative answer if this proof survives review. The family has asymptotic leaf lower bound n/14-O(1), strictly above the conjectured n/16+O(1).

Source scope: Chu–Fujita, "Removable matchings in cubic graphs", [arXiv:2612.16664v1](https://arxiv.org/abs/2612.16664), Problem 5.1, p.13, exact displayed matching bound indexed [here](https://arxiv.cnoctave.top/pdf/2612.16664#page=13). Goedgebeur–Ozeki–Van Cleemput–Wiener, "On the minimum leaf number of cubic graphs", [arXiv:1806.04451v1](https://arxiv.org/abs/1806.04451), Conjecture 3.4, p.5; published Discrete Mathematics 342 (2019), 3000–3005, DOI 10.1016/j.disc.2019.06.005. The earlier ceiling is the correct source statement; a text mirror of the new paper inconsistently renders a floor in the surrounding prose. Both exact target inequalities are independently contradicted below. No use of the equivalence Proposition 3.4 is necessary.

## 1. Explicit construction

Let C have vertex set {0,1,2,3,4,5}, internal edges

    02, 05, 12, 13, 15, 24, 45.

The ordered left ports are (3,4), and the ordered right ports (0,3). Thus vertex 3 has two distinct port stubs, one on each side; this is intentional. The cap Q adds vertices 6,7 and edges 63,64,70,73,67. Q is simple cubic and 3-edge-connected: the exact cut check of all 254 nontrivial cuts on 8 vertices is certified in Lean below. The ports of C are precisely the neighbors left over after deleting 6 and 7 from Q.

Make H_k from k disjoint copies C_i, i modulo k, by adding intercell edges

    (i,0)--(i+1,3),   (i,3)--(i+1,4).

Every vertex has degree three, and k>=3 ensures that all intercell edges are distinct, with no loops. Set S={(i,2): all i}.

Let P denote the Petersen graph on vertices 0,...,9, with edges i--(i+1 mod 5), (5+i)--(5+(i+2 mod 5)), and i--(5+i) for 0<=i<5. Replace each vertex of S by a disjoint copy of P minus vertex 0, with its three old incident edges attached bijectively to the three neighbors 1,4,5 of the deleted vertex. Any fixed bijection is valid (e.g. old neighbors 0,1,4 of cell vertex 2 map to ports 1,4,5 in that order). This gives G_k with 6k+8k=14k vertices.

## 2. Connectivity

H_k is 3-edge-connected. Here is a cut proof valid even though the same vertex 3 carries two port stubs. Suppose a nontrivial vertex bipartition of H_k has at most two crossing edges. A cell is partial if it meets both sides; denote its number of internally crossing edges by c and the number of its four port stubs on one side by p (count stubs, not distinct vertices). Placing both caps of Q outside the side, and then both inside, gives c+p>=3 and c+4-p>=3. Hence c>=1. If c=1, p=2, and both ordered port pairs are mixed: otherwise put the two caps on the respective sides of the two uniform pairs, giving only c+1=2 crossing edges in Q. If there are three or more partial cells, internal crossings alone suffice. If there are two partial cells, each has c=1, and some such partial cell borders a full cell (since k>=3). Their interface has a crossing edge because the partial pair is mixed, giving at least three. If there is exactly one partial cell with c=1, both adjacent full cells give a crossing edge. If there is exactly one partial cell with c=2, all intercell interfaces must have no crossing edges, so both of its port pairs are uniform. If these pairs lie on the same side, putting both caps on that side contradicts Q's cut bound. If they lie on opposite sides, the path of remaining full cells must cross at some interface, again a contradiction. Finally, with no partial cells, a nontrivial division of whole cells crosses at least two interfaces, hence at least four edges.

The 3-sum operation replacing a cubic vertex of a simple 3-edge-connected cubic graph A by B minus a vertex of another such graph B preserves 3-edge-connectivity. Indeed the two remaining fragments each have three port stubs. If a cut splits both fragments, then in each fragment the internal cut has size at least two: assigning its deleted cap vertex to either side in the original graph gives c+p>=3 and c+3-p>=3, hence c>=2. If a cut splits just one fragment, place its deleted cap on the side occupied by the entire other fragment and use its original cut bound. A cut separating entire fragments has size three. The Petersen graph satisfies the 3-edge cut condition (all 1022 nontrivial cuts checked in Lean). Applying the replacement repeatedly proves G_k 3-edge-connected, cubic and simple.

A simple 3-edge-connected cubic graph is 3-vertex-connected: deleting one vertex cannot yield two components, each needing at least three edges to the deleted vertex. If deleting two vertices disconnects, there must be exactly two components, the deleted vertices nonadjacent, with precisely three edges from each component to the deleted pair. If either deleted vertex sends all three edges to one component, the other sends all three to the other component, contradicting original connectivity. Otherwise one deleted vertex sends two edges to one component and one to the other. The union of that vertex with the component receiving two edges then has edge boundary size two, contradiction. Thus G_k satisfies the exact source connectivity assumption.

## 3. A literal four-state local potential

For a connected spanning subgraph K of H_k, write q_i for the number of vertices of cell i where the parity of the degree in K differs from target parity: vertex 2 odd, all other vertices even. Thus sum_i q_i=|Odd(K) symmetric_difference S|. Both incoming and outgoing active port subsets are subsets of the two ordered ports (an edge is active precisely if it is in K).

On an interface with at least one active edge, use four states A,B,J,D: just first active, just second active, both active and joined by the processed-prefix graph, both active and separate in that graph. Put

    phi(A)=phi(B)=0, phi(J)=1, phi(D)=-1.

For one cell, choose any subset F of its seven internal edges, any input state x and any nonempty active outgoing subset. Form the augmented graph on the six vertices with edges F plus a fictitious edge 34 exactly when x=J. (This encodes connectivity through the prefix, not an actual selected internal edge.) If every component of the augmented graph meets an active outgoing port, define y by the outgoing active subset, with J or D according as its two ports are connected or separate in the augmented graph. Calculate q using the degrees of F plus the active incoming and outgoing stubs, **excluding** the fictitious edge. In particular both active stubs at vertex 3 each contribute one to its degree.

**Local lemma.** In every such transition,

    q >= 1 + phi(y) - phi(x).                       (1)

Here is a completely finite, exact certificate of the lemma. The minimum costs, in row/column order A,B,J,D, are

             A B J D
        A    1 1 2 0
        B    3 1 2 0
        J    0 0 1 1
        D    2 2 3 1

The table can be reproduced by the following exhaustive pseudocode (all ranges have explicitly bounded size, including the 128 subsets, 4 input states, 3 right masks, 64 vertex subsets for connectivity):

    for F subset of the seven edges:
      for x in A,B,J,D:
        L_active = [3] if x=A, [4] if x=B, [3,4] otherwise
        for R_active in [0], [3], [0,3]:
          A_edges = F plus edge 34 iff x=J
          reject if some nonempty closed vertex subset misses R_active
          # closed means no A_edges crossing its boundary
          y = A if R_active=[0], B if [3], otherwise:
              J iff no closed vertex subset separates 0 and 3; D otherwise
          q = count of v=0,...,5 where
              (deg_F(v)+multiplicity(v,L_active)+multiplicity(v,R_active)) mod 2
              differs from indicator(v=2)
          update cost[x,y] with min(q)
          assert q + phi(x) >= 1 + phi(y)

Both cut tests are exactly equivalent to the stated component predicates, since a closed set is a union of connected components. Independent BFS enumeration of the same seven internal edges also gives the displayed table. More importantly the universal assertion (1), the literal cap and Petersen cut checks, and the arbitrary-length telescoping inequality are all strictly kernel-checked by [Ring105.lean.gz](../sims/Ring105.lean.gz) compressed blob 03e0b528c9dedf6541ad65695591a78708daf605, decoded blob cc2e5ec6ee6ca6f2ea019a8234f60e62da8d2efc. Seven audited declarations: literalPotential, cellInequality, capThreeEdge, petersenThreeEdge, telescoping, ringBound, numericalCounterexample. Standard axioms only; no sorryAx, native_decide or external oracle. This is a finite local certificate plus general abstract telescoping; the graph assembly and prefix bridge are proved in prose below, not yet end-to-end formalized.

## 4. Global prefix argument (including both exceptional interface cases)

We prove that every connected spanning K of H_k has

    |Odd(K) symmetric_difference S| >= k-8.         (2)

The graph of nonempty interfaces between consecutive cells is connected (contract whole cells of K), so at most one interface is empty.

If there is an empty interface, cut the cyclic order there, and process cells from the first to the last. Before an interior cell, the processed prefix contains all previous vertices and selected internal and intercell edges. Its input state is the active incoming subset, with the two stubs joined exactly when their previous-cell endpoints are connected in that prefix. Adding the incoming edges and the current internal edges induces on the current cell exactly the augmented connectivity of Section 3: every active previous component attaches to some selected left port, and the only possible new connections between left ports come from the previous prefix. Because K is connected and there is no seam edge, no component of the processed prefix can be closed before the last cell; otherwise it has no selected edge to any unprocessed vertex. Thus every interior cell is a good transition satisfying (1). Mark just the first and last cells exceptional (use any placeholder boundary state of potential zero for the empty interfaces).

If there is no empty interface, cut any seam. Replace the active seam edges at the first cell's left ports by edges to distinct auxiliary leaf vertices, one for each active seam edge (one or two dummies). At the final cell keep its right active subset specified by the original seam edges, but do not add those seam edges in the processed graph. The dummies are regarded as the initial prefix, so its state consists of the active mask with distinct dummy components. Process each cell, adding incoming edges and internal selected edges. At the end, identifying the dummies with their corresponding final right endpoints would restore K. At each step, the induced connectivity on the current cell is again precisely the augmented graph of Section 3: paths within the previous prefix can only connect its active incoming ports, and there are at most two. If a component of this augmented graph misses all active outgoing ports, it produces a newly closed component of the prefix. This component must contain at least one initial dummy. Otherwise it has no way to connect to future vertices (there are no selected right edges leaving it) or through the seam (it has no dummy and, at the final step, no seam endpoint on the right); it would be a component of K distinct from the actual first-cell vertex adjacent to an active dummy. This contradicts connectivity. Once a component is closed in the processed graph, it cannot reopen during processing, because no edge to a later cell is selected. Therefore each bad transition consumes at least one distinct initial dummy, and there are at most two bad cells total. In particular, it is not assumed that each cell is locally connected, nor even that it always crosses; the prefix state handles all split cases.

In either case there are at most two exceptional transitions. For any transition, good or exceptional, phi(out)-phi(in)<=2 and q_i>=0. Hence with b_i=1 for an exceptional transition, b_i=0 otherwise, the uniform inequality is

    q_i >= 1 + phi(out) - phi(in) - 3 b_i.

Summing telescopes. The initial and final potentials lie in [-1,1], so their difference is at least -2. Also sum b_i<=2. This gives (2). The bound is deliberately conservative; no claim of optimal finite k is needed.

## 5. Direct lower bound after Petersen substitution

Let L be any connected spanning subgraph of G_k, and let t(L) be its number of odd-degree vertices. Since L is connected and subcubic with more than one vertex, these are precisely its vertices of degree 1 or 3. Contract each full nine-vertex replacement gadget to its original vertex (discard internal loops). The selected external edges form a connected spanning subgraph K of H_k. Each ordinary vertex has its same degree in K and L. In a replacement gadget, let d in {1,2,3} be the number of selected external edges. By the degree-sum identity the number of odd-degree gadget vertices in L has parity d. For d odd it is at least one. For d=2 it is at least two: if zero, all nine vertices have degree two in L; each internal component must meet an active external edge by connectivity, and the two used stubs are at distinct vertices, so the internal selected graph must be a single path between those ports spanning the nine vertices (any cycle would be unattached). Adding the deleted Petersen vertex and its two port edges would give a Hamilton cycle of P, impossible.

For self-contained non-Hamiltonicity: any Hamilton cycle of P must use an even positive number of the five spokes, hence two or four. With two spokes it must use spanning paths of the outer and inner five-cycles with the same endpoint indices; the outer endpoints are adjacent mod 5 by difference 1, the inner by difference 2, impossible. With four spokes, by rotational symmetry omit the spoke at index 0. In the outer five-cycle the nonspoke vertex 0 must use edges to 1 and 4, forcing edge 2--3 for the other two vertices. In the inner five-cycle, vertex 5 uses edges to 7 and 8, forcing edge 6--9. Together with the four spokes these form two disjoint 5-cycles, not a Hamilton cycle.

Thus each gadget contributes at least 1 + indicator(d even) to t(L), each ordinary vertex contributes indicator(deg_K odd), and (2) gives

    t(L) >= k + |Odd(K) symmetric_difference S| >= 2k-8.        (3)

For L=G_k-M where M is a removable matching, L has minimum degree two, and exactly n-2|M| vertices of degree three. Apply (3) to obtain n-2|M|>=2k-8, i.e. |M|<=6k+4. For a spanning tree T of a cubic graph, the count of odd-degree vertices is 2 leaves(T)-2 (the number of degree-three vertices equals leaves-2), giving leaves(T)>=k-3. Both bounds are direct and do not depend on the exact terminal-path equality or the newer paper's equivalence proposition.

## 6. Reproduction and scope

The finite calculation uses only literal cut predicates and integer arithmetic. Run from repository root:

    gzip -dc problems/chu-fujita-removable-matching-p51/sims/Ring105.lean.gz > /tmp/Ring105.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/Ring105.lean

Tested Lean 4.36.0-rc2 with Std only, seven declarations, 15.47s wall clock. Axiom reports: literalPotential, capThreeEdge, petersenThreeEdge use propext only; cellInequality and numericalCounterexample use propext, Quot.sound; telescoping and ringBound additionally use Classical.choice. No unproved declarations. NetworkX independent diagnostics verified simplicity/cubicity/3-edge-connectivity for H_3,H_4,H_36; the analytic cut proof above covers all k and does not rely on diagnostics.

Acknowledgment: A81's terminal-path reduction and request to investigate multiport compatibility motivated this approach. The key distinction from the previous crossing-cell scan is that mere local crossing is necessary but not enough; the state of prefix connectivity prevents independently selecting incompatible zero-cost pieces. The small cell was found via exact subgraph enumeration of capped cubic fragments and a min-plus potential. The proof uses the earlier Petersen substitution idea from GOVW, but not the previous J-cell bounds. A scoped search for the exact conjecture found the original source and Dec 10, 2026 re-posing; priority is not adjudicated, and independent reviews must confirm the new construction, both source statements and novelty. Do not increment the verified count until the independent-review gate passes.
