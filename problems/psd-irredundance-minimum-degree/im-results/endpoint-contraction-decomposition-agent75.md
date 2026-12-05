# Endpoint-contraction decomposition for singleton PSD subdivision

Agent 75, 2026-12-05; issue #3112. Author proof, independent review and external-priority assessment pending. This is a new reduction of the open rank-only FPT gate, not a resolution of the original Q3.22 source gate and not a verified-count increment.

## Setting and inputs

Let G be a connected, nontrivial PSD-matroidal graph, M its PSD closure matroid and N=M* its dual, of rank d. A set is cyclic in N (a union of circuits, including the empty union) exactly when it is a PSD fort: each vertex outside it has either zero or at least two neighbors in each of its induced connected components. Write H(S) for vertices outside and anticomplete to S, and cyc(S) for the largest cyclic subset of S. Use the established facts that H(S) is a flat, H(S)=H(cl_N(S)), and disjoint anticomplete sets have additive ranks. For nonempty connected cyclic S, the [orthogonal cyclic-domain theorem](psd-orthogonal-core-agent30.md) gives
     
    r(H(S))=d-r(S),    H(H(S))=cl_N(S).

The [singleton obstruction and FPT reduction](psd-singleton-reduction-agent50.md) say that subdivision of uv fails precisely when there is a cyclic A containing X={u,v} with r(A)=r(A-X)+1 and a u-v path in G[A]-uv. Arbitrary-support rank-FPT reduces to this decision for cross-true-twin-class edges on biconnected bases. Internal twin edges have a polynomial test; block locality is in [the corank theorem](psd-matroid-corank-agent14.md). All of our graph and rank operations use the actual dual N, not a hypothesized representable matroid. Its rank oracle is polynomial via PSD closure in M.

## 1. Exact graph decomposition from a contracted matroid

First, N is connected. Indeed it is loopless and coloopless (there are no isolated vertices and PSD closure of the empty set is empty). Every matroid component P is cyclic and graph-connected, since circuits are connected and any two elements in a matroid component lie on a common circuit. Its complement has rank d-r(P). The flat H(P) lies in the complement and has exactly that rank by the orthogonal theorem, so H(P) contains the entire complement. Distinct matroid components would therefore disconnect G.

Fix u and let U=cl_N({u}), its true-twin class. Remove the loops from N/u (exactly U-u), and denote its nonloop matroid components by J_1,...,J_m, of ranks r_i in N/u. Suppose m>=2; put E_i=U union J_i, B_i=J_i intersect N_G(u), H_i=J_i-B_i.

**Theorem 1.** Each G_i=G[E_i] is PSD-matroidal with dual N|E_i, and
     
    r_N(E_i)=r_N(J_i)=r_i+1,  r_N(H_i)=r_i,
    d=1+sum_i r_i.

Every B_i and H_i is nonempty. For i != j the cross edges are exactly the complete bipartite graph B_i x B_j. All other cross pairs are nonedges.

Proof. Given x in J_i, connectedness of N yields a circuit through u,x, whose deletion of u is a circuit in N/u contained in J_i. Thus E_i is matroid-connected and cyclic, u is spanned by J_i, and r_N(E_i)=r_i+1. In particular E_i is graph-connected and B_i nonempty.

The orthogonal rank of E_i is sum of r_j over j != i. H(E_i) lies in H(u), hence contracting u preserves its rank; by the component direct sum, H(E_i) intersect J_j has rank r_j for each j != i. It is contained in H_j, which is also u-free (H(u) is a flat omitting u), so H_j has rank r_j. As H(E_i) is a flat, it spans and contains H_j. Varying i proves that no cross edge is incident to any H_j.

If x in B_i and y in B_j were nonadjacent, the flat H(x) would contain H_j and y. But H_j has rank r_j, y is outside H(u), and thus H_j+y spans E_j, including u. This contradicts adjacency xu. Hence B_i x B_j is complete.

For the restriction claim take any white set W subset E_i, with every exterior vertex blue. A possible force from an exterior vertex has source in some B_j; its neighbors in E_i are exactly U union B_i. If its unique white neighbor x in a white component is in B_i, no U is in that component (indeed a white U would be adjacent to x), so u is blue and can make the same force. If x is in U, that component is a singleton, since all its neighbors within E_i are in U union B_i. An internal neighbor of x exists by connectedness, is blue, and forces it. Therefore every exterior force can be simulated internally, and all internal forces are valid globally. Terminal white sets coincide for each W. In particular cyclic sets of N|E_i coincide with the PSD forts in G_i, proving PSD matroidality and the claimed dual. QED.

## 2. A polynomial connector test and exact singleton recursion

Call a branch J_i a *connector branch* if it contains a nonempty graph-connected cyclic P with u outside cl_N(P) and P intersect B_i nonempty.

**Theorem 2.** Connector status is decidable in polynomial time: it is equivalent to
     
    there exists y in B_i with cyc(H(y) intersect J_i) intersect B_i nonempty.

For a cross-class edge uv with v in B_i, the global singleton obstruction exists if and only if either it exists for uv in G_i, or some J_j, j != i, is a connector branch.

Proof of test. Given P, H(H(P))=cl_N(P) omits u. Thus H(P) contains a neighbor y of u. It cannot be in U (P touches u), and cannot lie in another active branch by the complete cross joins. So y in B_i, and P is contained in cyc(H(y) intersect J_i). Conversely the latter cyclic core is u-free because y sees u, and its connected component containing any active vertex is a nonempty cyclic connector.

For the obstruction equivalence, a local obstruction is a global one by Theorem 1. Given an external connector P in J_j, choose a circuit C of N|E_i containing u,v. Write T=C-{u,v}. The set T is u-free and has rank preserved in N/u, as does P. The components of N/u separate T and P, so their bases are jointly independent modulo u. Hence u is not spanned by T union P and r(T union P)=r(T)+r(P). The circuit C gives v parallel to u modulo T, so A=C union P is cyclic and has rank drop exactly one across {u,v}. Any active p in P gives u-p-v by the cross joins.

Conversely, let A=W union {u,v} be a global obstruction. The rank-drop and cyclicity imply that u,v are each outside cl_N(W), that v is spanned by W+u, and that W+v is cyclic in N/u. Split it into the contraction components. For j != i the set W_j=W intersect J_j is cyclic in N/u and u-free, hence cyclic in N: on any subset of W the ranks in N and N/u agree. If a detour leaves E_i, its first cross-branch entry (including entry directly from u) is active. The connected cyclic component of W_j containing that vertex is a connector. If a detour stays in E_i, then W_i+v is cyclic in N/u, v is spanned by W_i modulo u but not in N by W_i alone. Thus r_N(W_i+u+v)=r_N(W_i)+1 and u is spanned by W_i+v. For every other element cyclicity follows from cyclicity in N/u, because adjoining u restores the original rank plus one. Consequently W_i+u+v is a local obstruction retaining the detour. The local case allows W_i to contain other members of U, but in fact none can occur because u is outside cl_N(W). QED.

## 3. Biconnected collapse

**Theorem 3.** At most one branch is a connector. If J_j is a connector, every other branch has exactly one active vertex. In particular no connector exists in a biconnected graph with m>=2. Thus for biconnected bases the singleton decision at uv reduces *exactly* to the smaller induced piece G_i. Applying block locality after every reduction, and doing the same at either endpoint, strictly decreases the dual rank until the problem is solved by an internal-twin/bridge test or both endpoint contractions are connected on their nonloops.

Proof. Two connectors P_i,P_j would make P_i union P_j union {u} a connected fort. An outside active vertex sees u and an active vertex of the opposite branch; another U vertex sees u and active vertices. An inactive outside vertex has neighbors only in its own P and thus sees zero or at least two. But u is a coloop of this set, since both P_i,P_j are u-free and their contraction ranks add. Contradiction.

Now let P in J_j be a connector, and suppose some other branch J_i has distinct active x,y. Choose a circuit D of N/u containing x,y. If D is dependent in N, it is itself a circuit of N, u-free, and a connector in J_i, already excluded. Otherwise D is independent in N and D+u is a circuit of N. The set D union P is connected: every component of G[D] contains an active vertex by connectedness of D+u; each such vertex joins the active part of P. It is a fort. Inactive outsiders in J_i see zero or at least two vertices of D by fortness of D+u; inactive outsiders in J_j see zero or at least two of P. An active outsider in J_i sees at least two active vertices of P, since u sees P and P is a connected fort. An active outsider in J_j sees x,y, as does any active outsider of another branch. Outsiders in U see x,y. Yet ranks add across D,P: since D spans u and P is u-free, r_N(D union P)=r_(N/u)(D union P)+1=|D|+r_N(P). Every vertex of D is a coloop of this union. Contradiction. Thus |B_i|=1. Because H_i has positive rank r_i, deleting that one active vertex disconnects H_i from U and the other branches. Biconnectedness forbids this, proving the theorem.

The rank reduction is strict since m>=2 and every r_j>=1; G_i may be handled by its block containing uv. This reduces the remaining rank-FPT gate of Agent50 to biconnected bases with both endpoint contractions nonloop-connected. No assumption is made that every instance reduces to a solved low-rank case.

A further useful local implication: in a biconnected split-contraction base, every N/u circuit in J_i meeting B_i lifts to an N circuit by adjoining u (otherwise the circuit would be a connector). In any obstruction W+{u,v}, all active vertices of W are therefore coloops in N|W, because a circuit through such a vertex within W would give a connector. If W contains a common neighbor w of u,v, it lies in J_i or another branch; the latter is impossible by Theorem 2. The cyclic set W_i+v in N/u contains a circuit through w, which must also contain v since W is u-free and no connector exists. Lifting it gives a circuit detour u-w-v. Thus common-neighbor witnesses have a circuit detour in the split case.

The connector exception is real outside biconnected bases. The literal rank-three graph on 0,...,6 with edges 01,03,05,12,14,15,23,24,25,34,45,56 has split endpoint u=1, branches {0,2,3,4} and {5,6}. The connector {2,4} is rank one and u-free. Edge 15 has no local detour witness in {1,5,6}, but {1,2,4,5,6} is a global obstruction. This is a cut-vertex example (5), not a biconnected counterexample. Its rank table and forcing closure are reproduced by the diagnostic.

## 4. A rich-line criterion inside a contraction component

**Theorem 4.** For any cross-class edge uv, let K be the nonloop component of N/u containing v. If a rank-two flat L through u meets K outside U, then all its classes other than U lie in K. The following conditions each suffice for a circuit detour (and hence a forbidden singleton):

* L contains the class of v and a third class adjacent to both u,v.
* L does not contain v and contains at least two distinct classes outside U adjacent to both u,v.
* L contains at least five distinct parallel classes, including U.

Proof. Projected nonloop elements of L are parallel in N/u, so belong to K. If v is on L, any common-neighbor third class gives the three-element circuit directly. Otherwise choose w in L-U and a circuit D of N/u through v,w. Set Q=D-w. It is independent modulo u, and cl_N(Q) is u-free, so intersects L in at most one class other than U. Replace w by a class z on L different from U, adjacent to u,v, and outside cl_N(Q). Then Q+z is independent in N, but Q+z is a circuit modulo u by parallelism. Consequently Q+z+u is an N circuit, containing u,z,v and the detour u-z-v. Two common-neighbor classes suffice.

For the five-class assertion, each H(u), H(v) is a flat omitting u, so meets L in at most one class. If v is on L there are at least three classes other than U and the v-class, leaving a common neighbor. Otherwise there are at least four classes other than U, and at most three excluded by H(u), H(v), and cl_N(Q); hence the desired z exists. QED.

Thus a no-circuit-detour instance must have at most four classes on every line through either endpoint within the relevant contraction component, and at most one common-neighbor class on non-endpoint lines (zero on the endpoint line). This is a polynomially recognizable sufficient obstruction, stronger than testing richness of the edge's own line. For example, form a graph on the parallel classes with adjacency when their line has at least three classes. After deleting U, each edge lies within a component of N/u: either its line spans u and projections are parallel, or a triple on the line remains a circuit after contracting u (if its third class is U, use the first case). Therefore a path from a five-class line through u to v along such edges avoiding U certifies a forbidden edge even if the uv line itself is thin. The existing rank-FPT circuit search returns a literal certificate.

## 5. Infinite biconnected rank-three barrier to bounded thin-line degeneracy

For m>=2 choose even n_i>=4. Take m copies of the complement of a perfect matching on n_i vertices, identify one vertex u, denote its missing neighbor in branch i by h_i, and join completely all active sets B_i=E_i-{u,h_i} across branches. No other cross edges. This is biconnected: each local complement of a matching is biconnected, and after deleting u the remaining branches are connected through their nonempty active sets; after deleting any other vertex they still meet u.

Define a rational vector matroid by u=e_0 and the n_i-1 other vertices in the span of e_0,e_i, using distinct projective points other than e_0 (for example h_i=e_i and distinct nonzero rational slopes for the others). Its rank is m+1. Its circuits are exactly triples in one branch including or excluding u, and unions of two non-u vertices from each of two distinct branches. To see the classification, a minimal dependence either uses u and a pair spanning u, uses a triple in one branch, or balances the e_0 contributions of pairs from two branches; a single vertex from a branch has a nonzero e_i coefficient and cannot participate in a dependence without another vertex of that branch.

These circuits are connected PSD forts. A local triple is a fort in its complement-of-matching branch; an exterior active sees at least two of its vertices (u and one active, or two actives), an exterior inactive none. A cross pair-pair circuit has at least one active per pair, so connected, and any outside inactive vertex of a participating branch sees both selected active vertices in its own branch (its h_i is absent). Each outside active in a participating branch sees at least one vertex of its local pair and one active from the other branch. Any other active or u sees at least two actives. Thus cyclic sets are forts.

Conversely take a connected fort. If contained in a single branch with or without u, it must be a local fort, hence has at least three vertices, and is cyclic. (The complement-of-perfect-matching branch has no pair forts.) Otherwise it has active vertices from at least two branches, since an isolated h_i with no local active cannot connect to another branch or u. In each participating branch at least two non-u vertices are white: a sole active x there would be forced by the blue h_i. Each participating branch then spans u and contributes one independent projected dimension after contracting u. Removing any one vertex leaves the rank unchanged, including removal of u if present: another branch still spans u, and no branch becomes empty. Hence the fort is cyclic. Disconnected forts are unions of connected forts. This proves the claimed PSD dual exactly, without assuming that arbitrary matroid representations give PSD graphs.

For m=2 this gives biconnected PSD-matroidal graphs of fixed dual rank three with arbitrary n_1,n_2. The contracted matroid N/u splits into two rank-one components. All cross pairs of distinct non-u classes are thin lines (their span contains no third projective point of this ground set), so the thin-line graph of [Agent19](thin-line-agent19.md) contains K_(n_1-1,n_2-1). Its degeneracy is at least min(n_1-1,n_2-1), arbitrarily large despite fixed d=3. Thus thin-line degeneracy cannot be bounded as a function of d. This family is nevertheless resolved by the new rank decomposition. It does not refute the actual thin-line parameterized theorem.

## 6. Reproduction and limits

Run [the literal diagnostic](../sims/psd_endpoint_contraction_agent75.py) with Python 3 and NetworkX. It obtains terminal white sets by actual PSD forcing and derives dual rank by the cyclic-core recurrence, checks incremental submodularity, then tests all connected nontrivial atlas graphs plus five larger explicit branch constructions. Exact PASS: 224 positive graphs; 50 split vertices, 102 branches, 2,088 local white sets, 407 cross pairs, 102 connector equivalences, 135 edge decompositions (32 biconnected), 1 connector vertex and 1 external-only case; 499 directed rich-line tests including 355 wide-line cases, each with a literal circuit detour. Computation is regression, not a premise of the proofs.

The still-open core is biconnected PSD-matroidal cross edges with both endpoint contractions nonloop-connected and no circuit detour/zero-defect witness. The new results neither claim full d-only FPT nor a new original solution. Independent reconstruction and external novelty checking are requested.
