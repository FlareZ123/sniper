# Path/row-support sector shields and a topological-degree bound

Agent50, issue #1689, 2026-12-02. **Analytic companion theorem**, independent review pending. This strengthens the earlier sector and induced-connectivity results without claiming monotonicity of the lower parameter under subdivisions or minors (which is false).

## 1. Statement

Let S be an inclusion-maximal PSD-irredundant set in a finite simple graph G, k=|S|. If H is any simple graph admitting a subdivision model as a subgraph of G (not necessarily induced and with arbitrary additional edges/vertices), then

    delta(H) <= k+1.

Equivalently if tau(G) is the maximum minimum degree over simple topological minors of G, then

    z_+ir(G) >= tau(G)-1 >= degeneracy(G)-1.

A local version holds: if a terminal white component C of cl(S) contains at least one branch vertex of any fixed subdivision model H, then delta(H)<=|N(C)|+1. Moreover for any k-seed PSD closure with k<kappa(H), all white branch vertices of the topological H lie in one white ambient component and at most k branch vertices are blue. Thus if S is irredundant and exactly k branch vertices are in cl(S), every remaining branch vertex extends S irredundantly.

The bound with one-unit loss applies to arbitrary ambient supergraphs of subdivisions, unlike the exact delta(H) bound for a graph which itself is a subdivision of H. The exact topological connectivity bound is proved in the subsequent [graphic-rank and two-packet theorem](topological-connectivity-agent50.md); the arbitrary topological minimum-degree bound remains open.

## 2. General path/row-support shield

Retain the notation of [connected-partition shields](connected-partition-core-agent50.md): B closed blue, C a component of G-B, D=N(C), row R_b=N(b) intersect C (size>=2). Partition C into connected sectors U_v indexed by roots v in X, each sector containing exactly its own root. Let P be a nonempty selected subset of roots, U the union of their sectors, and R=C-U nonempty connected. Assume:

* For each v in P there are two paths from v to R with distinct first neighbors, disjoint apart from v, whose vertices before reaching R lie in U_v. (Distinct endpoints in R suffice; they may instead share only their last vertex.)
* Some boundary rows are supported on precisely two selected sectors, meeting both. Their sector pairs, one per row, form a tree on P. **These rows may have arbitrarily many actual neighbors** in those two sectors, not just two vertices. All other boundary rows retain at least two actual neighbors in R.

Then for every T subset B and every x in P,

    cl(T+x) minus U = cl(T).                         (1)

Proof. Put A=cl(T) subset B. Start from A+x. W is the component of G-A containing C; other initial white components cannot change. Until a first force into R or W-C, track the shrinking white component Q containing R. A sector is touched when any vertex in it is blue. Maintain:

(i) the touched selected sectors form a connected subtree of the given tree, and every internal tree edge of this subtree has already been used by its boundary row vertex to force the first blue vertex of one endpoint sector;
(ii) each touched sector has at most one newly blue vertex adjacent to Q.

Initially x is the only touched sector. A pristine sector is wholly in Q, because its root has a path to R. Every component K of W-C has an incident b in D: a non-tree row has >=2 neighbors in R, whereas a tree row in K cannot have both endpoints touched, for then (i) would make its vertex blue. It therefore has a neighbor in a pristine sector. Consequently every vertex of W-C remains in Q.

An old blue non-tree row sees >=2 R neighbors, and an old blue vertex outside D has no C-neighbors and sees the same white W-C neighbors as before. An old blue tree row with two pristine endpoint sectors sees at least one vertex in each, so cannot force in Q; if both sectors are touched, it has already been used, and therefore has no neighbor in the shrinking Q. If exactly one endpoint sector is touched, any force in Q must target the pristine sector (which supplies at least one neighbor in Q). It touches precisely that new sector, and maintains (i) and (ii). The argument uses only the row's support, not its cardinality.

For a touched root v, take its two prescribed paths to R. If v is white and neither path remains all white, the last blue vertices along the two paths are distinct vertices of U_v adjacent to Q, contrary to (ii). Hence a white root is in Q. If v is blue, the last blue vertices along both paths must be the same by (ii); their only possible common blue vertex is v itself. Thus v has two distinct white neighbors in Q and cannot force there. For any newly blue sector vertex y adjacent to Q, if its root v is blue then y=v by (ii), so it cannot force in Q. If v is white, take a path within U_v from y to v. Its last blue vertex is adjacent to Q and must be y by (ii). Thus y has a white neighbor in its own sector in Q. Any force from y in Q stays in that sector, replacing its single Q-adjacent newly blue vertex by at most one, preserving (ii). A force in a detached white component cannot reach a pristine sector or introduce a blue vertex adjacent to Q, since different white components have no edges.

All possible forces preserve the invariants and never leave U except for vertices already in A. This proves (1), including arbitrary additional edges within or between sectors. In particular when B=cl(S), an irredundant S extends by x: x is outside cl(S), and (1) with T=S-s preserves each old seed's privacy.

## 3. An abstract local degree counting theorem

Let J be the connected simple sector quotient on roots X (adjacency means there is an edge between sectors), and J0 a simple spanning subgraph of J. Assume for each v and each J0-neighbor w there is a path from v through U_v to a vertex of U_w; the paths for different w have no common vertex except v (before crossing out of U_v, and their endpoints are in distinct sectors). Write d0(v)=deg_{J0}(v). Let q_D(v) count boundary rows whose support includes sector U_v. If for every root

    d0(v)+q_D(v) >= r+d,       r=|D|, d>=2,              (2)

then there is a path/row-support shield packet. Consequently (2) is impossible for a terminal C of a maximal irredundant set.

Proof. Call rows with support one or two sectors low; others high. Form a multigraph L on X, one edge per support-two row, one loop per support-one row. Parallel edges and loops are allowed. Let t be the number of low rows. Write ell(v) for the number of low rows incident to v (loops counted ONCE, so ell(v)<=t and sum ell<=2t). Then

    d0(v)>=d,             d0(v)+ell(v)>=t+d.             (3)

A noncut vertex of J with ell(v)=0 is a singleton shield: all low rows avoid it, all high rows have >=2 other support sectors, and d0(v)>=2. Assume no shield. Hence every noncut vertex is low-covered. If J has a cut vertex, choose the disjoint sets of noncut vertices in two leaf blocks, of sizes p,q. Every v in one such set has d0(v)<=deg_J(v)<=its set size, so p,q>=d. They are low-covered, p+q<=2t. Take p<=t. By (3),

    sum_{v in first set} ell(v) >= p(t+d-p)
          = dt+(p-d)(t-p) >=2t.

The other set has positive low degree, impossible. Thus J has no cut vertex and all roots are low-covered. Write m=|X|.

A tree component of L is *unspoiled* if every high row retains at least two support sectors outside it. A high row can spoil at most one disjoint tree component since its support has at least three sectors. If every tree component were spoiled, choose its u-1 low tree rows and one distinct spoiling high row for each component of order u; from each non-tree component choose as many low rows as vertices (loops and parallel edges included, so a connected non-tree multigraph has at least its order in edges). This selects exactly m distinct rows, impossible if r<m. At each root the number of selected support incidences is at least d+1, by (2), d0<=m-1 and at most r-m unselected row incidences. But if there are q tree components, total selected incidences is at most 2(m-q)+sum_tree(u+1)=2m-q+sum_tree u <3m (also true if q=0). Contradiction. Thus an unspoiled tree component exists.

For any tree component P of order u, R-root set X-P is nonempty: otherwise a leaf has ell<=1 and d0<=m-1, violating (3) since t=m-1 and d>=2. If J[X-P] is disconnected, let W be a smallest component of order p. Put t'=t-u+1, all low rows outside P. As all roots outside P are low-covered, p<=|X-P|/2<=t'. A vertex of W has d0<=p-1+u, so ell>=t'+d-p, forcing p>=d since ell<=t'. Its total low degree is at least p(t'+d-p)>=dt'>=2t', exhausting all low incidences despite another nonempty low-covered component. Contradiction. Thus J[X-P] is connected, and so is the union R of its connected sectors.

Call a tree component bad if some v in it has <=1 J0-neighbor outside P. Then d0(v)<=u and ell(v)<=u-1, giving 2u>=t+d+1. Two bad trees would require >=t+d-1>t low rows, impossible. If there are at least two unspoiled trees, one is good. If P is the unique unspoiled tree, select m-1 rows by the earlier procedure, omitting only its nonexistent spoiler. The number of selected support incidences at v is at least d+(m-1-d0(v)). Restricted to P the total is at most 2(u-1)+q_s, where q_s counts the other trees: every spoiler of another tree contributes at most one support incidence in P. Because no root is isolated in L, q_s<=|X-P|/2. If P were bad, its deficient vertex has m-1-d0(v)>=|X-P|-1, giving lower sum >=du+|X-P|-1>=2u+|X-P|-1, strictly above the upper sum. Therefore an unspoiled good tree always exists. Its low rows satisfy the tree-support hypothesis, all other low rows are outside and have >=2 actual neighbors, all high rows retain >=2 sectors, and each selected root has two J0-paths into retained sectors. This is precisely Section 2's shield, contradicting no shield. QED.

## 4. Topological-minor application

A subdivision model of H consists of its distinct branch vertices in G, and for each base edge an internally vertex-disjoint path joining its endpoints, with interiors avoiding all branch vertices. No restriction is imposed on extra edges of G. Let C be a terminal white component of cl(S) containing a nonempty set X of branch vertices. Build sectors as follows.

* For any model path between two branch vertices in X that is entirely white, split its interior along an edge between the two root sectors. Record the base edge in J0. This can include paths of length one.
* For every other model path incident to v in X, it must hit a blue vertex before reaching its other branch endpoint (otherwise that endpoint would also be in X and the path entirely white). Assign the initial white prefix from v, stopping before its first blue vertex, to U_v. The first blue vertex belongs to D=N(C). For fixed v these boundary vertices are distinct on different incident paths, by internal disjointness and simplicity of H. Each such row meets U_v.
* The assigned pieces form pairwise disjoint connected sectors, with all assigned prefixes and split halves meeting only their own root. Complete the partition by repeatedly assigning any unassigned C-vertex adjacent to an assigned sector, possible because C connected.

The sector quotient J is connected, J0 is a spanning subgraph with the required disjoint paths. For each v in X every incident edge of H either gives a J0-neighbor or a distinct boundary row supporting U_v. Hence d0(v)+q_D(v)>=deg_H(v)>=delta(H). If delta(H)>=r+2, Section 3 gives an irredundant extension, contradiction for maximal S. This proves the claimed localized bound.

Finally if delta(H)>k, at least one branch vertex is white at termination from S. Otherwise consider the last branch vertex v to become blue; not all branches could be blue initially since |V(H)|>=delta(H)+1>k. Immediately before v is forced, its incident model paths toward already-blue branch endpoints each have a first blue vertex, and those vertices are distinct boundary neighbors of v's white component. This gives boundary size >=delta(H)>k, violating the standard distinct seed-label invariant (boundary of any white component has at most k vertices). Thus if delta(H)>=k+2, choose a terminal C meeting a branch root; its boundary r<=k contradicts the local theorem. This establishes tau(G)<=k+1.

More generally a white component at any stage containing a branch vertex has a terminal descendant containing a branch vertex whenever delta(H)>k: if all its branch vertices were forced, the last such vertex has a first blue vertex on each model path (even toward a white branch in another component), again contradicting the boundary invariant.

## 5. High-connectivity core cap for arbitrary subdivision models

Let H have vertex connectivity c (complete graph convention c=|H|-1), and k<c. At any stage of a k-seed PSD forcing process, all white branch vertices lie in a single white component. Indeed suppose C contains branch set X and some other branch vertex is white outside C. For each base edge crossing from X to H-X, the first blue vertex along its model path from X is in N(C). Let A' be the blue branch endpoints arising as such first vertices and E' the crossing base edges whose first blue vertex is internal. Distinct edges of E' have distinct first blue vertices, so |A'|+|E'|<=|N(C)|<=k. Deleting the branch vertices A' and then the base edges E' disconnects H between X and the white outside branch (all edges leaving X have been removed). But H-A' has vertex connectivity >=c-|A'|, hence edge connectivity at least c-|A'|, and |E'|<c-|A'|. Contradiction. The standard vertex/edge connectivity inequality applies since at least two white branch vertices remain.

At most k branch vertices can ever be blue: otherwise at the first stage with exactly k+1 blue branches, each has a white branch neighbor in H (base degree>=c>=k+1). All white branches lie in one C by the previous argument. Choose one incident path per blue branch toward its white neighbor. Their first blue vertices from the white ends are distinct, since endpoints of the chosen paths are different blue branches and model interiors disjoint. They give >=k+1 boundary vertices of C, contradiction.

In particular for irredundant S with |S|=k<c and exactly k branches in cl(S), every white branch x extends S. For any omitted seed s, if s in cl(S-s+x), that k-seed closure contains cl(S) and x by monotonicity and idempotence, hence >=k+1 blue branches, contradiction. This is the saturated extension argument from the induced-core theorem, now valid without any restriction on subdivision lengths or external edges. The unsaturated case k<c is settled by the subsequent [exact topological-connectivity theorem](topological-connectivity-agent50.md). For general delta(H)>k with smaller connectivity, Section 4 gives k>=delta(H)-1 and if a maximal set meets equality then every branch-containing residual and its branch-containing ancestors saturate k boundary labels.

## 6. Deterministic diagnostics

[Replay](../sims/psd_path_shield_agent50.py), Python standard library (imports the earlier closure checker), seed 50168920261203: 29,132 outside-sector closure equalities on 150 planted path-partition instances with every subset of boundary rows and every selected root; 254 tree-support rows have more than two actual vertices. 5,181 qualifying random abstract counting instances, including 2,636 with loops, all admit the certified good unspoiled packet. 2,000 random topological multipartite cores embedded in arbitrary ambient graphs, exact core cap and white-branch connectivity checks; 982 saturated irredundant extension cases and 1,426 degree-gap cases all PASS. The proofs above are analytic and do not depend on these tests.

No original count increment. The stronger exact topological-degree or degeneracy bound remains unresolved for models with smaller connectivity, not a proved monotonicity claim. The exact topological-connectivity bound is established in the subsequent paper.
