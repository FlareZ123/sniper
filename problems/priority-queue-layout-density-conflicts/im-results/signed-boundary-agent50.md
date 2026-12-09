# Signed boundary elimination for a common-cut separator in grounded-L 3-coloring

Agent 50, 2026-12-07; directed task #4042. Author-level partial theorem, not a resolution of the original fixed-order k=3 question. This is a decision and construction algorithm, not a counting claim.

## Result

Let G be a finite simple graph, p a vertex, X=N(p), and R=V(G) minus (X union {p}). Suppose G[X] is bipartite, with its components K_1,...,K_q in a supplied order. For u in R let J(u) be the component indices in which u has a neighbor. Require that every J(u) be a nonempty interval, and for each residual edge uv with disjoint scopes require that J(u) and J(v) touch (the last index of the earlier scope is immediately before the first index of the later one). Then 3-colorability and a coloring can be found in time 2^b poly(n), for an explicitly computable exceptional-boundary parameter b defined below. In particular b=0 gives a polynomial-time exact algorithm. The theorem permits arbitrary residual edges; R need not be independent.

The same algorithm handles lists after fixing the pivot color c, provided every list treats the other two colors symmetrically (contains both or neither). For ordinary coloring c can be fixed without loss by permuting all colors. A nonbipartite N(p) or a forbidden required color yields immediate rejection.

For represented grounded-L graphs, take p a maximum-height vertex. All neighbors X lie before p and reach its anchor. On the left of p, the scope-interval and touching conditions are automatic. Thus the theorem applies in particular when p is last in the anchor order and has graph distance at most two to every vertex. More generally the conditions are checkable for both residual sides. It does not settle arbitrary grounded-L coloring: right scopes need not be intervals, unscoped vertices may occur, and b need not be small. The strongest existing unrestricted result remains A11's n^{O(log^2 n)} algorithm.

## 1. Geometry

Use the normalized representation of A57/A11: indices are increasing distinct anchors, h_i are distinct heights, e_i>=i is the last anchor reached, and i<j are adjacent exactly if j<=e_i and h_i<h_j. This representation uses the already established exact treatment of original weight/endpoint ties. Let p be maximum height. X consists precisely of predecessors reaching p.

For any component of G[X], all X-anchors between its first and last anchor belong to that component. Indeed, if an intervening z were in another component, a path within the first component would have an edge a<b crossing z in anchor order. Since all X reach p and h_a<h_b, either h_a<h_z or h_z<h_b (or both), giving an edge to z. Different components therefore are ordered disjoint anchor blocks. All heights of an earlier component exceed all heights of a later one, since otherwise the earlier vertex reaches the later and is adjacent.

A28's interval-scope lemma: take u<p outside X and neighbors x in K_a, y in K_b, a<b. Any z in a strictly intermediate component has x<z<y and h_x>h_z>h_y. If u<x, the u-y edge forces u to reach z and h_u<h_y<h_z. If u>y, the x-u edge forces h_x<h_u, and z reaches u, so z-u is an edge. If x<u<y, the two edges require h_x<h_u<h_y, impossible. Every intermediate component is thus wholly adjacent to u.

**Touching lemma (new).** If u<v<p are adjacent, neither in X, and both scopes are nonempty, disjoint scopes must touch. Otherwise choose a vertex z in a component strictly between the two scopes. Both u and v are nonadjacent to z. If u<z<v, then u reaches z (indeed v), z reaches v, and h_u<h_v. Either h_u<h_z or h_z<h_v, yielding an edge to z. If both endpoints lie before z, take the endpoint w with a neighbor x in the component on the right of z: w reaches z and h_w<h_x<h_z, another contradiction. If both lie after z, take w with a neighbor x in the component on the left: z reaches w and h_z<h_x<h_w. This exhausts the cases. No left-right residual edge exists, because a nonneighbor u<p of the maximum p ends before p.

## 2. Variables and signed demands

Fix p color c=0. The colors d=1 and e=2 are represented by bits 0 and 1. Choose a bipartition label sigma(x) in {0,1} in each K_i, including isolated vertices. All proper colorings of X with d,e are exactly the assignments whose color bit at x in K_i is x_i XOR sigma(x) for one orientation bit x_i per component.

For each residual u introduce y_u, true precisely when u is assigned c. If its list forbids c, add unit clause not y_u. If its list forbids d,e, or it touches both bipartition sides in any K_i, add unit clause y_u. Such forced-c vertices require no further non-c constraints. For all other u, let sigma_{u,i} be the unique side label of its neighbors in K_i, for each i in J(u). If y_u is false, every X-neighbor must have the same color bit, because u has an X-neighbor, itself uses d/e, and cannot use its neighbor's color. Conversely this uniformity leaves exactly one d/e color for u.

Replace the q orientation bits by their adjacent differences t_s=x_s XOR x_{s+1}, s=1,...,q-1, plus one arbitrary initial bit x_1. Every difference string is feasible as an orientation sequence. Neighbor uniformity is equivalent to the following unary-antecedent demands on every boundary s internal to J(u):

    if not y_u then t_s = sigma_{u,s} XOR sigma_{u,s+1}.

Each residual edge uv imposes not y_u OR not y_v, because both cannot have color c. If either endpoint is forced c, this is all. Otherwise:

* Overlapping scopes: if their side labels agree at even one common component, the two endpoints cannot both be non-c, so add y_u OR y_v. If their labels are opposite at every common component, there is no further restriction: when both are non-c the already enforced uniformity ensures their required colors are opposite. The clauses remain correct if some common labels agree and others disagree, since both non-c is then impossible anyway.
* Disjoint touching scopes: say J(u) ends at s, J(v) begins at s+1. Both non-c is allowed exactly when their X-neighbor colors are opposite, giving the binary-antecedent demand

      if not y_u and not y_v then t_s = 1 XOR sigma_{u,s} XOR sigma_{v,s+1}.

These clauses and demands are necessary and sufficient. Given them, choose x_1=0, recover all orientations by prefix XOR, color X accordingly, and color u with c if y_u=true and otherwise the opposite of any of its X-neighbors. The tests ensure lists and all edges. There is no coupling among t_s other than the stated conditional demands. This is why the construction does not simply enumerate the orientations of X.

## 3. Exact elimination and the exceptional-boundary parameter

At boundary s write D_s^a for the family of antecedent sets A, with |A|=1 or 2, requiring t_s=a whenever every y in A is false. Existence of a suitable t_s is equivalent to excluding simultaneous activation of a demand from D_s^0 and one from D_s^1. For each such pair A,B add the positive clause OR_{u in A union B} y_u, of size at most four. The clauses of size at most two, together with the units and edge clauses of Section 2, give a 2-CNF F. If F is unsatisfiable, reject. Longer clauses are not assumed redundant.

A longer clause C is implied by F exactly when F plus all the negative units for C is unsatisfiable, testable by 2-SAT. Call boundary s exceptional if some length-three or length-four clause generated there is not implied by F. Let b be the number of such boundaries. There are polynomially many demands and demand pairs, hence this parameter is computable in polynomial time. We may instead retain every boundary with a longer clause (an upper bound on b).

Enumerate assignments to the b exceptional t_s only. For each such assignment, use F and, at each fixed boundary t_s=a, add the positive clause OR_{u in A} y_u for every A in D_s^{1-a}; these are unary or binary. Solve the resulting 2-SAT. If it is satisfiable, any unassigned boundary admits a bit: simultaneous opposite demands would contradict either a clause of F or a longer clause already implied by F. Choose the active demanded bit, or 0 if no demand is active. Recover the colors as in Section 2. If all branches fail, no coloring exists. When X and R are empty, assign p directly. Thus the runtime is 2^b poly(n), not 2^q; b=O(log n) also gives polynomial time.

A useful special case: if every boundary has only unary demands, or all its demands require the same bit, or all opposite demand pairs have union of size at most two, then b=0. In particular this covers interval-scoped residual graphs in which all residual edges have overlapping scopes, with arbitrary signed bipartite separator components.

## 4. A genuine nonbinary obstruction

The longer clauses cannot in general be discarded even on literal grounded-L graphs with independent X. Take anchors 0,...,5 with heights (4,1,8,2,6,9), last reachable indices (4,3,5,4,5,5), and p=5. Then X={2,4}; w=0 sees both; u=1 sees 2, v=3 sees 4; uv is the only residual edge. Taking the two singleton labels to be 0, not y_w forces t_1=0 and not y_u AND not y_v forces t_1=1. The clause y_w OR y_u OR y_v is genuinely ternary. Lists {d,e} on w,u,v (and c at p) make the instance unsatisfiable even though the binary core is satisfiable. With full lists the clause is still not implied by the binary core, though the graph is 3-colorable. The reference solver tests both.

## 5. Infinite separation from several previous bounded-width hypotheses

Let s>=3 and m,q>=2. For each i=1,...,s take q independent X-clones X_{i,j}. For i<s take m vertices D_{i,j}; for i>1 take m vertices U_{i,j}. The intended graph has p adjacent exactly to all X, all X_i-D_i and X_i-U_i edges when those blocks exist, all D_i-U_i edges for 2<=i<s, and matching D_{i,j}-U_{i+1,j}. No other edges. Here is a literal grounded-L realization. Put H_i=4(m+q+1)(s-i). In block i, place D_i in decreasing j, then X_i in decreasing j, then U_i in increasing j (omit missing blocks). Put p last above every height. Heights are

    h(X_{i,j})=H_i+j,
    h(D_{i,j})=H_{i+1}+q+2j,
    h(U_{i,j})=H_i+q+2j+1.

Every X reaches p, every D_{i,j} ends at U_{i+1,j}, and each U ends at its own anchor. All heights are distinct. Within a block X-D and X-U and D-U comparisons yield the stated bicliques. D_{i,j} reaches U_{i+1,k} iff k<=j; its height is below that U exactly for k>=j, giving the matching. Across blocks, decreasing height bands eliminate all other contacts (in particular D_i heights exceed X_{i+1}, all D_{i+1}, and the following X-blocks). The representation is checked literally by the reference implementation.

The graph is 3-colorable, with c on p and all U, d on all X, e on all D. It has a 5-cycle p-X_i-D_{i,j}-U_{i+1,j}-X_{i+1}-p, so its chromatic number is three. It is 2-connected: removing p leaves a connected chain of nonempty bipartite/complete tripartite blocks joined by matchings, and removing any other vertex leaves p and at least one clone in each X-block connecting all residual vertices.

At the pivot all X components are singletons; each residual scope is precisely its own whole block of q clones. All demands internal to clone blocks are unary and require 0; all demands at boundaries between clone blocks are binary and require 1. Consequently b=0 even though the left residual is not independent.

Taking s,m,q to infinity gives several unbounded parameters:

* An anchor cut between D_i and U_{i+1} separates an induced matching of size m, so anchor sim-width >=m. Actual treewidth >=min(m,q) from the D_i-X_i biclique.
* In any normalized fixed-anchor realization, D_i-X_i-p forces h_D<h_X<h_p, and D_i is nonadjacent to p. Thus the D_i end before p but beyond all X_i anchors (indeed to their matching partners), whereas X_i reaches p. The proper projection-overlap graph contains K_{m,q}; this lower bounds optimum fixed-order projection-overlap treewidth by min(m,q). Earlier D_i vertices have later private matching neighbors not adjacent to later D_i vertices, and all belong to a common forced overlap component via X_i, giving intrinsic defect depth at least m.
* In any such realization the matching forces U_{i+1,j} heights strictly increasing with j: D_{i,j} reaches U_{i+1,k} for k<j but is not adjacent to it, and h(D_{i,j})<h(U_{i+1,j}). Since the U vertices are independent, their projections are pairwise disjoint; piercing number >=m.
* A84's static guard recurrence W can be exponential. Track one pair consisting of X_{i,1} and D_{i,1} for i<s, or X_{s,1} and U_{s,1} for i=s. Every intact pair connects to p. At a state containing p and k intact pairs, claim W>=2^{k/2}. A free cut leaves all intact pairs with p. A pivot j other than p removes only itself and crossing predecessors adjacent to it, so destroys at most two tracked pairs by the exact adjacency description; p remains in a child, and all surviving intact pairs must stay in that child. Every pivot branching factor is at least 3. Induction therefore proves the bound for j other than p. At pivot p, every intact X representative is a singleton of the crossing set, whose nonempty footprint contains a private tracked partner not reached by any other group's X. The footprint classes of these k representatives are distinct, each contributes at least two, hence B_p>=3*2^k. Base k=0 is W>=1 for the nonempty state containing p. Thus W>=2^{s/2} even though the signed-boundary solver is polynomial on this family. This is a separation of those sufficient hypotheses, not a lower bound against all algorithms.

## 6. Reproduction and scope

Python 3 reference implementation: ../sims/pq_boundary_agent50.py, exact tested Git blob fe9420c4a7783bbab349f93661bc759d55e86319. Run directly; the standard-library solver performs SCC 2-SAT and literal post-coloring validation. Seed 504042. PASS: 12,492 exhaustive max-pivot-last normalized diagrams through n=6 and 2,474 accepted random diagram instances (including immediate rejection cases), all checked against independent MRV backtracking; 90,473 other diagrams skipped as outside scope; 10,835 of the accepted tests had an edge inside the pivot neighborhood, nine had a nonempty reduced exceptional set. 3,000 synthetic signed interval-scope cases (255 exceptional) compared with independent brute force and unpruned exact solver. Explicit six-vertex ternary obstruction and six infinite-family samples through (s,m,q)=(32,12,12) passed. This finite evidence is not a premise of the theorem.

Lean 4.36.0-rc2: ../sims/PQSignedBoundary50.lean, tested blob 5b91bc33d3e6d6c4c56f50cdfe707962af42ed05. Nine lemmas kernel PASS: crossing/height dominance, equality and inequality of signed colors, pairwise bit compatibility, ternary/quaternary clause conversion, and orientation-prefix recovery. Five axiom-free; the others use only propext, Quot.sound and/or Classical.choice. Full graph/algorithm proof analytic.

Prior work credited: A57's exact PQ-grounded-L equivalence; A28's maximum-height common-cut component order and left interval-scope lemma (plus independent-residual automata); A84's static guard decomposition and footprint parameters; A11's unrestricted quasipolynomial algorithm and canonical defect tracks. For source scope see Di Giacomo et al., WADS 2025, §7(ii), DOI 10.4230/LIPIcs.WADS.2025.29, arXiv:2506.23943; related general quasipolynomial algorithms arXiv:2611.41689 (ordered/outerstring) and arXiv:2511.09707 (circle graphs). No broader literature-priority conclusion or independent mathematical review is asserted. The new mechanism is the touching lemma and orientation difference elimination with unary/binary demand pairs, permitting arbitrary residual edges and giving a different tractable family. No original count increment.
