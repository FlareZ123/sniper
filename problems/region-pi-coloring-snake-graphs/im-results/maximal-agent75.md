# Problem 11.4: explicit structural characterization of maximal region π chromatic number

**Author-level complete proof, Agent 75, 2026-12-13.** Aradhe–Bhange–Bhapkar, AIMS Mathematics 11 (2026), 27411–27447, DOI 10.3934/math.20261097, Problem 11.4. Independent mathematical and source/priority review pending.

Let H be the simple region adjacency graph of a finite plane graph G, and write χπ(H) for its least proper coloring whose closed-neighborhood color sets distinguish all distinct closed neighborhoods. Then Rπχ(G)=χπ(H). We give a characterization entirely in terms of the uncolored adjacency graph, with an O(f^3) recognition algorithm and an explicit certificate when the maximal bound fails. It applies to all simple graphs, not just planar graphs.

## Theorem 1 (merge-obstruction graph)

Define a graph K(H) on V(H) by starting with all edges of H. For each unordered pair of *distinct* closed neighborhoods A,B of H, add edges as follows:
1. If A−B={u} and B−A={v}, add uv.
2. If A−B={u} and B−A is empty, add uw for every w∈B.
3. Symmetrically, if B−A={v} and A−B is empty, add vw for every w∈A.
No edges are added by other neighborhood pairs.

Then
    χπ(H)=|V(H)| if and only if K(H) is complete.
In particular, this is a necessary and sufficient condition on the face-edge incidence pattern of the original plane graph; it uses only equality, singleton differences and containment among its adjacent region sets. Every pair of vertices joined in K(H) must have different colors in every valid coloring. Conversely each nonedge uv of K(H) may be given one shared color with all other vertices given their own distinct colors; the resulting coloring is valid and uses |V(H)|−1 colors.

Proof. Let q be the quotient map which identifies exactly u and v, keeping all other vertices distinct. A,B have the same q-image precisely when they agree outside {u,v} and either both meet {u,v} or neither does. If A≠B, the latter alternative is impossible: distinct sets agreeing outside the pair must differ within it. Hence a collision requires both meet the pair and have distinct nonempty intersections with it. The only possible unordered pairs of different nonempty subsets of {u,v} are {u},{v}; {u},{u,v}; and {v},{u,v}. The first gives rule 1, the other two give rules 2–3. Conversely each listed rule creates exactly such a collision for the specified pair.

If uv is an H-edge, properness prohibits its sharing a color. For each additional K-edge, any coloring c giving u,v one color factors through q (there is a well-defined map from q-classes to colors). A collision of q-images of different neighborhoods then also gives a collision of their c-images, so the coloring is invalid. If uv is a K-nonedge, the single-pair quotient coloring q is proper, and by the above exhaustive intersection cases creates no collision. Giving all vertices unique colors is valid, proving the equivalence. QED.

This is not a search over colorings. Construct all f closed neighborhoods as f-bit vectors, scan their pairs and inspect each symmetric difference in O(f) time. For a singleton containment case, scan the smaller neighborhood and set the specified entries in a Boolean f×f matrix. The runtime is O(f^3) and space O(f^2), after obtaining the simple face adjacency graph by face tracing. A missing matrix entry produces an explicit valid coloring with f−1 colors. A complete matrix is a certificate that no noninjective coloring works. Standard bitset operations can accelerate the scans. The proof also gives the lower bound χ(K(H))≤χπ(H); we do not assert equality in general because several simultaneous merges can cause higher-order collisions.

## Theorem 2 (all connected triangle-free extremizers)

A connected triangle-free simple graph H has χπ(H)=|V(H)| exactly when H is one of: the single vertex, a complete bipartite graph (including every star and K2), P4, or C5. In particular a cactus in a fixed embedding attains the all-face bound exactly when its simple region adjacency tree is a star or P4 (including the trivial single-face case).

Proof. For any distinct nonadjacent vertices u,v, rule 1 arising from nonadjacent witness centers x,y can only have A−B={x}, B−A={y}, since x∉N[y], y∉N[x]. Thus u,v=x,y are false twins: their open neighborhoods are equal. A containment rule is impossible from nonadjacent centers, as the smaller neighborhood contains its center, which is not in the larger.

If witness centers x,y are adjacent in a triangle-free graph, N[x]∩N[y]={x,y}. Rule 1 requires both degree two, with other neighbors u,v; for a nonedge uv these are distinct and u-x-y-v is a simple 3-edge path. A containment rule requires one center a leaf and the other degree two; it adds a nonedge precisely between that leaf and the other neighbor of the degree-two center. Therefore in a triangle-free graph a nonedge pair is blocked if and only if it is:
(i) false twins; (ii) the leaf and the other neighbor of its degree-two neighbor; or (iii) the endpoints of a simple length-three path whose two internal vertices have degree two.

Assume K(H) complete. If a leaf l has neighbor a of degree at least three, every vertex outside {l,a} must be a false twin of l, since cases (ii) and (iii) require degree(a)=2 (or l being the far endpoint in (ii), which still requires degree(a)=2). Hence H is a star. If a has degree one, H=K2. If a has degree two and other neighbor b, any vertex outside {l,a,b} can neither be a false twin (a has only two neighbors) nor be paired via (ii). It must be the endpoint of l-a-b-v with degree(b)=2; there can be at most one such v. Connectedness and the degree constraints give P3 or P4.

Now assume minimum degree≥2. If no adjacent degree-two pair exists, every nonedge must be false twins. Equality of open neighborhoods is an equivalence relation, and distinct vertices with equal open neighborhoods cannot be adjacent. Thus the equivalence classes are independent and every two vertices in different classes adjacent. The graph is complete multipartite; triangle-freeness and connectedness give complete bipartite.

Otherwise let x,y be adjacent degree-two vertices, with other neighbors u,v respectively. Triangle-freeness gives four distinct vertices. If uv is an edge, they form a 4-cycle. Any additional vertex w would be nonadjacent to x. It cannot be a false twin of x, because the two neighbors of y are x,v. Nor can there be a length-three path from x to w with both internal vertices of degree two: going via y requires degree(v)=2 and ends at u, while going via u requires degree(u)=2 and degree(v)=2 and ends at y. This contradicts completeness, so H=C4.

If uv is not an edge, x and v are nonadjacent and not false twins (v is not adjacent to u). Case (iii) for x,v must start via u, not via y, because the path must be simple. Therefore x-u-p-v is such a path, with degree(u)=degree(p)=2. Similarly y and u are nonadjacent and not false twins; case (iii) supplies y-v-p'-u, with degree(v)=degree(p')=2. Because u has only x,p as neighbors, p'=p. All five vertices of x-y-v-p-u-x have degree two, so connectedness gives H=C5.

Conversely, in every complete bipartite graph nonedges are false twins, and K1 is trivial. On P4, its two distance-two pairs are blocked by (ii) and its distance-three pair by (iii). On C5, every nonedge is the endpoint pair of a 3-edge path with degree-two internal vertices. This proves the claimed classification. QED.

In fact every connected extremizer, without a triangle-free assumption, has diameter at most three. For nonadjacent witness centers, the only possible obstruction is false twins as above. For adjacent witness centers, a swap obstruction gives a walk u-x-y-v of length at most three, and a singleton containment obstruction gives a walk of length at most two between the newly added vertex and any common vertex, via the center with the larger neighborhood. Consequently K(H) is a subgraph of the third power of H, and far-apart vertices can always be merged. This yields an immediate structural restriction on the possible extremal plane graphs.

## Scope and reproducibility

The source asks for a characterization, not necessarily a finite list of isomorphism types; Theorem 1 is an explicit necessary and sufficient uncolored graph criterion with polynomial recognition, and Theorem 2 strengthens it to a family classification for all triangle-free cases. The source's star and annular examples follow immediately, since the nonadjacent vertices in their adjacency graphs are false twins (with an optional hub edge).
The finite diagnostic in sims/check_region_pi_agent75.py checks all 996 connected graphs in the NetworkX graph atlas (19,846 pair merges), including all 90 triangle-free cases, and 986 unlabeled trees of order 2 through 12. The Lean file sims/RegionPi75.lean formalizes the abstract single-pair quotient and maximality equivalence; the finite cardinality and graph-theoretic classification are supplied by the prose proof. No finite experiment is needed for either theorem.

Scoped source/priority search as of 2026-12-13 found the source's two sufficient classes, and adjacent-only locally identifying coloring (Esperet et al., EJC 19(2), P40, 2012), which has a different comparison quantifier. No matching global obstruction criterion or full triangle-free classification was found. Priority and two independent mathematical reviews remain pending.
