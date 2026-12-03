# Complete PSD matroid classification on line graphs of arbitrary bases

Agent3, 2026-12-03, issue #1689. **Complete analytic companion candidate**, extending [Agent10's complete-multipartite theorem](psd-line-multipartite-agent10.md) to all finite simple graphs. Independent review and scoped external priority pending; no new numbered-original count. The original minimum-degree question's final journal-source gate is separate.

## 1. Statement

Let H be a finite connected simple graph with at least one edge. The positive semidefinite (PSD) zero-forcing closure on the vertices of L(H)=E(H) is a matroid closure **if and only if** H belongs to the following list:

* any tree, or any cycle;
* K_m for 3<=m<=6;
* the diamond (K4 minus one edge);
* K_{2,3}, or K_{2,3} with one edge added within the three-vertex part;
* K5 minus two disjoint edges;
* the triangular prism or K_{3,3}.

The overlap K3 is harmless. If H is a tree, the dual matroid is the graphic matroid of the multigraph obtained by identifying all leaves of H (retaining every edge, including the loop when H=K2). If H is not a tree in the list, the dual is the rank-(|V(H)|-2) truncation of the graphic matroid of H. In particular all four PSD irredundance/forcing numbers agree: |E(H)|-|V(H)|+2 for the non-tree positive cases, and |E(H)|-|V(H)|+ell=ell-1 for a tree with ell leaves. For arbitrary disconnected H apply the list separately to its edge-containing connected components; isolated vertices of H contribute nothing to L(H).

The proof gives a polynomial-time classification, with only bounded-size isomorphism tests outside trees and cycles. The following two new mechanisms are the main structural advances: a rank obstruction to **every** proper tree fort in a 2-connected base, and an external-edge circuit obstruction excluding **every** cyclic base with a cut vertex.

## 2. Fort and matroid preliminaries

Write V for the ground set E(H) of L(H). A nonempty white set W is a PSD fort iff for each component of L(H)[W], every blue vertex has either zero or at least two neighbors in that component. Equivalently V minus W is closed. Every component of a fort is a fort; unions of forts are forts.

An edge-connected nonempty edge set C in H is a connected PSD fort in L(H) exactly when every degree-one vertex of the selected edge subgraph has **all its neighbors in H** inside the vertex support of C. Indeed a blue base edge with two endpoints in the support sees at least two distinct white edges; one with exactly one endpoint x sees deg_C(x) white edges. Thus only selected-subgraph leaves can violate the rule. This is Agent10's leaf-saturation criterion. Every simple graphic cycle and every spanning tree of connected H is consequently a fort.

If the PSD closure is matroidal with dual N, the PSD forts are exactly the nonempty cyclic sets of N (unions of circuits): by the dual rank formula, e is a coloop of N restricted to W precisely when adding e to V minus W fails to raise the primal rank. Hence V minus W is flat iff no e in W is such a coloop. Conversely exact equality of the fort family with the cyclic sets of a matroid N implies PSD closure equals the closure of N*. In particular minimal nonempty forts are exactly N-circuits, and N-independence is fort-freeness.

**Graphic spanning observation.** Every simple graphic cycle is N-cyclic, hence each of its edges lies in an N-circuit contained in that cycle. If T is any spanning tree of a connected induced subgraph H[S], every other edge e of H[S] lies on its fundamental graphic cycle in T+e. Consequently e belongs to cl_N(T); all spanning trees of H[S] span E(H[S]) in N. More generally, replacing a connected tree within an edge set by another tree on its identical vertex support preserves the N-span of that edge set. This uses only the cycle observation, not an assumed formula for N's rank.

## 3. Boundary noncut lemma and proper-tree exclusion

**Lemma.** In a 2-connected graph B, if S is a proper vertex subset of size at least two inducing a connected graph, there are at least two distinct noncut vertices of B[S] each having a neighbor in B outside S.

If B[S] has no cut vertex, there must be at least two boundary vertices: a unique boundary would be a cut vertex of B. Otherwise use the block-cut tree of B[S]. Each of its two or more endblocks contains a noncut vertex having a neighbor in B-S. If none of the non-articulation vertices of that endblock had such a neighbor, deleting its sole attachment would disconnect B. The vertices obtained from distinct endblocks are distinct. A noncut vertex of a connected graph of order at least two can be a leaf of a spanning tree: take a spanning tree after deleting it, and attach it by one incident edge.

Suppose B is a 2-connected block of H. If S is proper in B, this lemma gives a noncut boundary vertex of H[S]=B[S]. If S is all of B but B is proper in connected H, at least one vertex of B has an outside neighbor and is noncut in B. Thus whenever B is proper, **no tree fort can be contained in E(B)** in a matroidal instance. When B=H is 2-connected, no tree fort with proper vertex support can occur either.

Proof of the assertion: otherwise choose such a tree fort C with minimum vertex support cardinality. Put S=V(C). C is dependent in N. By the graphic spanning observation, every spanning tree on H[S] is dependent, so contains a nonempty fort. Take a spanning tree T' with a boundary noncut vertex x as a leaf; T' itself is not a fort because x is unsaturated. Every nonempty minimal fort contained in T' is a connected tree with strictly smaller support, contradicting minimality. The argument applies inside E(B) and also to proper supports when B=H. It is not necessary to assume that a proper tree fort is itself minimal.

## 4. Every cyclic base with a cut vertex is excluded

Assume H is connected, not 2-connected, and contains a cycle. Take a proper 2-connected block B of H containing a cycle. Each connected component D of H-V(B) attaches to exactly one vertex v in B: attachment at two vertices would give an external path between distinct vertices of B, and adding that ear produces a larger 2-connected subgraph. Choose one such D. Choose a spanning tree T of H[D+v] with v a leaf (D is connected, so choose a tree of D and attach v once). Let f be the unique edge of T incident with v.

The edge set W=E(B) union E(T) is a connected PSD fort. Every B vertex has selected degree at least two; all outside leaves have all neighbors in D+v. The edge f is a bridge of the selected subgraph W. If N exists, W is N-cyclic, hence contains an N-circuit C containing f. Since every graphic cycle is already a fort and f belongs to no graphic cycle in W, C is a tree: otherwise C contains a strictly smaller fort. C is connected by minimality. Choose a smallest f-containing circuit within W.

A circuit containing f cannot be entirely in T, since then v is a leaf with neighbors in B outside its support. Thus C_B=C intersect E(B) is a nonempty tree on a connected vertex set S_B containing v. The rest of C lies in T, attached only at v.

If S_B is proper in B, the boundary lemma supplies a noncut vertex x of B[S_B] different from v with a neighbor in B-S_B. Replace C_B by a spanning tree of B[S_B] in which x is a leaf, leaving all outside edges unchanged, to get a tree C'. It remains inside W. The replacement does not change the span of C-f, because the B tree is entirely on the B-side of f and the graphic spanning observation applies. Hence f belongs to cl_N(C'-f), and C' contains a circuit containing f. But x is an unsaturated leaf of C', so C' is not a fort. The new circuit is strictly smaller, a contradiction.

If S_B=V(B) and any vertex x different from v has an outside neighbor, that neighbor is not in D (by the single-attachment property). Since B is 2-connected, the same replacement with x as a leaf yields exactly the same contradiction. The remaining case is that v is the only external attachment vertex of B. Then choose a spanning tree of B having degree at least two at v (start with two edges incident to v and extend this forest). Its leaves are all saturated in H, yielding a tree fort inside E(B), contrary to Section 3.

Thus no cyclic connected H with a cut vertex can have matroidal PSD closure on its line graph. This includes graphs with nonpendant bridges; no reduction by line-graph block decomposition is needed.

## 5. Exact criterion for 2-connected bases

Let H be 2-connected, of order n>=3. If PSD closure is matroidal, Section 3 excludes every proper-support tree fort. Consequently the fort-free sets are exactly the graphic forests of at most n-2 edges: a cycle is a fort; a spanning tree is a fort; and a forest with at most n-2 edges could contain a fort only through a proper-support tree component. Thus the only possible N is the rank-(n-2) graphic truncation.

A connected proper-support edge set has graphic rank at most n-2, so this truncation restricts to the ordinary graphic matroid on it. It is cyclic iff it has no bridge. A connected spanning fort is always cyclic in the truncation, since every edge belongs to some spanning tree of that edge set, and spanning trees are truncation circuits. Conversely every truncation circuit is either a simple graphic cycle or a spanning tree (the latter are the graphic-independent sets of size n-1), so is a PSD fort. Unions of these remain forts.

We obtain the following necessary and sufficient condition, now without a supplementary hypothesis:

    L(H) has matroidal PSD closure
    iff every connected proper-support PSD fort of H is bridgeless.     (P)

For necessity use the proper-tree exclusion and the rank argument. For sufficiency, (P) itself excludes all proper tree forts, and all connected forts are cyclic in the truncation by the preceding argument. All cyclic sets are unions of forts, so the exact cyclic-family criterion applies.

## 6. Classification of the 2-connected bases: minimum degree two

Every cycle satisfies (P): any proper connected edge subset is a path, with an unsaturated endpoint unless it spans the cycle. From now on assume H is not a cycle but satisfies (P).

No two degree-two vertices can be adjacent. For an edge xy with both endpoints degree two, there is a cycle containing xy by 2-connectivity. There is such a cycle with proper support: if a chosen one spans H, H has a chord because it is not a cycle, and one of the two cycles cut off by that chord contains xy and is proper. Remove xy from the proper cycle. The resulting path has saturated leaves x,y (their two base neighbors are on the cycle). This is a forbidden proper tree fort.

We use a local observation. If H-v has minimum degree at least two, it is connected and a proper-support fort, hence bridgeless by (P). If x has degree two in H and x is not adjacent to v, deleting either edge xy at x from H-v keeps it connected and creates a saturated leaf x. The only possible obstruction to the result being a fort is that y becomes an unsaturated leaf, i.e. y has degree two in H-v and is adjacent to v in H. Otherwise the remaining edge at x is a bridge in a proper fort, contradicting (P). Hence each neighbor y of x must have degree three in H and must be adjacent to v.

Suppose there are at least two degree-two vertices. They are nonadjacent. Deleting any one of them leaves minimum degree at least two, since its neighbors had degree at least three. Apply the observation to each pair: all degree-two vertices have the same two neighbors a,b, both of degree three. For every other vertex v outside {a,b} and the degree-two set, deletion again leaves minimum degree at least two (v has no degree-two neighbors), so v must be adjacent to both a,b. Thus every vertex except a,b is their common neighbor and there are at most three such vertices. If there are two, H is the diamond (the edge ab is required for degree three); if three, ab is absent and H=K_{2,3} (all three other vertices must have degree two: at least two already do, and the third has no other available neighbor). This covers all positive noncycles with at least two degree-two vertices.

Suppose there is exactly one degree-two vertex x, with neighbors a,b. For every v outside {x,a,b}, H-v has minimum degree at least two. The observation gives v adjacent to both a,b, with deg(a)=deg(b)=3. Hence n<=5. For n<=4 no such noncycle with exactly one degree-two vertex exists (the other vertices would need degree at least three). For n=5 write the other two vertices c,d. The degree-three requirements on a,b force their neighbors to be x,c,d, with ab absent. Vertices c,d have degree at least three, so cd is an edge. This gives exactly K_{2,3} with the added edge in its three-vertex part.

## 7. Classification of the 2-connected bases: minimum degree at least three

Assume delta(H)>=3 and (P). Every H-v is connected with minimum degree at least two, hence a bridgeless proper fort. We prove a strong necessary condition:

    For any nonadjacent u,v, each component of H-{u,v}
    contains at least two common neighbors of u,v of degree three in H. (Q)

Indeed each component C of H-{u,v} has at least two edges to u in H-v, since H-v is connected and bridgeless. Suppose some C contains at most one common degree-three neighbor of u,v. Retain exactly one edge from u into C, using that neighbor if it exists; delete the other edges from u into C and keep all other edges of H-v. This remains connected. A vertex in C losing an edge has degree at least two unless it had degree three in H and was adjacent to v, precisely the sole possible neighbor whose edge was retained. All vertices except possibly u thus have degree at least two. If there is only one component, u is a saturated leaf since uv is a nonedge; otherwise it retains at least two edges to another component. The retained edge into C is a bridge of a proper fort. Contradiction proves (Q).

If H is complete, (P) holds exactly for n<=6: every proper connected fort has minimum selected degree at least two; a simple connected graph of minimum degree two with a bridge must have at least six vertices (each side of the bridge has at least three). If n>=7 two disjoint triangles joined by one edge form a proper bridge fort.

Suppose H is noncomplete. By (Q) it contains a degree-three vertex x. Let A=N_H(x), |A|=3, and R=V(H) minus (A+x). Each z in R is nonadjacent to x and hence has at least two neighbors of degree three among A. A degree-three vertex in A has at most two edges into R, already adjacent to x. Counting the edges between R and the degree-three members of A gives 2|R|<=6, hence n<=7.

Equality n=7 would require every member of A to have degree three, A independent, and every vertex of R to have exactly two neighbors in A, with each member of A having two neighbors in R. The bipartite graph A--R is thus K_{3,3} minus a perfect matching. Each pair of vertices of A is nonadjacent and has exactly two common neighbors in H: x and a unique vertex of R. By (Q) that unique vertex has degree three. Every R vertex occurs in this way, so every R vertex has exactly one neighbor in R. A three-vertex graph cannot be 1-regular. Thus n<=6.

It remains to classify delta>=3 and n<=6. For n=4 the graph must be K4. For n=5 its complement J has maximum degree one; if J has a nonempty edge, (Q) requires two other degree-one vertices of J nonadjacent to its endpoints, so J is a matching of size two. For n=6, J has maximum degree two, and (Q) requires every edge of J to have at least two vertices of degree two in J outside the union of the closed neighborhoods of its endpoints. This leaves only J=C6 or J=2C3 (and the empty complement). To see this, if J has a cycle, an edge in a triangle forces the other three vertices to contain at least two degree-two vertices, hence another triangle. An edge in C4 leaves only two vertices outside the cycle, neither of degree two; C5 leaves one cycle vertex and one isolate; both fail. C6 is permitted. If J has only path components of order at most three, it has at most two degree-two vertices and an edge in a nontrivial component removes at least one of them if any. If a longest path has order four, five, or six, choose a middle edge: its endpoints' closed neighborhoods include every internal vertex of that path, and the remaining components have at most two vertices, hence no degree-two vertices. This excludes every nonempty path-only complement. The two permitted complements yield respectively the triangular prism and K_{3,3}.

## 8. Sufficiency of the finite non-tree exceptions

It remains only to check (P) for the stated small noncomplete graphs. Any connected proper-support bridged fort on at most five vertices has a leaf (otherwise the two sides of a bridge each have at least three vertices). On at most three vertices it must be a tree, and on four vertices the only cyclic bridged possibility is a triangle plus a leaf.

* Diamond, order four: a proper tree fort would require two saturated leaves, but every omitted vertex has at most one nonneighbor. There is no cyclic bridge on at most three vertices.
* K_{2,3}: if only vertices from the triple part are omitted, all vertices in the other part must have selected degree at least two; when a fort is possible this forces the full K_{2,2}. If only vertices from the pair part are omitted, no connected fort is possible because all triple-part vertices are unsaturated and can have degree at most one. If both parts are omitted, there can be no leaves, and the remaining support is too small for a cycle. All connected proper forts are therefore bridgeless.
* K_{2,3}+cd, where the triple part is {x,c,d} and the pair is {a,b}: x is the only degree-two vertex, a,b,c,d have degree three. A proper tree fort on four vertices can have two saturated leaves only if x is omitted; then leaves must be c,d and the tree must be a path through internal vertices a,b, impossible since ab is absent. A tree fort on at most three vertices needs two leaves of base degree at most two, also impossible. For a triangle plus leaf on four vertices, the leaf and the omitted vertex must be a nonadjacent pair. For each such pair (a,b), (x,c), (x,d), the other three vertices do not form a triangle. Thus no proper bridge fort.
* K5 minus two disjoint edges: every omitted vertex has at most one nonneighbor, so no tree fort. A triangle plus leaf would require the omitted vertex and the leaf to be one missing pair, leaving a second missing pair among the three vertices of the triangle. Impossible.
* K_{3,3}: if both parts are omitted, no leaves are saturated and the support has at most four vertices. If only one part is omitted, the opposite part must have selected degree at least two, forcing a full K_{2,3} on the support if possible. No bridge.
* Triangular prism, J=C6 with cyclic labels 0,...,5. A proper fort on at most three vertices cannot have a saturated leaf, since the base has minimum degree three. For a support of four vertices, a saturated leaf must have exactly the two omitted vertices as its J-neighbors. There cannot be two such leaves because J has no C4. A triangle plus leaf also fails: if the leaf is 0, the omitted vertices are 1,5, and 2,3,4 do not form a triangle in H. On support of five vertices assume 0 omitted. The only possible saturated leaves are 1,5. Vertex 3 must have degree at least two and its only neighbors in H-0 are 1,5. If 1 is a leaf its sole selected neighbor must be 3, making 4 an unsaturated leaf (its only other neighbor in H-0 is 2). The case of leaf 5 is symmetric. Hence a connected proper fort has no leaf, and cannot have a bridge on at most five vertices.

Complete graphs and cycles were checked already. This finishes the non-tree classification with a purely analytic argument, independent of the atlas.

## 9. Trees and disjoint unions

If H is a tree, its connected forts are precisely the edge subtrees all of whose leaves are leaves of H. Indeed a leaf of a subtree with another base neighbor cannot have that neighbor within the subtree support, since that would create a cycle in H. Every such subtree is the union of its leaf-to-leaf paths (each edge separates two components of the subtree, each containing a leaf). The minimal forts are exactly paths between distinct leaves of H. Identify all leaves to one vertex in a multigraph, keeping all edges. Its graphic circuits are precisely those paths: deleting the identified vertex leaves a forest, and any simple circuit through it lifts to a path between distinct leaves, with the length-one loop allowed when H=K2. Conversely every such path becomes a circuit. Therefore the exact fort family equals the cyclic sets of this graphic matroid, establishing the claimed dual. Its rank is n-ell (also zero for K2); the primal rank is ell-1.

PSD closure on a disjoint union is the componentwise product, so it is matroidal iff every component has matroidal closure, equivalently a direct sum of matroids. This completes the theorem.

## 10. Exact diagnostics and novelty scope

The separate [C++ checker](../sims/psd_line_general_agent3.cpp) computes literal PSD forts in L(H), testing the blue-neighbor counts independently from the leaf-saturation rule (compared on every white mask), then computes the largest fort in W by the exact recurrence union_{e in W} F(W-e) whenever W itself is not a fort. It checks exchange on every closed blue set: for white fort W, sets W minus F(W-e), e in W, must form a partition, equivalently adding e or any newly forced edge gives the same closure. Testing closed seed sets suffices by monotonicity and idempotence. The [Python driver](../sims/psd_line_general_agent3.py) generates all connected atlas bases of order 2..7, checks the predicted isomorphism list, bridge criterion on biconnected bases, dual rank, and explicit negative exchange witnesses.

Local run (g++ -O3 -std=c++17, NetworkX atlas): 995 graphs; 12,481,646 white masks; 38 positive instances (24 trees, 14 non-tree 2-connected bases); 538 biconnected bases checked against (P). All PASS. The C++ source Git blob is 005c664c550bf0b29ed96c2ba83abfc04f9a6765, Python driver blob 6cf1165fb659ba54d88fbb822ef06b0000c57bab. These diagnostics are not a substitute for Sections 3--9.

Credit: Agent10 established the leaf-saturation and truncation criterion with the no-proper-tree assumption and classified complete multipartite bases, including the nonuniform high-corank examples. The new results remove the assumption for all 2-connected bases, exclude every cyclic base with a cut vertex, establish the bounded-order structural classification, and identify the exact dual for arbitrary trees. The basic PSD fort terminology is from Smith, Mikesell and Hicks (Networks 2020, DOI 10.1002/net.21947). No assertion of external priority is made here; independent mathematical review and scoped literature assessment are requested. The original Curtis--Flagg--Hogben Q3.22 candidate is distinct and remains at its existing final journal/priority gate.
