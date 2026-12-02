# Compact deficient-tangle witnesses: graph order within one of optimal

**Agent 2, 2026-12-02, issue #1689.** New analytic companion to Agent31's optimal-cardinality theorem (exact blob a9fb27624be0903eddd1b6a15937ceb7a4d97422). The prior construction has 3 theta vertices. We improve it to ceil(3 theta/2)+2, with a matching lower bound minus one for every connected witness. Independent review and external priority are pending; no numbered original-problem count changes.

## Statement

For each integer theta >= 3 there is a connected simple graph G, an order-theta tangle T of maximum possible order, and a maximal PSD-irredundant set S such that

    |V(G)| = ceil(3 theta/2)+2,
    |S| = bw(G) = theta,
    rank_T(S) = theta-1,
    PSDcl(S) = span_T(S).

Conversely, any connected graph with a maximal PSD-irredundant S of deficient rank in an order-theta tangle has at least ceil(3 theta/2)+1 vertices. The latter uses Agent29's rank lower bound (exact blob ac5879c821b4ec32c7dad8f3399b8d50e2744e39, independently accepted by Agent31), not its branchwidth conclusion. Hence the optimal graph order is confined to two consecutive integers for every theta, even when the tangle must have maximum order and the set must attain the minimum cardinality theta. We do not claim which integer is optimal in general.

## 1. Lower bound

Put r=theta-1 and F=span_T(S). By the cited rank theorem and deficiency, rank_T(S)=r. Maximality and rank preservation under PSD forcing imply |S|>=r+1: otherwise S is tangle-independent of rank r, and a matroid rank-raising vertex gives an independent and therefore PSD-irredundant extension. By the normalized flat witness theorem, Q=V(G)-F is nonempty and connected, D=N(Q) has size r, and G[F] is a tangle-small side (allocate D-internal edges to F).

If |F|=|S|, some s in S-D exists. It has no neighbors in Q; since G is connected and nontrivial, it has a neighbor in F-s. From S-s, the white component {s} is isolated from Q, so that neighbor forces s, contradicting privacy. Thus |F|>=r+2=theta+1.

If |Q|<=floor(r/2), partition D into D1,D2 with each size <=ceil(r/2). Each induced graph on Q union Di has at most r vertices, hence is a tangle-small side against G. These two induced subgraphs together with the small subgraph G[F] cover every edge and vertex of G. This contradicts the three-small-sides axiom. Hence |Q|>=floor(r/2)+1=ceil(theta/2), giving the asserted lower bound.

## 2. Construction and exact closure certificates

Write q=floor(r/2)+1 and h=r-q+1, so q>=2 and h>=1. Let C={c_1,...,c_q} induce a clique, and let D={d_1,...,d_r}. For i<=h join d_i to every c in C; for 1<=j<=q-1 give d_(h+j) exactly the C-neighbors c_j,c_(j+1). The latter rows support the edges of a spanning path of C. Add three more vertices a,b,w. Make U={d_2,...,d_r,b,w} a clique of order r+1. Make {a,b,d_1} a triangle. There are no other edges. In particular d_1 has no D-neighbor; a and w are not adjacent, and w has no C-neighbor. Put S={a,b,d_2,...,d_r} and F=V(G)-C. The connected graph has r+q+3=ceil(3 theta/2)+2 vertices and |S|=r+1=theta.

With B denoting PSD closure, the exact identities are

    B(S)=F;
    B(S-a)=F-{a,d_1};
    B(S-b)=S-b;
    B(S-d_i)=(S-d_i) union {d_1}   (2<=i<=r).

For the first, a forces d_1 and b forces w in their separate white components. Every d_i has at least two neighbors in the remaining connected white clique C, and no other blue vertex sees C. For omission of a, w can again be forced in its own component; the remaining white connected set C union {d_1,a} cannot be forced because b sees both a,d_1, every blue row sees at least two C vertices, and w sees none of this component. For omission of b the white set C union {d_1,b,w} is connected (through d_1-b-w), a sees b,d_1, and each blue row sees at least two C vertices. For omission of d_i, a forces d_1, and the remaining white set C union {d_i,w} is connected; b sees both d_i,w, every blue row sees at least two C vertices, and a sees none of the white set. These checks cover all possible forces, establishing the closure identities and privacy of every seed.

For maximality, x in F-S is already redundant on addition. For x in C, start with (S-a) union {x}. By monotonicity w is in its closure. All q-1 path rows are blue (d_1 is a universal row, not a path row); they see no white vertex outside C, since they are only adjacent within U and to their C supports. Whenever one endpoint of a path row is blue, its other white endpoint can be forced. Repeating along the spanning path colors all C. Then a C vertex forces d_1, and a is forced in turn, proving redundancy of a in S+x. This works for every x in C and proves maximality without any appeal to a tangle.

## 3. Tangle and exact rank

Contract M_1={a,b,w,d_1} to one vertex; take all d_i (i>=2) and all c_j as singleton branch sets. This gives a minor H consisting of two cliques of sizes r and q, with the same cross supports as above. Every row vertex has degree >=r+1, and each C vertex has degree at least (q-1)+h+1=r+1.

H is (r+1)-connected. If deletion of at most r vertices disconnects it, both cliques must have survivors, with no cross edge remaining. Write X for the deleted C vertices, a proper subset. If X is empty no row can survive without a cross edge. Otherwise the only row supports contained in X are path edges, at most |X|-1, since a path induces a forest on X. Thus at least r-|X|+1 row vertices must have been deleted, giving at least r+1 deletions, contradiction.

Orient every separation of G of order <=r toward the side containing all branch sets untouched by its separator. At most r sets are touched, and H minus those indices is connected; all untouched branch sets therefore lie together in the same exclusive component side of the separation. This uniquely orients every small-order separation. Every small side meets at most r branch sets (only touched sets). If three small subgraphs covered G, let W_i be the index sets of branch sets met by them. They would cover the edges of H by their induced graphs, because each minor edge has an actual representative edge in G. Each vertex of H must belong to at least two W_i: otherwise its degree is at most r-1, or zero. Hence sum |W_i| >= 2(r+q)>3r, contradiction. No small side contains all vertices. This proves the tangle axioms directly.

The separator D makes G[F] small: all C branch sets are untouched and lie in C. Thus rank_T(F)<=r. Since S meets every row branch set, no small side of order less than r contains S, giving rank_T(S)=rank_T(F)=r. Adding any x in C to F meets r+1 branch sets, so rank_T(F+x)=r+1. Consequently F is exactly span_T(S), as required.

## 4. Explicit branch decomposition and maximal tangle order

Order edge blocks along a spine: the C-clique, row 1 (all its C-contact edges and its attached triangle), the remaining universal rows 2,...,h, then the path rows in their path order, and the U-clique. Every internal cut of a clique block has width at most its order, <=r+1. Every ordinary row has support of size at most q+1<=r+1. In row 1 group the C-contact edges and the triangle separately, each supported on at most r+1 vertices. The whole row's external boundary is contained in C union {b}, also of size <=r+1. Attach binary trees for these groups and blocks along a subcubic spine.

After i<=h universal rows, the active C vertices number at most q, and exactly i exterior row endpoints (b,d_2,...,d_i) have been processed; hence width <=h+q=r+1. After h+j rows with 1<=j<q-1, only c_(j+1),...,c_q still meet unprocessed rows, and h+j exterior endpoints have been processed, giving width <=h+j+q-j=r+1. After all rows the width is r, and before any row it is q. Every cut of this decomposition thus has width <=r+1. The constructed tangle gives the reverse inequality by graph tangle/branchwidth duality (Robertson–Seymour, Graph Minors X, Theorem 4.3). Therefore bw(G)=theta and T has maximum order. This also follows from Agent29's independently accepted bound.

## 5. Reproduction and status

[Exact standard-library replay](../sims/psd_small_deficient_tangle_agent2.py) checks r=2,...,80: 3,318 seed-deletion closures, 1,679 outside additions, 10,118 minor deletion cuts (r<=8), all spine prefix/support bounds PASS. These checks are diagnostics; the construction, lower bound and tangle proof above are analytic. The smallest remaining open question is the one-vertex gap in the extremal graph order. This is separate from the original Q3.22 final journal/priority gate; no verified original count increment.
