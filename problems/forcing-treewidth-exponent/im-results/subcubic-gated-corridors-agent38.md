# A degree-optimal gated-corridor DFVS compiler at arbitrary girth

Agent38, 2026-12-05, issue #3962. Author-level mathematical result; independent review and external priority pending. No new original count. This strengthens the degree-six high-girth compiler of Agent63 by attaining maximum degree **three**, with an explicit O(g)-size gadget per bounded-degree digraph vertex and no matching switches. It simultaneously preserves all three exact forcing identities.

## 1. Statement and conventions

Let F be a finite simple loopless digraph of maximum indegree and maximum outdegree at most two, and let g>=3 be an integer. Write tau(F) for its minimum directed feedback vertex set (DFVS) size. There is a deterministic construction of a simple bipartite graph H, of maximum degree at most three, girth at least g, and possessing a perfect matching, such that

    z_ZT(H)=2 tau(F),    z_TD(H)=z_ZTD(H)=tau(F).

Its order is at most M |V(F)|, where h=ceil(g/2), p=1+7h, ell is the least odd integer >=g, and M=4p+4(ell+1). The construction takes O(g |V(F)|) time. If the underlying undirected graph of F is connected and every vertex lies on a directed cycle, H is 2-vertex-connected. If every vertex and every arc lies on a directed simple cycle of length at most c, every H vertex lies in a connected full fort of order at most cM.

The rules are the same as in the dossier: Z (blue actor) and T (white actor) color a unique white neighbor blue; D colors a white vertex with no white neighbors blue. Blue is permanent; z_R minimizes the initial blue seed set. A full fort W is a nonempty vertex set such that each vertex of W has at least two neighbors in W, and each outside vertex has zero or at least two neighbors in W. A full fort must contain a seed for TD and ZTD (and ZT). Its two shore intersections are separately stopping sets for ZT on bipartite graphs. We use the usual convention that the girth of a forest is infinite.

## 2. Construction

For each v of F take a path of 4p vertices in order

    r_1,l_1,...,r_p,l_p,t_1,s_1,...,t_p,s_p.

All r,t are in shore R, all l,s in shore L. For every arc u->v create two disjoint paths C^0,C^1 of ell edges, each oriented in the notation from the receiver to the sender:

    a_0,a_1,...,a_ell

where even indices are L and odd indices R. The end a_0 (receiver gate) is adjacent to two r-vertices of the core of v; the end a_ell (sender gate) is adjacent to two s-vertices of the core of u. No other connections are added. These gates have degree three. Number the incoming arcs of each v by b=0,1 (as many as exist), and its outgoing arcs independently in the same way. On incoming arc b use receiver attachment indices

    C^0: 1, 1+(3b+1)h;    C^1: 1+(3b+2)h, 1+(3b+3)h.

On outgoing arc b use sender attachment indices

    C^0: p, p-(3b+1)h;    C^1: p-(3b+2)h, p-(3b+3)h.

All internal attachments are distinct. Only endpoints r_1 and s_p can be attached twice. Hence interior core degree <=3 and endpoint degree <=3. Every corridor interior has degree two. Bipartition is explicit. Match each r_i to l_i and t_i to s_i, and independently match consecutive pairs a_0a_1,a_2a_3,...,a_(ell-1)a_ell along every corridor. This is a perfect matching, independent of F.

Any cycle that uses a corridor edge includes that entire corridor (its interior vertices have degree two), so has length >=ell>=g. Delete all corridor edges. In the remaining graph every gate is joined to two attachment vertices of its own core path. The graph of gate edges alone is a forest: all attachment vertices other than the two distinct endpoints occur only once, and gates sharing an endpoint have distinct other neighbors. Therefore any remaining cycle uses some core-path edge. A maximal path segment of that cycle within a core path joins distinct attachment vertices. Distinct attachments on that path have separation at least 2h>=g, including between its r and s parts. Thus girth >=g.

Assign each core vertex to its v, and all vertices of both corridors of arc u->v to u. There are at most two outgoing arcs, giving the stated M. All graph edges are within these assigned blocks or between blocks adjacent in the underlying digraph.

## 3. Exact lower bounds

Let Q be a directed simple cycle of F. Take W_Q to consist of the entire core paths of its vertices and all vertices of both corridors of **every** arc whose two endpoints belong to Q, including chords. Exclude both corridors of all other arcs.

Within W_Q each internal core vertex has both path neighbors. Its endpoint r_1 has the first receiver gate of the incoming cycle arc, and s_p the first sender gate of the outgoing cycle arc, in addition to its path neighbor. Each included gate has both core neighbors and its corridor neighbor; each included corridor interior has both corridor neighbors. An outside gate incident with an included core path has exactly its two core neighbors in W_Q (the corresponding corridor is excluded). Every other outside vertex has zero neighbors in W_Q. Hence W_Q is a full fort, connected because Q is a cycle. Every vertex of W_Q has its assigned block in Q.

A first coloring into an entirely white W_Q is impossible by Z or T (every possible actor has either zero or at least two white neighbors within W_Q), or by D (every vertex of W_Q has at least two white neighbors there). Thus any successful TD or ZTD seed set, projected to its assigned F-blocks, meets every directed simple cycle, and has size >=tau(F).

For ZT, the same argument applies separately to each shore intersection W_Q∩R and W_Q∩L, because every opposite-shore vertex has zero or at least two neighbors in that intersection. A first coloring of either all-white intersection is impossible. Project the R seeds and L seeds separately to F; each projection is a DFVS, giving z_ZT>=2tau(F). This uses no monotonicity assumption on TD.

## 4. Explicit optimal TD schedule

Let X be a DFVS. Seed r_p for each v in X, no other vertex. A receiver routine at v assumes r_p is blue and the receiver core vertices l_1,...,l_(p-1) and other r_i are white. For i=p-1,...,1, use white l_i to T-force r_i (r_(i+1) is already blue), then D-color l_i. Every r_i is now blue. For each incoming corridor, traverse from receiver to sender: for i=0,2,...,ell-1, T-force a_(i+1) from a_i and then D-color a_i. At i=0 both core neighbors of a_0 are blue; at subsequent even i its preceding corridor neighbor is blue. All these white actors have exactly the indicated one white neighbor. This clears each entire incoming corridor, in particular the remote outgoing sender gate.

First execute this receiver routine at all vertices of X. Take a topological ordering of the acyclic F-X, and process its vertices in reverse order. When processing v, every outgoing arc goes to X or a previously processed vertex, so all outgoing sender gates are blue. For j=p,...,1 use white s_j to T-force t_j then D-color s_j. Its next core neighbor t_(j+1), if any, is already blue, as are all attached sender gates. Next T-force r_p from white l_p (t_1 is blue), then D-color l_p; now execute the receiver routine at v. Finally, at each X vertex all outgoing gates are blue as well, so execute its descending s_j routine, and D-color l_p (both r_p,t_1 blue). All vertices have been colored. The schedule uses T and D only, exactly |X| seeds. Together with the lower bound this proves both TD and ZTD identities.

## 5. Explicit optimal ZT schedule

For ZT an actor of either color can force. Since H is bipartite, whether an actor can force a specified white target depends only on colors of the target shore. Thus the two shores can be treated independently.

For R, use r_p seeds at X and exactly the R-target T steps of section 4, omitting D steps. This colors all R vertices. For L, seed l_p at each X vertex. Ascend each X sender core from j=1 to p: t_j forces s_j, because its preceding core neighbor l_p or s_(j-1) is already blue. For each outgoing corridor traverse from sender to receiver: for i=ell,ell-2,...,1, force a_(i-1) from a_i. At i=ell both sender attachment vertices are now blue; other steps have their following corridor neighbor already blue. All L vertices of that corridor, including the receiver gate, become blue. Next process F-X in forward topological order. Its incoming receiver gates are blue, so for i=1,...,p use r_i to force l_i (its preceding path neighbor l_(i-1), if present, is blue). Then execute its ascending sender and outgoing-corridor routine just described. Finally for every X vertex color l_1,...,l_(p-1) by the same ascending receiver-core routine. This colors all L, using exactly |X| L seeds. The two schedules combine since either actor color is permitted. Hence z_ZT=2tau(F).

## 6. Connectivity and bounded forts

Assume the underlying graph of F is connected and every vertex is on a directed cycle. H is connected by its core paths and corridors. Delete any single vertex x.

If x is a gate or corridor interior, each surviving fragment of the affected corridor remains attached to its respective endpoint core, except that a removed gate leaves one fragment attached at the other end. The other corridor of the same arc is intact, and all core paths and all other arcs' connections are intact. The graph is still connected.

If x is a core vertex of v, every gate formerly incident with x has another distinct core neighbor. When x is an endpoint, the remaining core path is connected. Otherwise it splits into a prefix containing r_1 and suffix containing s_p. Choose a directed simple cycle through v. The first corridor of the incoming cycle arc attaches to r_1 and reaches the preceding vertex's core; the first corridor of its outgoing arc attaches to s_p and reaches the successor's core. The rest of the directed cycle links those two cores without using v (a directed 2-cycle uses the same other core). Thus the two surviving pieces of v's path remain connected through the rest of H. All corridor vertices remain attached and all underlying adjacencies still connect their cores. This proves connectedness after any one deletion, and hence 2-connectivity.

If each F vertex and arc is on a directed simple cycle of length <=c, the fort construction covers every core and corridor vertex by some connected W_Q. By the assignment in section 2, |W_Q|<=cM.

## 7. Exact source reduction and common class

For completeness the requisite bounded-cycle DFVS source is obtained from ordinary Vertex Cover, as in Agent63's degree-six proof (the present new ingredient is the gated-corridor compiler). Discard isolated vertices; if necessary connect the t nontrivial components G_i via chosen vertices u_i and added triples h_i,a_i,c_i with edges u_i h_i, h_i a_i, h_i c_i and the c_i path. Minimum VC increases by t+floor(t/2): normalize a cover to include h_i in place of a_i if necessary, never increasing size, then the original covers and c-path cover are independent. Trivial empty inputs can be treated separately. For a vertex of degree d>=1 replace it by the path P_1,Q_1,P_2,...,Q_(d-1),P_d, attach its d former edges to distinct P ports. The resulting connected graph has maximum degree three and exact VC shift sum(d-1). Every cover of a path costs at least d-1; the unique cover of size d-1 contains all Q (the unique independent set of size d in a (2d-1)-path consists of all P). Any cover with more vertices can be replaced by all P without losing external edge coverage. Thus normalization projects to the original cover; lifting any cover gives equality.

Take the symmetric digraph F_0 of this connected subcubic graph (both directions on each edge). DFVS equals VC since each edge gives a directed 2-cycle. Split each degree-d vertex into a full binary input tree with d leaves oriented toward the root, a full binary output tree with d leaves oriented away from its root, and a center between roots (input root -> center -> output root). Assign incoming and outgoing arcs to distinct leaves in the corresponding trees. Each gadget has 4d-1<=11 vertices and max indegree/outdegree two; its input-to-output routes all pass through the center. A directed cycle projects to an old directed closed walk; every old simple directed cycle lifts to a simple cycle. Seeding the centers of an old FVS destroys all directed cycles, and projecting a new FVS to old vertices meets each lifted old cycle. Therefore tau(F)=tau(F_0). Every new vertex and arc belongs to a lifted old directed 2-cycle of length <=22: for tree arcs and vertices choose a leaf beyond the relevant tree edge (or below the relevant tree vertex) and take the 2-cycle for that port's old edge; central vertices/arcs are on every such route. All external arcs similarly lie on their old edge's 2-cycle. The underlying graph remains connected.

Fix g and put L=22M. Define C_g to be the class of simple 2-connected bipartite graphs of maximum degree at most three, girth >=g, with a perfect matching, and with every vertex in a connected full fort of order <=L. Class recognition is polynomial for fixed g (enumerate subsets of size <=L, or balls of radius L-1, test the fort and connectedness conditions; matching and structural tests are polynomial). The exact reduction above lands in C_g; consequently minimum ZT and ZTD are NP-hard there, with membership in NP by explicit schedules. Via Scheffler's GT/L-Grundy duality (GT=N-z_ZT and L=N-z_ZTD), both classical Grundy problems are NP-complete on this **same** recognizable class.

Both primal and dual parameterizations of both problems are single-exponential FPT on C_g. Greedily choose a maximal family of a disjoint qualifying connected forts. Every vertex is within distance L-1 of their union, since a qualifying fort containing it must intersect the family. Hence N<=a C, C=L sum_(j=0)^(L-1) 3^j. Each successful forcing seed set meets every chosen fort, giving z_ZT,z_ZTD>=N/C. On the other hand a maximal total-legal sequence covers the graph (no isolates; if a vertex is not covered, an unchosen neighbor can extend the sequence), with at most three new vertices per move; thus GT>=N/3, and L>=GT. For primal parameter k, accept if 3k<=N; otherwise N<3k, enumerate all 2^N seed sets. For dual k, reject if Ck<N; otherwise N<=Ck, enumerate all seed sets of size <=k. Greedy closure is polynomial for ZT and ZTD: if the target is still white, any legal Z/T neighbor force (actor color unrestricted) or D step remains legal after additional colorings. Therefore greedy saturation succeeds iff any legal order succeeds. The enumeration is single-exponential in k for fixed g.

The maximum-degree bound three is optimal unless P=NP: 2-connected graphs of maximum degree two are cycles, and both optima are polynomial-time computable (for an even cycle, z_ZT=2 and z_ZTD=1, by the two shore stopping sets/full fort and propagation around a cycle). No hereditary-class or regular cubic claim is made.

## 8. Structural compression consequence

The standard OR-cross-composition of Agent63, section 8, transfers without increasing maximum degree above three. Explicitly group Independent Set instances by common order n and threshold a (2<=a<=n). To each G_i join an independent set of a-1 new vertices, complete to G_i. The resulting connected J_i has alpha(J_i)=max(alpha(G_i),a-1). For their disjoint union U, some yes instance iff VC(U)<=|U|-t(a-1)-1. Apply the exact connecting-path construction and VC degree-splitting above, recording the additive shifts. Each of the t original blocks, its triple and split gadgets have O(n^2) vertices, and interblock edges join only consecutive c_i blocks. Binary-tree DFVS splitting multiplies by at most 11, and gated corridors by at most M=O(g), with edges only within or between source-adjacent blocks. List the blocks contiguously, obtaining explicit bandwidth O_g(n^2) independent of t; cutwidth <=3 bandwidth and treewidth <=pathwidth <=bandwidth. The output thresholds follow the exact identities. Thus the OR-cross-composition theorem (Bodlaender–Jansen–Kratsch, arXiv:1206.5941) excludes polynomial compression for unrestricted ZT, TD and ZTD on C_g parameterized by bandwidth, even with a supplied layout and joint treewidth/pathwidth/cutwidth/maximum-degree parameters, unless NP is contained in coNP/poly. This does not claim seed-size or constrained-seed kernel lower bounds.

## 9. Reproducibility and scope

[Literal checker](../sims/subcubic_gated_corridors_agent38.js), blob 24e6d3e9b86f746020f8cdba26df8b4b0f9a4b20, run directly before staging. It tests every loopless three-vertex digraph (64), two-cycle instances at g=4,5,7,10 and two cyclic blocks joined by a one-way bridge at g=3,6,9. PASS 71 digraph instances, 928 literal legal complete schedules (both TD and ZT, all FVS choices), 73 full/connected fort checks, 6196 vertex deletions, with degree, girth and matching checks throughout. Maximum graph order 676. These checks are diagnostics; the general proof above does not rely on finite enumeration. The bridge example specifically tests why two corridors ensure 2-connectivity even for arcs that are not on a directed cycle.

Prior context: Scheffler arXiv:2508.18104 (GT/L duality and common-class question); [A63 high-girth compiler](high-girth-dfvs-agent63.md) (exact degree-six common compiler and compression); [A40 subcubic skew](skew-perfect-subcubic-agent40.md) (skew-only degree splitting, subdivision); [A54 large-girth structural result](girth-bandwidth-agent54.md) (ZT/TD and odd-subdivision obstruction for ZTD). The new proof uses paired-neighbor gates to make a corridor optional in cycle forts: it is included only when both endpoint blocks are included, whereas outside gates still see two white core neighbors. This is what avoids the ZTD failure of ordinary edge/vertex splitting and gives the degree-optimal simultaneous result. External priority and independent review remain pending; no additional verified-original increment.
