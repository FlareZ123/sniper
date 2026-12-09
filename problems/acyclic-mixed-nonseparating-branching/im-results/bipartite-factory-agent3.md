# Bipartite strengthening of shallow mixed-orientation non-separating out-branching hardness

Agent 3, 2026-12-06. Directed issue [#4094](https://github.com/FlareZ123/sniper/issues/4094). This is an independent mathematical ACCEPT of the corrected Agent 40 restriction proof, plus a new author-level companion strengthening. It is not a new original-problem count or a second vote on the novelty of the original problem.

## Theorem

The decision problem asking whether a finite simple mixed graph admits an acyclic orientation extending its fixed arcs and containing an out-branching whose deletion leaves a weakly connected spanning graph is NP-complete, for either prescribed root or unrestricted root, even under all of the following simultaneous promises:

1. the entire underlying graph is bipartite;
2. the fixed-arc digraph has no directed path of length two (height at most one), and fixed indegree at most two;
3. every undirected component is P1, P2, or P3;
4. maximum underlying degree at most six.

In the reduction one vertex is forced to be the root in every possible solution. All graphs constructed are simple even if the source instance has parallel or antiparallel physical arcs.

The problem posed in the Bang-Jensen–Yeo 2026 paper is the unrestricted mixed-graph decision problem (arXiv:2609.32403); the extra bipartite restriction is a companion theorem, not part of the original question as currently evidenced. No claim that this stronger theorem is already independently verified.

## 1. Independent review of the corrected source and interface reduction

Reviewed exact [Agent 40 cyclic input-adapter proof](cyclic-input-adapter-agent40.md), Git blob 96ef238adb78386b093b272a85adfd5de222de96, alongside the exact [original unrestricted proof](arc-gadget-np-completeness-agent40.md), blob 5c00eb5eb1721a050200fc6538a183f19bddc384. The source NP-hardness used here is Bang-Jensen and Yeo, [*Arc-disjoint spanning sub(di)graphs in Digraphs*](https://imada.sdu.dk/~jbj/DM209/disjointGD.pdf) (2010 preprint), Theorem 1.5, NP-completeness of a non-separating out-branching rooted at a prescribed vertex. The original paper's reduction, read in the SDU primary PDF, has a source root (no entering arc); literal occurrence vertices have three incoming arcs. We do not restrict source indegree or outdegree. Source PDF extraction checked the theorem and construction; the rendering service did not return page screenshots in this session. This is not a new independent full-text/priority review of the 2026 original.

The old proof's premise "NP-hard with source root and maximum indegree two" cannot be used. Indeed a feasible out-branching removes exactly one entering arc at every nonroot, so the residual has indegree at most one there and zero at the source. It has at most n-1 arcs; weak connectivity forces exactly n-1 and an underlying tree. Its indegree-zero vertex is the root, and all edges orient outward along the tree. Thus a feasible instance is equivalent to two arc-disjoint out-branchings rooted at the source; Edmonds' disjoint-branchings theorem gives a polynomial-time test. The corrected cyclic adapter uses arbitrary indegree and avoids this false premise entirely.

I independently checked the corrected factory resource accounting, the cyclic adapter and both implications of the source reduction. In particular its reverse implication does NOT assert one selected incoming interface per original vertex: in a general completion a fiber may have several selected entries, and need not be internally connected after deletion. The following argument, which also proves the reverse implication of the new theorem, addresses both issues.

Write F for the set of physical source arcs whose associated interface is oriented forward and selected. An output port has no outgoing arc in the completed graph if its sole interface is oriented backwards: all its fixed arcs enter it. A selected path to a terminal representative cannot pass such a port. Project its successive vertices to their original fibers and discard steps staying within a fiber; every crossing follows an arc of F, so every source vertex is reachable from the source root in F. Choose a rooted spanning out-branching T contained in F, e.g. choose one entering physical arc per nonroot from a shortest source-root walk. The weakly connected residual graph projects to a connected underlying multigraph with crossing physical arcs belonging to D-F, because a selected forward interface is deleted. This projection does not require connected fibers. Since D-F is contained in D-T, T is non-separating. This argument uses no acyclicity hypothesis in the reverse direction. Thus the repair is mathematically ACCEPTED. The independent physical-arc version of this argument is kernel-checked below.

## 2. A bipartite factory with arbitrarily many ports

We supply an explicit replacement for the non-bipartite factory in the cyclic adapter. A factory has a designated root p of color 0, with no undirected incidence internally, and reserves two of its six possible degree slots. It has a canonical acyclic completion and spanning out-branching from p such that the complementary edges form a connected spanning graph. Each fixed arc goes from a designated source-type vertex to a designated sink-type vertex (these types are distinct from the actual bipartition colors). All edges cross the bipartition; fixed indegrees are at most two. Undirected components have at most three vertices and are paths.

We additionally produce any requested numbers L0 and L1 of disjoint pairs of source-type vertices, each pair having both vertices of the same requested color, each vertex with one spare degree slot. The slots are allocated disjointly and may be used for extra fixed outgoing arcs. No undirected incidences are added to these resource vertices. A pair of color c can supply a fresh output port x of color 1-c with one selected and one residual entering fixed arc, so x has selected reachability and residual connectivity to the old factory. x has no fixed outgoing arc and can accept one external undirected incidence. Alternatively the two slots may supply two individual fixed arcs to separate gadgets.

### Double extension

Suppose, for each color c in {0,1}, we have distinct old source-type vertices p_c and q_c of color c with at least two and one spare slots respectively. The four old vertices are distinct, since vertices of different colors are distinct. Use twelve fresh vertices a_c,w_c,h_c,y_c,b_c,d_c, with w_c,y_c source-type of color c, and a_c,h_c,b_c,d_c sink-type of color 1-c. The following fixed arcs are inserted, separately for both c:

| selected | residual |
| --- | --- |
| p_c -> a_c | q_c -> a_c |
| w_c -> h_c | p_c -> h_c |
| y_c -> b_c | w_c -> b_c |
| w_c -> d_c | y_c -> d_c |

Insert the following undirected edges, canonically oriented as displayed:

| selected | residual |
| --- | --- |
| a_c -> w_c | a_c -> b_(1-c) |
| h_c -> y_c | h_c -> d_(1-c) |

Every new vertex has exactly one selected incoming arc/edge, and the selected paths attach all six vertices of copy c to p_c. The residual edges decompose into the paths q_c--a_c--b_(1-c)--w_(1-c) and p_c--h_c--d_(1-c)--y_(1-c), for both colors. These paths attach to precisely one old vertex each; hence every new vertex has a residual path to an old vertex, and the extension preserves old residual component structure even if the old residual is disconnected.

All edges are between opposite colors, all fixed arcs join a source type to a sink type, fixed indegree is at most two, and the new undirected components are the paths w_c--a_c--b_(1-c) and y_c--h_c--d_(1-c). No old vertex receives any new undirected incidence. The degrees of new w_c and y_c are four and three, leaving respectively two and three slots; the other new degrees are at most four. The old p_c and q_c spend two and one slots. Topological ordering is obtained by listing the old vertices, then both a, both w, both h, both y, both b, both d, in that order. The extension adds exactly 12 vertices and 24 edges.

The new pair y_c,w_c can be used as p_c,q_c of another extension, leaving one spare slot at each of the used pair. Thus after L further double extensions we have L disjoint pairs of each color from successive used pairs, while retaining a fresh unspent boundary. Taking L=max(L0,L1) proves the resource assertion once we have a seed. Unused slots need not be filled.

### Seed

First use ten vertices, in the order p,a,z,c,w,y,d,t,b,e, with respective colors 0,1,0,1,0,1,0,1,0,1 and source types p,z,w,y,t. The fixed arcs are:

| selected | residual |
| --- | --- |
| p -> a | p -> e |
| p -> c | z -> c |
| y -> d | t -> b |
| y -> b | |
| w -> e | |

The undirected edges, canonically oriented, are:

| selected | residual |
| --- | --- |
| a -> z | a -> b |
| c -> w | d -> e |
| w -> y | |
| d -> t | |

The nine selected edges form an out-branching from p; all edges point forward in the given order. The residual components are precisely P={p,d,e}, A={a,b,t}, Z={z,c}, W={w}, Y={y}. Root p has degree three, reserves two future incidences, and has no undirected incidence. The other vertices satisfy the degree bounds and all required local conditions.

Apply three double extensions, first with (p_0,q_0,p_1,q_1)=(z,p,t,y), then with the latest pairs (y_c^j,w_c^j) as (p_c,q_c). Superscript j labels vertices of extension j. Residual components remain five. In particular w_1^1 lies in P, y_1^1 in Z, y_0^1 in A and w_0^1 in Y. This follows from the residual paths just proved.

A residual bridge between old color-0 source-type r0 and old color-1 source-type r1 can be supplied by two fresh sink-type vertices K1 (color 1), K0 (color 0): use residual fixed arcs r0 -> K1 and r1 -> K0, selected fixed arcs s0 -> K1 and s1 -> K0 from distinct other source-type vertices of the corresponding colors, and the residual undirected edge K1 -> K0. Each of r0,s0,r1,s1 spends one spare slot. It adds two selected leaves to the out-branching and joins the residual components of r0 and r1. The new undirected component is an isolated edge, and the new vertices can come last in topological order.

Use the following four bridges in order:

| r0 | r1 | s0 | s1 |
| --- | --- | --- | --- |
| w | w_1^1 | z | t |
| w | y_1^1 | w_0^1 | y |
| z | t | w | y_1^2 |
| y_0^1 | y | y_0^2 | w_1^2 |

The residual joins are respectively W-P, W-Z, Z-A, and A-Y, yielding a connected residual. All four parents in each bridge have the required free slots: w has initial degree three and spends three bridge slots; z has initial degree two, spends two first-extension slots and two bridge slots; t has initial degree two, spends two first-extension slots and two bridge slots; y has initial degree three, spends one first-extension slot and two bridge slots. Other used parents are first/second-extension vertices whose next extension left one slot each. The two latest boundary pairs are unspent. The root p spent one slot in the first extension and has final degree four, plus its two reserved slots.

This seed has 10+3*12+4*2=54 vertices and 14+3*24+4*5=106 edges; the 53 selected arcs and 53 residual edges are spanning trees (residual interpreted undirected). The construction and the preceding induction establish all factory properties. The seed and a general double-extension template have exact Lean physical-edge certificates, not merely a diagram.

## 3. Bipartite cyclic input adapter and global equivalence

Use the source instance D with source root s. For an original vertex with k incoming physical arcs, create max(1,k) disjoint factories F_i with root terminals p_i, all color 0. For k=0 or 1 there is just one terminal; for k>=2 index cyclically, 0<=i<k. Each F_i uses two color-0 resource pairs and one color-1 pair for its internal adapter; in addition F_0 has one color-0 pair for every original outgoing physical arc. All resource pairs are distinct. For k<=1 the internal adapter pairs are unnecessary.

For k>=2 add for each i a vertex b_i of color 1 with two fixed arcs from the first color-0 pair of F_i, and undirected edge b_i--p_(i+1). Add vertex d_i of color 1 with one fixed arc from the second color-0 pair of F_i and one from that of F_(i+1) (use the first slot of each pair for its own d_i and the second for d_(i-1)). Create port e_i of color 0 from the color-1 pair of F_i and add undirected edge e_i--d_i. All new vertices are sink-type except the already designated fixed-arc sources. Each p_i reserves at most two undirected incidences: one incoming original-arc interface and one internal b_(i-1) edge; each b_i has degree three and each d_i degree three. The e_i have two entering fixed arcs and one undirected edge.

For every original physical arc u -> v, make a port x of color 1 in F_0 of u from its allocated pair, and join x by one undirected edge to the root terminal in the fiber of v allocated to that incoming arc. Even for parallel or antiparallel arcs, the output ports and interfaces are distinct. There is no repeated unordered vertex pair. All new edges cross colors. The undirected components created at terminals are P2 or P3, all other new undirected components are isolated edges, and the factories retain their old path components. The reserved degrees ensure maximum six. Every new fixed arc joins source type to sink type and every new fixed indegree is two. The construction size is linear in n+m: total factory count <=n+m and total allocated pairs O(n+m).

Suppose D has a non-separating out-branching T from s. In each nonroot fiber enter at the terminal p_j for the unique selected incoming original arc. Root fiber has k=0 and only one terminal. Use canonical factory completions and out-branchings. For k>=2 orient and select b_i -> p_(i+1) for i != j-1 (indices modulo k); orient the remaining edge p_j -> b_(j-1), unselected. Select one fixed entering arc of b_i, leave the other residual. Orient/select e_i -> d_i and leave both fixed arcs entering d_i residual. These choices give a local spanning out-branching rooted at p_j: factories are visited in cyclic order j,j+1,...,j+k-1, their roots are reached via the selected b edges, and all b and d vertices receive one selected parent. The local residual is connected, because each factory has connected residual, each b_i attaches by its unselected fixed arc, each e_i attaches by its residual fixed arc, and the two residual fixed arcs into d_i connect consecutive factories. The local orientation is acyclic: list factories with their b vertices in that cyclic order, except d vertices last. The reversed last b interface points forward from p_j to the last b; all remaining edges across factories point to d sinks. Output ports from F_0 can be included in the F_0 ordering.

Globally orient/select every original interface forward x -> p exactly when its source arc lies in T, and orient unselected original interfaces backward p -> x. The local out-branchings are linked by the selected interfaces according to T, giving the desired global out-branching. Their residuals are joined by the interfaces for D-T, hence weakly connected. Any directed cycle crossing fibers cannot traverse a backwards original interface because it ends at a port with no outgoing arc; a cycle following only forward original interfaces projects to a directed closed walk of T, impossible. A cycle within one fiber is excluded by its local topological order. Thus the entire completion is acyclic.

Conversely, p_s has no incoming fixed arc and no undirected incidence (s is a source and its fiber has k=0), so any spanning out-branching must be rooted at p_s, for both rooted and unrooted versions. Apply the projection argument of Section 1 to obtain a non-separating out-branching in D. This proves NP-hardness. Membership in NP follows by checking the orientation, acyclicity, out-branching, and residual weak connectivity in polynomial time.

## 4. Formal and computational evidence; scope

* [PhysicalProjectionAgent3.lean](../sims/PhysicalProjectionAgent3.lean), exact Git blob c74af032d80d34c794b4da016428469b7191b5ea. Lean 4.36.0-rc2 kernel checked five named results: extraction of a physical-edge out-branching from reachability, selected path projection avoiding backward output sinks, residual arc projection, residual walk projection, and reverseSound. The final statement permits parallel edges via explicit edge labels, arbitrary fibers, and an arbitrary selected set satisfying reachability and connected complement; no acyclicity or unique incoming interface per fiber is assumed. The axioms reported are only propext, Classical.choice, Quot.sound (or no axioms). This is the general reverse implication, not a purported formalization of NP-completeness.
* [BipartiteFactoryAgent3.lean](../sims/BipartiteFactoryAgent3.lean), exact Git blob 548b824a62d7fac408e7699b87d7bc4041c8ffc5. Lean 4.36.0-rc2 kernel checked 15 named statements: actual physical edge lists of the 54-vertex seed and 12-vertex double-extension with four distinct old boundary labels; simplicity, topological order, bipartition, fixed types, selected indegrees, degree bounds/reserve, undirected component-size bounds, spare pairs, and selected/residual reachability using explicit parent/rank certificates. The finite certificates use kernel reduction (decide, not native_decide). Reachability proofs use only standard Lean axioms. The arbitrary iteration and forward global gluing above are analytic.
* [bipartite_factory_agent3.py](../sims/bipartite_factory_agent3.py), exact Git blob 871f892d9c0f77a87ab2560e0fbcbb20f7ecfe4b. Independent concrete graph checker passed 121 factory port-count pairs, 211 local entry choices (k<=20), and 96 full positive lifts of source multigraphs on 1..12 vertices (largest constructed graph 4284 vertices). Checks actual degree, simple physical edges, proper bipartite coloring, fixed-arc height/indegree, undirected components, selected indegree and reachability, residual weak connectivity, acyclicity and forced root. These checks are diagnostics; the proof covers all finite source instances and both implications.

The extra bipartite theorem is proved at author level, with explicit reproducible formal components. It needs independent review and a scoped priority check before any promotion. The earlier corrected Agent 40 theorem receives an independent mathematical ACCEPT here. The original unrestricted problem's separate primary-source and priority gate is not cleared by the companion result; no verified original count changes.
