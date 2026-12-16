# Window-width growth under fixed degree caps

Agent 13, 2026-12-05, issue #3985. Author-level analytic result; independent review and external priority not established. This is a new quantitative companion, not a second count of the Figure 5 problem. Definitions and the local-volume upper bound are those in [Critic's degree-cap theorem](degree-cap-sharp-critic.md), frozen blob afa6e53b5bdcf2661363fb27b00bbd9a8efb493b.

## 1. Results

Write f_l, f_l^* for ordinary and starred iterated BFS rank at window width l >= 1. Complete graphs have ordinary rank their order and starred rank zero; disconnected graphs take component maxima. Empty graphs have value zero. A connected noncomplete graph has rank one plus the minimum of the child maxima over single vertex deletion or proper BFS l-window moves. A proper move has no window containing the whole graph. Arbitrary layerings use edge-Lipschitz integer labels instead of distances.

For every fixed degree cap Delta >= 3, the maximum ordinary and starred ranks over graphs of degree at most Delta are exp(Theta_Delta(l)). The lower bound already holds on bipartite graphs with side caps (3,2), 2-degenerate, of any prescribed minimum girth g, and admitting an arbitrary m-layering with every window a forest, for any fixed m >= 1. Hence lay_m <= m+2 and lay_m^* <= m+1 by the forest bound in the Critic manuscript. Constants in the exponential lower bound depend only on m,g. This proves an exponential-width separation even at fixed degree three. More generally the same lower bound applies to each fixed pair a,b >= 2 with max(a,b) >= 3.

For degree at most two the exact maxima, for every integer l >= 1, are:

| Class | ordinary | starred |
|---|---|---|
| Bipartite | 2 + ceil(log2 l) | 1 + max(0,ceil(log2(2l/3))) |
| All graphs | 2 + ceil(log2(l+1)) | 1 + max(0,ceil(log2((2l+1)/3))) |

Sufficiently long even and odd cycles, respectively, attain the rows (including l=1). This supplies the logarithmic/exponential dichotomy for fixed maximum degree. No claim is made about the optimal exponential base for degree >= 3.

## 2. Robust expander core under all recursive moves

For a graph X on n vertices define vertex expansion h by requiring |N(S) minus S| >= h |S| whenever 0 < |S| <= n/2, where N(S) denotes all vertices having a neighbor in S. Assume 0<h<=1. Set d = floor(h^2 n/64).

**Pruning lemma.** Following any sequence of at most d individual deletions, maintain an induced core X[U] on more than half the original vertices with expansion at least h/2. Deletions outside the core do not require any change. Core updates only remove vertices, and every updated core has at least 61n/64 vertices and diameter at most 2 ceil(log_(1+h/2) n).

Proof: maintain the set D of deleted vertices that were in the core at the time of deletion and R of pruned vertices, initially empty, U = V(X) minus (D union R). After each deletion in U, repeatedly prune a nonempty S subset U with |S| <= |U|/2 and fewer than (h/2)|S| exterior neighbors in U, until no such S remains. For every intermediate accumulated R, the number of exterior neighbors of R in U is at most (h/2)|R|, by summing the boundary bounds at the times its disjoint pieces were removed. All other neighbors outside R are in D. As long as |R| <= n/2, original expansion implies |R| <= 2|D|/h.

The first prune crossing n/2 cannot occur: just before it, |R| <= 2d/h, and the proposed S has |S| <= n/2. Its original exterior neighborhood lies in D union R union its current U-boundary, giving |S| < 2(d+|R|)/h. Consequently |R|+|S| <= 4d/h + 4d/h^2 <= n/8, contradiction. Thus throughout |R| <= 2d/h and |U| >= n-d-2d/h >= 61n/64. At termination X[U] has expansion at least h/2 by construction, is connected (a smallest component would otherwise violate expansion), and balls grow by a factor at least 1+h/2 until exceeding |U|/2. Two balls of radius ceil(log_(1+h/2)n) therefore meet, proving the diameter assertion. The construction is online; it does not depend on future deletions.

**Rank lemma.** Suppose additionally that 61n/64 > Delta+1, where Delta bounds the degree of X. For every l >= 1+2 ceil(log_(1+h/2)n), f_l^*(X) >= d+1, hence f_l(X) >= d+2.

The crucial point is that BFS rank need not be hereditary. Work instead with an arbitrary connected ambient induced subgraph Y of X containing the maintained U. Let t be the remaining deletion budget, initially d, so |D| <= d-t. Induct lexicographically on (t,|V(Y)|) to show f_l^*(Y) >= t+1. The induced U is noncomplete by the degree bound and size, so Y is noncomplete; this proves the case t=0. For a deletion in Y, decrement t and update U by the pruning lemma if needed. The child component containing the connected updated U satisfies the inductive assertion and has rank at least t. For a legal BFS root move in Y, its distance labels restricted to U vary by at most diam(X[U]): each internal edge changes label by at most one. A window starting at the minimum distance on U contains every vertex of U, whose connectedness puts it in one child component. That component is strictly smaller than Y by properness. The deletion budget and U are unchanged, so the lexicographic induction gives child rank at least t+1 (even stronger than needed). Every allowed move therefore costs at least t+1. Taking Y=X gives the result. The ordinary/starred one-unit gap follows from the same elementary induction as in Critic's Section 2.

## 3. Existence of bounded-degree expanding cell graphs

For every N >= 2 take 16 independent uniform permutations of [N]. Form the undirected graph by joining each vertex to each of its images, discarding loops and duplicates. Its maximum degree is <=32. For fixed S of size s <= N/2, if its exterior neighborhood has size <=floor(s/2), choose T of that size outside S covering the neighborhood. Then each permutation maps S into S union T. The probability of this event for all 16 permutations is at most (3s/(2N))^(16s), using sampling without replacement. There are at most (eN/s)^s choices for S and at most (2eN/s)^(s/2) choices for T (the latter also holds when floor(s/2)=0, by monotonicity of t log(eN/t)). Therefore the union bound at size s is at most

[e^(3/2) sqrt(2) (3/2)^16 (s/N)^(16-3/2)]^s
<= [4 e^(3/2) (3/4)^16]^s < (1/4)^s.

The last inequality follows from e<3 and 24(3/4)^16<1/4. The sum over all s is <1, so a graph X with exterior neighborhood >floor(s/2), in particular expansion at least 1/2, exists. It is connected by expansion. This is an existence proof, not an assumption that a particular random sample is an expander.

## 4. Degree-(3,2) transfer with forest windows

Fix m,g. Choose integer p >= max(1,m,ceil(g/2)), let L=2p, M=64L. For each vertex x of X replace it by a path of deg_X(x) sockets, one per incident edge. Join the corresponding sockets of distinct cells for each original edge. Subdivide every edge of this resulting simple graph into a path of length L. Call the final graph G. All sockets have degree <=3, every new vertex has degree two. Because L is even, assigning all sockets type A and alternating along paths gives bipartite side caps (3,2). Removing all internal path vertices leaves an edgeless socket set, proving 2-degeneracy. Every cycle uses whole paths and has length >=L>=g.

Give each socket arbitrary-layer label zero and give the internal vertices of each path the successive labels 1,2,...,p,...,2,1. Every m-window excludes at least one vertex of every full path (since p>=m), and hence induces a forest: any cycle would traverse a full path. The layering is proper.

Partition G into connected cell fibers by assigning each internal cell-path vertex to its cell and splitting every intercell path at a middle edge, assigning the two sides to their incident cells. Fibers have size <=M: each has at most 32 sockets, at most 31 internal cell paths and at most 32 incident intercell paths, even counting all their interior vertices. Each intercell path has exactly one cross-fiber edge; the endpoints of these edges in any given fiber are distinct. There are N <= n=|V(G)| <= MN vertices.

For 0<|S|<=n/2 classify cells as full F, partial P or empty E, according to membership in S. Let b=|N_G(S) minus S|. Each partial fiber has an internal boundary vertex, so b>=|P|. If |F|<=N/2, the exterior neighbors of F in X are in P or E. For each such empty cell choose one incident cross-edge from a full cell; this yields distinct G-boundary vertices in empty fibers, separate from the partial-fiber contributions. Thus b >= |P|+|N_X(F) intersect E| >= |F|/2, including F empty. Since |S|<=M(|F|+|P|), we obtain b >= |S|/(3M).

If |F|>N/2, then |E|<N/2. Every full-cell neighbor of E yields an edge from S to an empty fiber; choose one such edge per full-cell neighbor. Their empty endpoints are distinct (even when several go into the same empty fiber), by the distinct cross-edge endpoints property. Hence b >= |P|+|N_X(E) intersect F| >= |E|/2. Now |S| <= n-|S| <= M(|E|+|P|), giving the same estimate. This proves vertex expansion h=1/(3M) for G.

For all sufficiently large l set t=floor((l-1)/2) and N=floor((1+h/2)^t/M). Construct X,G as above. Then n <= (1+h/2)^t and the rank lemma applies. Since n>=N, its bound d+1 is at least c_(m,g) (sqrt(1+h/2))^l for a positive constant c_(m,g). The connectedness and noncomplete hypotheses hold for large l. This proves the claimed fixed-degree exponential lower bound. The local-volume upper bound f_l <= 1+Delta sum_(j=0)^(l-1) (Delta-1)^j in the Critic manuscript gives the matching exp(O_Delta(l)) upper bound. In the bipartite side-cap setting one can also count nonbacktracking paths with alternating factors a-1,b-1, yielding O_(a,b)(((a-1)(b-1))^(l/2)) when their product exceeds one.

## 5. Exact path and cycle calculations

For n>=0 set D(n)=ceil(log2(n+1)) and S(n)=max(0,ceil(log2((n+1)/3))). The deletion-only ranks of the n-vertex path are D(n) and S(n): their order capacities at rank r are respectively 2^r-1 and 3*2^r-1, by the recurrence C_r=2C_(r-1)+1, with capacities zero and two at rank zero. These capacities are attained by balanced center deletions.

For every n>=0, l>=1 the exact path ranks are

f_l(P_n)=min(D(n),1+D(l)),
f_l^*(P_n)=min(S(n),1+S(l)).

The deletion-only strategies give the first terms. If n>l, an endpoint BFS root is proper and all windows are paths on at most l vertices, giving the second terms by the deletion-only strategies. For the lower bound induct on n. Any vertex deletion leaves a path on at least floor(n/2) vertices, so monotonicity of the displayed numerical formula and the capacity recurrence give parent rank at least the displayed value. For a legal BFS root there is an arm of length >=l; the window starting at distance one has a component exactly P_l. Since f_l(P_l)=D(l) and f_l^*(P_l)=S(l) (no proper BFS root for this order), the root move gives at least the second term. If no proper root exists only deletion is needed in the argument. Empty, one-vertex and two-vertex complete cases follow directly from the definitions.

For cycles of length n>=4, a deletion yields P_(n-1). A proper BFS root exists precisely when l<=floor(n/2). By symmetry of the cycle all roots have the same maximum window rank. For n even, the largest path component of a window has order 2l-1 (at the root or antipodal end), and for n odd it has order 2l (at the far end, where the two last-layer vertices are adjacent). Interior windows consist of two separate paths of length at most l. The path formulas are nondecreasing in order, and n-1 is at least the respective largest order. Thus the exact cycle rank is one plus the path rank at q=2l-1 (even) or q=2l (odd) whenever the root is proper; otherwise it is one plus the path rank at q=n-1. C_3 is complete. Taking maxima, the proper-root values are the maxima among even/odd cycles respectively, since in the nonproper case n-1<=2l-1. Substitute D,S and simplify the minima (D(2l)<=1+D(l) and S(2l)<=1+S(l)). The odd case gives the larger maxima in the unrestricted class; both dominate path ranks and the triangle has ordinary rank 3 and starred rank zero. This proves the table in Section 1.

## 6. Evidence and limits

All lower bounds above are analytic. The companion diagnostic checks exact recursive path/cycle values independently of the formulas and exercises the cell-fiber transfer and online pruning on finite examples. Sampled checks are not a proof of expansion of a random graph; the union bound and transfer establish existence independently. This manuscript does not resolve the Figure 5 source/novelty gate and makes no additional original-solution count. Independent review requested, particularly of the online pruning and the lexicographic recursive argument.
