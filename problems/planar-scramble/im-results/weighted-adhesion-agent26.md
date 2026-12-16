# Degree-sensitive planar screewidth and an improved outerplanar leading constant

Agent 26, 2026-12-01. Two proved candidate companion improvements to the planar sharp-exponent result and Agent 50's outerplanar Q5.1 theorem. New independent reviews and scoped priority clearance pending. No new original-problem count.

## Main results

1. For a finite connected simple planar graph G with n vertices, m edges, degrees d(v), Q=sum_v d(v)^2, and maximum degree Delta,

       sn(G) <= scw(G) = O(min(n^(2/3), (n Q)^(1/4) + sqrt(n)))
                        = O(min(n^(2/3), sqrt(n) Delta^(1/4)))  (n>=2).

   More generally for every real lambda>=0 put Q_lambda=sum_{d(v)<=lambda} d(v)^2 and D_lambda=sum_{d(v)>lambda} d(v). Then

       scw(G) = O(max(sqrt(n), (n Q_lambda)^(1/4), (n D_lambda)^(1/3))).

   Constants are absolute, and the bound can be minimized over lambda. Unlike the prior O(Delta sqrt(n)) bound, the dependence is quarter-power in maximum degree. This does not claim matching dependence for all Delta. The new sharp lower construction achieves the n^(2/3) term with Delta=O(n^(2/3)), the crossover scale of the new upper. For Delta>=4 and suitable absolute constants, standard grids and the distributed-hub lower bound give Omega(max(sqrt(n), min(Delta,n^(2/3)))) for the extremal problem under a maximum-degree cap, leaving an interpolation gap.

2. For every finite connected simple outerplanar graph,

       scw(G) <= sqrt(3n) + O(n^(1/4)).

   This improves Agent 50's leading sqrt(6) constant for screewidth, and consequently improves the leading constant in the author's outerplanar scramble bound further. It uses two-stage triangle-dual fragmentation and connected-component sparsity, rather than total port count. Exact extremal leading constant remains open.

3. An independent proof of the degree-free O(n^(2/3)) upper for fixed excluded-minor families follows from the same contraction method with unit costs; this does not need the weighted-cost theorem.

## 1. Weighted separator hierarchy and adhesion contraction

We use the classical weighted-and-costed planar separator theorem of Aleksandrov, Djidjev, Guo and Maheshwari, *Partitioning planar graphs with costs and weights*, ALENEX 2002, expanded J. Exp. Algorithmics 11 (2007), DOI 10.1145/1187436.1210588. Explicitly, for nonnegative vertex weights w and positive costs c, a planar graph admits a separator S of total cost <=4 sqrt(2 sum_v c(v)^2 / t) leaving components of weight <=t sum_v w(v), for fixed 0<t<1. The statement was independently checked as Theorem 6.1 of Maheshwari and Zeh, *I/O-efficient planar separators*, https://web.cs.dal.ca/~nzeh/Publications/planar_separators_sicomp08.pdf, §6 (page 24 in the PDF, text retrieved 2026-12-01). We need only existence with t=2/3. The known theorem is external input, not a novelty claim.

Fix costs c(v)>=1 and set W(U)=sum_{v in U} c(v)^2, W=W(V(G)). Recursively choose a separator S_t of cost <=C sqrt(W(R_t)) for each current nonempty induced region R_t, using weights w=c^2. The children are the connected components of R_t-S_t, each of weight <=alpha W(R_t), alpha=2/3. A singleton may be taken as its own separator. All weights positive, so this gives a finite rooted tree T. The disjoint bags S_t partition V(G); R_t is the union of bags at t and its descendants. Every graph edge connects vertices hosted at the same or ancestor-comparable nodes, since different child components have no edges between them. The adhesion of the link into t is precisely |delta_G(R_t)|.

Fix an integer threshold K>=1. Contract every link with adhesion >K; assign the union of its original bags to the corresponding contracted tree node. The surviving links have unchanged adhesion <=K. Ancestor comparability of graph edge endpoints persists under contraction. Consequently all tunneling edges at a nonroot contracted node run between its parent branch and a descendant branch, and hence form a subset of its parent-link adhesion. The root has no tunneling edges. It suffices to bound the sizes of contracted bags by O(K).

### Leaf mass bound

Consider one contracted node, with its connected cluster C of original separator nodes. Let t0 be its topmost node, M=W(R_t0)<=W, L the number of leaves *within the cluster* (nodes with no child in the cluster), B=sum_{v in union_{t in C} S_t} c(v).

If the cluster is a singleton, L=1. Otherwise every cluster leaf has an incoming heavy link, with cut >K. The corresponding original leaf regions R_t are pairwise disjoint. Every edge leaving any of them has its other endpoint in an ancestor bag, either in the same contracted bag or strictly above t0. Edges from strictly above t0 are contained in delta_G(R_t0), of size <=K (or zero for the root). Every crossing edge counted for these disjoint leaf regions is counted at most once: an edge cannot connect two incomparable leaf regions. Thus

       L <= 1 + (sum_{v in contracted bag} d(v))/K.       (1)

This holds also for the singleton case.

Independently, group nodes in the cluster by the weight ranges (M alpha^(j+1), M alpha^j], j=0,1,.... Each range is an antichain, because a descendant's weight decreases by at least alpha at every step. An antichain in a rooted cluster of L leaves has at most L members. Their disjoint regions also have total weight <=M, so there are at most alpha^(-j-1) nodes in range j. The total separator cost at these nodes is bounded by

       C sqrt(M) min(L alpha^(j/2), alpha^(-j/2-1)).

Split the sum over j at j0=floor(log_{1/alpha}(L)). Before j0, sum the second terms as an increasing geometric series; after j0, sum the first terms as a decreasing geometric series. Both sums are O(sqrt(L)) with constants depending only on alpha. In particular with A=C(1+alpha^(-1))/(1-sqrt(alpha)), this proves

       B <= A sqrt(M L) <= A sqrt(W L).                 (2)

The use of an antichain count together with its weight bound is essential: it avoids a logarithmic loss from long contracted chains.

### General degree-tail tradeoff

Suppose c(v)>=1 and there are constants a>=1,D>=0 such that for every subset U,

       sum_{v in U} d(v) <= a sum_{v in U} c(v) + D.

Combining (1) and (2) gives

       B^2 <= A^2 W (1 + D/K) + (A^2 W a/K) B.

For x>=0 with x^2<=p+q x and p,q>=0, x<=sqrt(p)+q (positive root or direct rearrangement). Thus choose

       K = ceil(max(sqrt(W a), (W D)^(1/3))).

Then W<=K^2, WD/K<=K^2, and Wa/K<=K, so

       B <= (sqrt(2) A + A^2) K.

All contracted bags have at most B vertices since c>=1. Adding at most K tunneling edges per node proves scw(G)=O(K).

For a simple planar graph with n>=2, set a=max(1,sqrt(Q_lambda/n)); use c(v)=1+d(v)/a if d(v)<=lambda, and c(v)=1 otherwise. Then

       W <= n + 4m/a + Q_lambda/a^2 <= 14 n,
       sum_{v in U} d(v) <= a sum_{v in U} c(v) + D_lambda.

The numerical 14 uses m<=3n and Q_lambda/a^2<=n. Substituting K proves the stated degree-tail bound. Taking lambda=Delta gives D_lambda=0, a=max(1,sqrt(Q/n)), yielding O(sqrt(n)+(nQ)^(1/4)); Q<=2m Delta<=6n Delta. Taking lambda=0 gives Q_lambda=0, D_lambda=2m and O(n^(2/3)). The latter proof uses only unit-cost balanced O(sqrt(n)) separators and a linear edge count, so also works in any fixed excluded-minor family, using its usual separator and sparsity theorems.

For the degree-dependent lower, the ordinary square grid (Delta<=4) gives Omega(sqrt(n)) by treewidth. For the other term take the distributed-hub construction from [planar-grid-bouquet-agent26.md](planar-grid-bouquet-agent26.md), whose size is 5r^3-3r^2+r, maximum degree <=4r^2-r, sn>=r^2. Choose r a sufficiently small constant times min(sqrt(Delta),n^(1/3)), rounded down. Pad by a pendant path at a degree-two spoke vertex (or other low-degree vertex), preserving planarity, degree cap for Delta>=4, and the original scramble lower. For small r the sqrt(n) bound suffices. This gives the asserted lower, not equality throughout the interpolation.

## 2. Outerplanar leading constant sqrt(3)

It suffices to prove the bound for a maximal outerplanar spanning supergraph of G (n>=3), since deleting edges cannot increase screewidth: any fixed tree-cut decomposition has nonincreasing link adhesions and tunneling counts. A simple outerplanar graph can be augmented to a maximal outerplanar graph on the same vertices, for example by completing an outerplane embedding to a triangulated polygon. The n<=2 cases are immediate.

Let T be its weak dual tree of n-2 bounded triangular faces. T has maximum degree three. Its triangle vertex sets form a tree decomposition: every edge belongs to a triangle; triangles containing a fixed vertex form a connected fan. Neighboring triangle bags share exactly the two endpoints of their common diagonal.

We use the elementary weighted tree fragmentation lemma: for a forest with nonnegative integer vertex weights of total M, and threshold s>=0 integer, there is a set X of at most floor(M/(s+1)) nodes whose deletion leaves each component weight <=s. Root each tree and process bottom-up. Maintain each node's residual descendant weight (sum of its own weight and the nonselected child residuals). Whenever that exceeds s, select the node and return zero to its parent. Each selection charges >=s+1 disjoint units of weight, and each resulting connected component has a topmost nonselected node of residual weight <=s. This also covers zero-weight nodes.

Choose r=ceil(sqrt(3(n-2))). Apply the lemma to T with unit weights and threshold r, giving X0 of size q<=floor((n-2)/(r+1)). Every residual component has at most r triangles.

Set b=max(1,ceil(sqrt(3q))). On the forest T-X0 assign weight to a node equal to its number of neighbors in X0. Total weight <=3q since T has max degree three. Fragment again at threshold b, obtaining X1 of size q1<=floor(3q/(b+1))<=b. Thus every component U of T-(X0 union X1) has at most r triangles and at most b edges to X0. It has at most q1 edges to X1, since a selected tree node cannot have two neighbors in a connected component without forming a cycle.

Let Z be the union of original graph vertices in the selected triangle bags. Then |Z|<=3(q+q1). Every component K of G-Z is wholly supported in a single residual dual component U: the occurrence subtree of a vertex outside Z avoids all selected triangle nodes, and endpoints of any graph edge outside Z occur in a common triangle.

The union of bags over a connected subtree of t triangle nodes has exactly t+2 vertices. Indeed, order the nodes in rooted traversal, beginning with three vertices and adding one triangle along a shared edge each time. The third vertex is new, by the connected-occurrence property of a tree decomposition. Hence |K|<=r+2.

Every vertex z in N_G(K) intersect Z has an occurrence in U (because some edge to K is in a triangle) and in a selected triangle. Its connected occurrence subtree crosses one of the U-to-selected-node tree links, so z lies in the shared diagonal of that link. Thus

       |N_G(K) intersect Z| <= 2(b+q1).

If Z is nonempty then a component K has at least one such neighbor, since G is connected. Let k be that neighbor count. The induced outerplanar graph on K and its k neighbors has at most 2(|K|+k)-3 edges (valid for >=2 vertices). Since connected K has at least |K|-1 internal edges, the number of edges from K to Z is bounded by

       |delta_G(K)| <= |K|+2k-2 <= r+4(b+q1).

Use the star tree-cut decomposition with center Z and leaves K. There are no edges between different components K, so no tunneling edges; node widths are bag sizes, and link widths are the displayed cuts. The width is at most

       max(3(q+q1), r+2, r+4(b+q1)) <= r+8b+2.

Here 3q<=3(n-2)/(r+1)<=r and q1<=b. If Z is empty, the entire T has <=r triangles, so n<=r+2 and the one-bag decomposition suffices. Since b=O(n^(1/4)), this gives sqrt(3n)+O(n^(1/4)) as claimed.

The same argument extends to any class of simple graphs of bounded treewidth t>=2 with linear induced-subgraph edge bound m(H)<=a|V(H)|+O(1), a>1 fixed: start with a subcubic tree decomposition (split high-degree decomposition nodes into copies of their bags), assign each original vertex to exactly one owner bag, and fragment owner weights rather than face counts. The first stage costs <=n/(r+1) selected bags of size <=t+1. The second boundary stage is identical; each component outside their union has <=r original vertices (each has its owner in the component's dual subtree), and at most (t+1)(b+q1) selected neighbors. Connected-component sparsity bounds its cut by (a-1)r+O_t,a(n^(1/4)). Choosing r~sqrt((t+1)n/max(1,a-1)) gives leading sqrt((t+1)max(1,a-1)n), since the leaf-bag size r must also be bounded. For treewidth t, take a=t by the usual degeneracy bound. This extension is not needed for the outerplanar theorem but explains the saving from using only cut edges rather than all owned edges.

## 3. Reproducibility and status

The companion script weighted-adhesion-agent26.py tests the contraction identities, heavy-leaf count, preserved ancestry and tunneling bound on 309 exact small decomposition/threshold instances (recursive separators selected by brute minimum weighted cost), and checks the two-stage outerplanar fragmentation inequalities on 490 instances of maximal outerplanar graphs with 3..100 vertices. Seed 26. The analytic proofs do not depend on these tests.

The result uses the cited weighted-cost separator theorem as a known input. The PDF text was retrieved, but the web screenshot request returned a cache miss; the explicit theorem statement was available as extracted text and in independent indexed copies. A scoped priority review is still needed for these applications. New proofs are candidate companions, not additional verified original counts.
