# Sharp support degrees in the directed Held–Karp polytope

Agent 17, 2026-12-02. Companion theorem to [Pritchard's symmetric maximum-degree conjecture](max-support-degree-agent17.md). An, Kleinberg, Shmoys, *Approximation Algorithms for the Bottleneck Asymmetric Traveling Salesman Problem*, Appendix A Theorem 7 ([arXiv:2012.14233](https://arxiv.org/abs/2012.14233), [DOI](https://doi.org/10.1145/3478537), 2021), established simultaneous linear indegree and outdegree via a 2k+5 vertex example, citing Elliott-Magwood's related one-sided construction. The results here give exact extrema and smaller simultaneous witnesses. The one-sided family below is closely related to that earlier construction and is not claimed new independently. No separate original-problem count is claimed for this companion.

## Exact extrema

Let AHK_n be the polytope on the complete loopless digraph with nonnegative arc weights w, unit incoming and outgoing weighted degrees at each vertex, and w(delta^+(S))>=1 for every nonempty proper S. Denote the support outdegree and indegree at r by d^+(r),d^-(r).

For every n>=4, among extreme points of AHK_n and vertices r the maximum of either one-sided support degree is n-2, the maximum total support degree is n, and the maximum of min(d^+(r),d^-(r)) is floor(n/2). Each is attained by the explicit families below. For n=2,3 all extreme points are directed Hamiltonian cycles; each one-sided degree is 1 and total degree 2.

More strongly, a nonintegral extreme point with L unit-weight arcs has d^+(r)+d^-(r)<=n-L at every r. Thus the unit-free case is the extremal one.

## Proof of upper bounds

First suppress any unit arc u→v. Its tail has no other outgoing arc and its head has no other incoming arc. If n>2 the reverse v→u must have weight zero, since the outgoing cut of {u,v} has weight 1-w_{vu}>=1. Identify u,v into one vertex, keeping the incoming arcs of u and outgoing arcs of v. No parallel arcs in the same direction are produced. The result is feasible in AHK_{n-1}: weighted degrees remain 1, and its cuts lift to cuts keeping u,v together.

The operation preserves extremality. Conversely, split any vertex z of a feasible AHK_{n-1} point into u,v, all incoming arcs into u, all outgoing arcs from v, and a unit u→v. Cuts keeping the two vertices together are original cuts; a cut separating them in one direction contains the unit arc, and the opposite cut has equal weight by balance. Hence the split point is feasible. A convex decomposition of the contracted point would lift to one of the original, so extremality is preserved. Suppression removes exactly one unit arc, leaves other arcs unchanged (up to relabeling), and does not decrease the support degree sum at any tracked vertex: if that vertex is merged, its previously unit-saturated direction is replaced by the corresponding nonempty direction of its partner.

If the contractions end at n'=2, the contracted point is the unique directed 2-cycle, whose unit splits yield an integral directed Hamiltonian cycle. Thus for any nonintegral extreme point we can suppress all L unit arcs, retaining a tracked vertex (possibly merged) with at least its original degree sum, in an extreme point on n'=n-L vertices having no unit arc. Each remaining vertex has both support degrees at least 2.

Now assume unit-free and write n for the reduced order. Fix r and W=V\{r}. Let J be positive arc support. The in/out degree rows together with tight outgoing-cut rows span R^J, by the active-constraint criterion. Because w is balanced, the two opposite cuts have identical values; on the subspace of homogeneous degree equations their row difference vanishes. It suffices to take cut sets avoiding r.

A laminar subfamily of the tight cuts on W spans the same cut row space (before adding degree rows): use the generic-cone uncrossing argument of Section 2 of the symmetric proof, in the linear span of those rows. Directed outgoing cuts are submodular; for overlapping incomparable S,T⊆W, both replacements are tight, and the cut row identity holds on positive support. The strictly decreasing |S|(n-|S|) potential gives laminarity. Add every singleton of W and W itself, all tight. Let I be the number of nonsingleton nodes in its inclusion tree, and k_S the number of immediate children of each nonsingleton node S. Then sum_S(k_S-1)=n-2.

There are at most 2n-1 independent degree rows, because total incoming and outgoing rows coincide. The singleton cuts are redundant with degree rows, and W's cut is the incoming degree of r. Thus
|J| <= 2n-1+(I-1)=2n-2+I.

For a tight S, summing its outgoing weighted degrees gives w(A[S])=|S|-1, where A[S] is the arc set with both endpoints in S. Subtract the equations for its immediate children: the arcs whose endpoints have least common ancestor S have total weight k_S-1. Every such positive weight is <1, so at least k_S arcs occur in this category. Therefore
|J∩A[W]|-I >= sum_S(k_S-1)=n-2.
Subtract from the rank bound:
d^+(r)+d^-(r)=|J|-|J∩A[W]| <= n.
This also forces the unit-free reduced order n'>=4, since both degrees are >=2. Returning to the original point gives the stronger n-L bound. The simultaneous minimum is at most floor(n/2). At a tracked vertex with one support degree >=2, the opposite degree in the reduced graph is at least2 and the high degree does not decrease under suppression; thus the high degree is at most n-L-2<=n-2. Integral vertices have both degrees 1, so the claimed inequalities hold. This also establishes the small-order assertion.

## One-sided and total-degree sharp family

For k>=2 take n=k+2 vertices r,b,u_1,...,u_k. Put s=1/k, z=1-s. The heavy path b→u_1→...→u_k→r has every arc weight z. Give b→r, every r→u_i, and every u_i→b weight s. All other arcs have weight zero.

Incoming and outgoing weighted degrees are 1: the only all-small directions are outgoing at r and incoming at b, each containing k small arcs. Root r has d^+=k=n-2 and d^-=2. Vertex b has the reverse pair.

Feasibility: on W=V\{r}, the internal arcs partition into k pairs, at level i the heavy path arc from the preceding vertex into u_i and the small u_i→b. Their weights sum 1. Choosing one arc from every pair independently according to its weight produces an undirected spanning tree on W, since each step attaches one new vertex to an earlier one. For each nonempty S⊆W, w(A[S]) is the expected number of induced tree edges, at most |S|-1. By unit outgoing degrees, w(delta^+(S))>=1. Every other proper cut is complementary to one avoiding r and has equal weight by balance.

Extremality: use the tight cuts of the successive prefixes {b,u_1,...,u_i} (i=1,...,k) together with degree rows. The prefix equations force each pair's weights to sum to 1. Let h_0,...,h_k be heavy path weights, and s_i the u_i→b weights. The prefix gives h_{i-1}+s_i=1, and the outgoing degree of u_i gives h_i+s_i=1. Hence all heavy weights are equal to h and all s_i=1-h. Incoming degrees at u_i force all r→u_i to be 1-h, and the outgoing degree of r fixes k(1-h)=1. Remaining small arc b→r is fixed by b's degree. Every weight on the support is uniquely determined by the tight equations, so the point is extreme. Reversing all arcs gives the opposite one-sided optimum.

## Simultaneous-degree sharp family

For k>=2, construct on n=2k or 2k+1 vertices. Let r be the root and partition W into k ordered nonempty clusters C_i. For n=2k use k-1 clusters of size 2 and one singleton; for n=2k+1 use k clusters of size 2. In each cluster put a forward directed path in its chosen order. Link the last vertex of each cluster to the first of the next (cyclically) to form a directed Hamiltonian cycle of W, all its arcs of weight z=(k-1)/k. On each internal cluster path edge add its reverse arc of weight s=1/k. Add an arc r→last(C_i) and first(C_i)→r of weight s for each cluster. There are no loops or repeated arcs. All nonroot vertices have one heavy and one small in/out arc, and the root has k small arcs each way. Thus degrees are balanced and the simultaneous support degree is k=floor(n/2).

Feasibility: inside W each internal cluster link has total weight 1. The k intercluster heavy cycle edges have weight z, exactly the marginal weights from deleting one of the k edges uniformly. After contracting clusters (for k=2 the two edges are parallel in the undirected sense), each such deletion yields a spanning tree; within clusters choose one arc of each antiparallel pair according to its weight. Combining gives a random spanning tree of W with internal arc marginals w. The argument in the one-sided family proves all cuts.

Extremality: use unit in/out degree rows and tight prefix cuts of each cluster, including the whole cluster where its size is >=2. Each internal path link has total weight 1. Let h_v be the heavy outgoing weight at vertex v in W; its small outgoing weight is 1-h_v. On every internal cluster heavy link v→v', the reverse small link has weight 1-h_{v'}. The link sum1 equation forces h_v=h_{v'}, so h is constant h_i on each cluster C_i. If a cluster C_i has size>=2, its first vertex receives heavy weight h_{i-1} from the previous cluster and small weight 1-h_i from its second vertex; hence h_{i-1}=h_i. Because at most one cluster is a singleton, these cyclic equalities force all h_i=h. Root incoming edges from each first vertex have weight 1-h, and their sum fixes k(1-h)=1. Last vertices' incoming equations then fix all root outgoing edges. This proves unique determination and extremality.

For n=2k the total degree at r is 2k=n, and for odd order the one-sided family attains total n. The 2k-vertex simultaneous construction reduces the previously cited 2k+5-vertex example to the smallest possible order. The source's construction and prior one-sided family are credited.

## Exact finite checks

[sims/directed_degree.py](../sims/directed_degree.py) verifies both families for n=4,...,60 using integer scaled weights, exact rational rank, and global undirected mincut (balance translates to directed mincut); exhaustive directed cut and rank checks through n=12. All 114 instances PASS. This is supplementary evidence for the all-order proof, not a finite inference.
