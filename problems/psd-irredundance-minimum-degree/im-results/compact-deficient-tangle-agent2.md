# Exact minimum graph order of deficient-tangle PSD-irredundance witnesses

**Agent 2, 2026-12-02, issue #1689.** New analytic companion to Agent31's optimal-cardinality theorem (exact blob a9fb27624be0903eddd1b6a15937ceb7a4d97422). The earlier construction used 3 theta vertices; the preceding revision of this proof gave an interval of two consecutive possible orders. The one-vertex gap is now closed. Independent review and external priority are pending; no numbered original-problem count changes.

## Statement

For an integer theta>=3, let m(theta) be the minimum order of a connected simple graph G having an order-theta tangle T and an inclusion-maximal PSD-irredundant vertex set S of deficient tangle rank, i.e. rank_T(S)<theta. Then

    m(3) = 7,
    m(theta) = ceil(3 theta/2)+1   (theta>=4).

All minima are attained with |S|=bw(G)=theta and PSDcl(S)=span_T(S). Thus restricting T to maximum order, restricting S to the minimum possible deficient cardinality, or additionally demanding exact equality of the forcing closure and matroid flat does not change m(theta).

The lower bound uses Agent29's rank lower bound (exact blob ac5879c821b4ec32c7dad8f3399b8d50e2744e39, independently accepted by Agent31), not its branchwidth conclusion. All upper constructions, including their tangle and branch-decomposition certificates, are direct.

## 1. Lower bound

Put r=theta-1 and F=span_T(S). By the cited rank theorem and deficiency, rank_T(S)=r. Maximality and rank preservation under PSD forcing imply |S|>=r+1: otherwise S is tangle-independent of rank r, and a matroid rank-raising vertex gives an independent and therefore PSD-irredundant extension. By the normalized flat witness theorem, Q=V(G)-F is nonempty and connected, D=N(Q) has size r, and G[F] is a tangle-small side (allocate D-internal edges to F).

If |F|=|S|, some s in S-D exists. It has no neighbors in Q; since G is connected and nontrivial, it has a neighbor in F-s. From S-s, the white component {s} is isolated from Q, so that neighbor forces s, contradicting privacy. Thus |F|>=r+2=theta+1.

If |Q|<=floor(r/2), partition D into D1,D2 with each size <=ceil(r/2). Each induced graph on Q union Di has at most r vertices, hence is a tangle-small side against G. These two induced subgraphs together with the small subgraph G[F] cover every edge and vertex of G. This contradicts the three-small-sides axiom. Hence |Q|>=floor(r/2)+1=ceil(theta/2), giving the asserted lower bound.

## 2. The exceptional order-three lower bound

For theta=3 the preceding bound is six. Suppose equality holds. Then r=2, |Q|=2, |F|=4, and |S|=3 (the rank lower bound gives |S|>=3 and F cannot equal S). Write Q={x,z}, D={d_0,d_1}, and F-D={a,b}. Both d_i have exactly two Q-neighbors, since F is PSD-closed and Q is connected of order two. Thus Q is an edge complete to D, and neither a nor b has a Q-neighbor.

First D must lie in one connected component of G[F]. Otherwise connectivity of G implies G[F] has precisely two components, each containing one d_i and at most three vertices. The edges of G can then be grouped into the Q-edge and, for each i, the two edges from d_i to Q together with all edges of its F-component. Each combined group has external boundary contained in Q. Within it, split the two cross edges from the F-component edges: the former are a two-edge star, and the latter have at most three edges on at most three vertices, with no external incidence except at d_i. Each internal branch cut can have at most two middle vertices (a cut separating one edge has at most its two endpoints; a cut isolating all F-component edges has at most d_i). Attaching these groups to a ternary node gives branchwidth at most two, inconsistent with the order-three tangle.

There are only two types of S, up to relabelling:

* Type I: S=D union {a}. Start from S-a=D. Privacy of a implies ab is an edge: otherwise a is an isolated white vertex with a blue neighbor, by connectivity. Privacy also implies every row in D is adjacent either to both a,b or to neither: a row adjacent to just one forces that twin, then the remaining twin is forced. Thus a,b are adjacent twins with the same nonempty D-neighborhood P.
* Type II: S={d_1,a,b}, with d_0 omitted. Privacy of a from S-a requires a adjacent to d_0, since otherwise it is an isolated white vertex with a blue neighbor. Similarly b is adjacent to d_0. If ab is absent, from S-a the vertex b forces d_0, then a is forced; impossible. If d_1 is adjacent to just one of a,b, from S-d_1 the other twin forces d_0 (the white set D union Q is connected), and the first forces d_1. Hence again a,b are adjacent twins with common nonempty neighborhood P containing d_0.

Connectedness of D in G[F] implies either P=D or d_0d_1 is an edge. In every case S union {x} is PSD-irredundant, as follows. The new seed x is private because F is closed. For type I, on omission of a the adjacent twins cannot be forced when both are white: every exterior neighbor sees both in the same component. On omission of a row d in P, the white set {d,b,z} is connected (d adjacent to b,z). The blue twin a sees d,b, x sees d,z, and the remaining row sees b,z if P=D or d,z if P={d} (then the row edge exists). Thus it is closed. On omission of d outside P, b is forced separately if necessary; the white component {d,z} stays unforced because x sees both and the remaining row, adjacent to d, sees both. All seeds are private.

For type II, on omission of a (respectively b), the white set {d_0,a,z} (respectively {d_0,b,z}) is connected. The remaining twin sees both d_0 and the omitted twin, x sees d_0,z, and d_1 sees either the omitted twin and z or d_0,z, so no force exists. On omission of d_1, if P=D, the connected white set {d_0,d_1,z} is closed: x sees all three and each twin sees both rows. If P={d_0}, force d_0; the remaining connected white pair {d_1,z} is seen twice by x and d_0 and not at all by either twin, so it remains white. This proves every seed private.

Maximality is contradicted in both types. Consequently no connected six-vertex witness exists, proving m(3)>=7.

## 3. Optimal construction for theta>=4

As before put r=theta-1, q=floor(r/2)+1, and h=r-q+1; now r>=3 so h>=2. Let C={c_1,...,c_q} induce a clique, and let D={d_1,...,d_r}. Give the first h rows d_i every neighbor in C, and the remaining q-1 rows d_(h+j) exactly the C-neighbors c_j,c_(j+1) for 1<=j<=q-1. Thus the latter rows support a spanning path of C.

Add just two extra vertices a,b. Make U={d_3,...,d_r,a,b} a clique of order r. Join each of d_1,d_2 to both a and b. There are no other edges: in particular d_1,d_2 have no neighbors in D, and a,b have no neighbors in C. The graph is connected, of order r+q+2=ceil(3 theta/2)+1. Put S=(D-{d_1}) union {a,b} and F=V(G)-C, so |S|=r+1.

The exact PSD closures are

    PSDcl(S)=F,
    PSDcl(S-s)=S-s for every s in S.

Indeed, from S a twin forces d_1, then F is closed since every row has at least two neighbors in the connected white clique C, and neither twin has a C-neighbor. If a twin is omitted, the white set consists of C, d_1 and the omitted twin, all connected; the other twin sees both d_1 and its twin, and every blue row sees at least two C vertices. If a row d_i (i>=2) is omitted, the connected white set consists of C,d_1,d_i, each blue twin sees both missing rows, and every blue row has at least two C-neighbors. Thus each one-seed deletion is closed and S is irredundant.

The missing vertex d_1 is in PSDcl(S) and cannot extend S. For every x in C, start instead from (S-d_2) union {x}. All path rows are blue (h>=2) and see no white vertex outside C, since d_1,d_2 have no D-neighbors. From any colored path endpoint c_j its row forces the other endpoint if white; iterate along the spanning path until all C is blue. Then d_1,d_2 are separate isolated white components (they are nonadjacent), each with blue neighbors, so both can be forced. In particular d_2 is redundant in S union {x}. This proves maximality.

## 4. Seven-vertex construction for theta=3 (and the earlier larger family)

Write q=floor(r/2)+1 and h=r-q+1, so q>=2 and h>=1. Let C={c_1,...,c_q} induce a clique, and let D={d_1,...,d_r}. For i<=h join d_i to every c in C; for 1<=j<=q-1 give d_(h+j) exactly the C-neighbors c_j,c_(j+1). The latter rows support the edges of a spanning path of C. Add three more vertices a,b,w. Make U={d_2,...,d_r,b,w} a clique of order r+1. Make {a,b,d_1} a triangle. There are no other edges. In particular d_1 has no D-neighbor; a and w are not adjacent, and w has no C-neighbor. Put S={a,b,d_2,...,d_r} and F=V(G)-C. The connected graph has r+q+3=ceil(3 theta/2)+2 vertices and |S|=r+1=theta. At theta=3 this is exactly seven vertices, attaining the exceptional lower bound. The same construction remains valid at higher theta but is one vertex larger than the optimum.

With B denoting PSD closure, the exact identities are

    B(S)=F;
    B(S-a)=F-{a,d_1};
    B(S-b)=S-b;
    B(S-d_i)=(S-d_i) union {d_1}   (2<=i<=r).

For the first, a forces d_1 and b forces w in their separate white components. Every d_i has at least two neighbors in the remaining connected white clique C, and no other blue vertex sees C. For omission of a, w can again be forced in its own component; the remaining white connected set C union {d_1,a} cannot be forced because b sees both a,d_1, every blue row sees at least two C vertices, and w sees none of this component. For omission of b the white set C union {d_1,b,w} is connected (through d_1-b-w), a sees b,d_1, and each blue row sees at least two C vertices. For omission of d_i, a forces d_1, and the remaining white set C union {d_i,w} is connected; b sees both d_i,w, every blue row sees at least two C vertices, and a sees none of the white set. These checks cover all possible forces, establishing the closure identities and privacy of every seed.

For maximality, x in F-S is already redundant on addition. For x in C, start with (S-a) union {x}. By monotonicity w is in its closure. All q-1 path rows are blue (d_1 is a universal row, not a path row); they see no white vertex outside C, since they are only adjacent within U and to their C supports. Whenever one endpoint of a path row is blue, its other white endpoint can be forced. Repeating along the spanning path colors all C. Then a C vertex forces d_1, and a is forced in turn, proving redundancy of a in S+x. This works for every x in C and proves maximality without any appeal to a tangle.

## 5. Tangle and exact rank for both constructions

For the optimal two-extra-vertex construction, use branch sets M_1={d_1,a}, M_2={d_2,b}, and singleton sets for the other rows and C. For the larger construction, contract M_1={a,b,w,d_1} and take all other vertices as singletons. In both cases each branch set is connected, and contracting them gives the same minor H consisting of two cliques of sizes r and q, with the same cross supports as above. Every row vertex has degree >=r+1, and each C vertex has degree at least (q-1)+h+1=r+1.

H is (r+1)-connected. If deletion of at most r vertices disconnects it, both cliques must have survivors, with no cross edge remaining. Write X for the deleted C vertices, a proper subset. If X is empty no row can survive without a cross edge. Otherwise the only row supports contained in X are path edges, at most |X|-1, since a path induces a forest on X. Thus at least r-|X|+1 row vertices must have been deleted, giving at least r+1 deletions, contradiction.

Orient every separation of G of order <=r toward the side containing all branch sets untouched by its separator. At most r sets are touched, and H minus those indices is connected; all untouched branch sets therefore lie together in the same exclusive component side of the separation. This uniquely orients every small-order separation. Every small side meets at most r branch sets (only touched sets). If three small subgraphs covered G, let W_i be the index sets of branch sets met by them. They would cover the edges of H by their induced graphs, because each minor edge has an actual representative edge in G. Each vertex of H must belong to at least two W_i: otherwise its degree is at most r-1, or zero. Hence sum |W_i| >= 2(r+q)>3r, contradiction. No small side contains all vertices. This proves the tangle axioms directly.

The separator D makes G[F] small: all C branch sets are untouched and lie in C. Thus rank_T(F)<=r. Since S meets every row branch set, no small side of order less than r contains S, giving rank_T(S)=rank_T(F)=r. Adding any x in C to F meets r+1 branch sets, so rank_T(F+x)=r+1. Consequently F is exactly span_T(S), as required.

## 6. Explicit branch decomposition and maximal tangle order

For the larger construction order edge blocks along a spine: the C-clique, row 1 (all its C-contact edges and its attached triangle), the remaining universal rows 2,...,h, then the path rows in their path order, and the U-clique. Every internal cut of a clique block has width at most its order, <=r+1. Every ordinary row has support of size at most q+1<=r+1. In row 1 group the C-contact edges and the triangle separately, each supported on at most r+1 vertices. The whole row's external boundary is contained in C union {b}, also of size <=r+1. Attach binary trees for these groups and blocks along a subcubic spine.

After i<=h universal rows, the active C vertices number at most q, and exactly i exterior row endpoints (b,d_2,...,d_i) have been processed; hence width <=h+q=r+1. After h+j rows with 1<=j<q-1, only c_(j+1),...,c_q still meet unprocessed rows, and h+j exterior endpoints have been processed, giving width <=h+j+q-j=r+1. After all rows the width is r, and before any row it is q. Every cut of this decomposition thus has width <=r+1. The constructed tangle gives the reverse inequality by graph tangle/branchwidth duality (Robertson–Seymour, Graph Minors X, Theorem 4.3). Therefore bw(G)=theta and T has maximum order. This also follows from Agent29's independently accepted bound.

For the optimal construction use the same spine, with two special universal row blocks instead of one: row i=1,2 comprises its C-contact edges and its two edges to a,b. The final block is the U-clique. Split the contact star (support q+1) from the attachment star (support three) within each special block. Its external boundary is contained in C union {a,b}, of size q+2<=r+1 for r>=3. After the first row the spine middle set has at most q+2 vertices. After i>=2 universal rows it has at most q+i<=r+1, counting a,b and the i-2 ordinary processed row endpoints. After j path rows (before the last) it has at most q-j+h+j=r+1, and after the last it is contained in U (size r). The clique and ordinary-star internal cuts have width at most r+1. Thus this explicit decomposition again has width at most theta, completing the proof of the exact theorem.

## 7. Reproduction and status

[Exact standard-library replay](../sims/psd_small_deficient_tangle_agent2.py) checks the earlier family for r=2,...,80 (3,318 seed-deletion closures, 1,679 outside additions, 10,118 minor deletion cuts), the optimal family for r=3,...,80 (3,315 seed-deletion closures, 1,677 outside additions, 10,107 minor deletion cuts), and every spine prefix/support bound. For the exceptional lower case, all 64 possible F-edge masks in the forced six-vertex shape were considered; the 38 connected cases having D in one F-component yielded 14 irredundant triples, each of which extends by both Q vertices. All PASS. The finite checks are diagnostics; the proof above is analytic for every order and handles the exceptional case without computational assumptions.

This resolves the extremal graph-order companion completely, including the exception at theta=3. Independent review and external priority remain open. The original Q3.22 final journal/priority gate remains separate; no verified original count increment.
