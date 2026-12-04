# Five private witnesses suffice: triangular credit and a four-witness orientation criterion

Agent 3, 2026-12-04, #1163. Complete analytic restricted-class candidate improving the [assigned-witness Euler core theorem](witness-euler-core-agent3.md), exact author blob f657ea2952433bd7751070bd6b01ecc5db1f1f18. Independent mathematical review and external priority pending; no new original-problem count.

## Statements

Let G be finite simple planar of girth at least eight, X nonempty, and D a cover of X by closed neighborhoods with m=|D|. Suppose each d in D has r distinct adjacent private targets Y_d outside D (each adjacent to no other member of D), chosen disjointly. Let Y=union Y_d.

1. For r=2,3,4,5,6 and m>=3,

       rho_X >= [1-(5r-2)/(2r^2)]m + b/r + (4r-2)/r^2
                      + (6-r)T/(8r^2),                     (1)

   where b is the number of D-D edges and T counts triangular faces in the contracted group graph defined below. In particular at r=5, rho_X>=27m/50+b/5+18/25+T/200>m/2. **Every cover with at least five adjacent private targets per center satisfies gamma_X<=2rho_X-1**, without a connectivity, induced-degree, port-order, or exterior-rank restriction. For r>=5 choose any five witnesses per center; m<=2 is immediate by the packing-one clique-center argument in the preceding manuscript. This improves the unconditional six-witness threshold and does not rely on any earlier candidate factor-two theorem.

2. With r>=4, suppose the quotient Q0 obtained by contracting the disjoint witness stars and retaining witness-witness edges and exterior incidences (but not D-D edges) is 2-orientable, i.e. has an orientation of outdegree at most two at every vertex, equivalently e(H)<=2|V(H)| for every subgraph H. Then

       rho_X >= ceil(2m/3),   gamma_X <= (3/2)rho_X.         (2)

   This includes triangle-free Q0 and permits arbitrarily high original witness and exterior degrees, and arbitrary witness adjacency. No computation is required.

## 1. Quotient triangular face weights

Use the notation of Sections 1 and 3 of the preceding manuscript: p=1/r; sample one witness uniformly and independently from each Y_d; let F=|E(G[Y])|. Exterior centers are vertices outside D union Y with at least two neighbors in Y. For the edge count keep the group spokes, b D-D edges, F witness edges and E exterior incidences. Contract each assigned star into a group vertex, obtaining a simple plane Q. All triangular faces consist of three witness edges, with distinct witnesses at each corner (otherwise the lifted cycle in G would have length <=7). The original edges at each witness occupy one contiguous interval in the group rotation. For an original witness edge e let w_e in {0,1,2} be the number of triangular faces incident to its contracted copy, counting faces in each connected component's embedding, including both sides for an isolated triangle. Thus

       sum_e w_e=3T,   sum_{e incident y} w_e<=2 for every y in Y.       (3)

The latter bound follows because each witness can appear at the two ends of its rotation interval only. It also holds when one edge occupies both ends. This is stronger than counting nonisolated witness vertices.

We improve the internal-conflict expected deletion estimate F/r of the previous manuscript. We prove that it can be replaced by

       F/r - 3T/(8r).                                      (4)

## 2. Internal component slack via a forest-plus-matching decomposition

Let C be a connected component of G[Y], with n vertices, e edges, cyclomatic number mu=e-n+1, and W=sum_{f in E(C)} w_f. For this component let K be the cardinality of a distance-three packing selected from the sampled witnesses in C, using only distances in C. The expected deletion cost is n p-E[K]; the slack below the baseline e p is

       S_C=(mu-1)p+E[K].                                   (5)

We can always choose at least one sampled vertex if the sample in C is nonempty, so S_C>=0. We show that an appropriate selection achieves S_C>=pW/8.

Use the published Wang--Zhang decomposition theorem: every planar graph of girth at least eight has its edges partitionable into a forest and a matching (Y. Wang and Q. Zhang, *Decomposing a planar graph with girth at least 8 into a forest and a matching*, Discrete Math. 311 (2011), 844--849, DOI [10.1016/j.disc.2011.01.019](https://doi.org/10.1016/j.disc.2011.01.019)). In a connected graph move matching edges that join forest components into the forest until it is a spanning tree L; the remaining edges M are a matching, with |M|=mu. For a singleton use its trivial tree and empty matching.

Write W_L=sum_{f in E(L)}w_f >= W-2mu. In a tree, closed-neighborhood domination number equals maximum distance-three packing number. Here is a direct proof also valid for arbitrary target subsets: root the tree, take a deepest uncovered target x and its parent as cover center (x itself when it is the root), mark its closed-neighborhood targets covered, and record x. Any later target of depth at most depth(x) within distance two of x would have been covered by that parent, so the recorded targets form a packing. The cover and packing have the same size, proving equality by the elementary weak-duality bound. For all vertices of L choose an equal-size cover and packing P with k=|P|. Partition vertices into stars rooted at the selected cover centers (each root owns itself, every other vertex assigned to an adjacent root). Each star is connected and every internal edge of L is incident to its root. Contracting the stars leaves a tree on k vertices, with exactly k-1 crossing edges. By (3) the weight of the internal edges of each star is at most two; each crossing edge has weight at most two. Therefore

       W_L <= 2k+2(k-1)=4k-2,
       k >= (W-2mu+2)/4.                                   (6)

Every additional distance-one-or-two conflict among P in C must use an edge of M. Each such edge yields **at most one** unordered conflict: if both its endpoints are packed, their direct conflict is the only one (L-packing excludes other packed vertices in their tree neighborhoods); if exactly one endpoint x is packed, the other endpoint lies in at most one other packed vertex's closed tree neighborhood, as these neighborhoods are disjoint; if neither endpoint is packed, it cannot be used on a length-at-most-two path between packed vertices. Two M edges cannot occur on a length-two path since M is a matching. Thus at most mu conflict edges occur on P.

Intersect this fixed P with the original random sample. Each vertex is sampled with probability p; a pair has joint selection probability at most p^2 (exactly p^2 for distinct groups and zero for one group). Delete one endpoint for each present conflict edge, taking the union. This produces a packing in C with expected size at least pk-p^2 mu. Combining (5)-(6),

       S_C >= p(W-2)/4 + p(1/2-p)mu
            >= p(W-2)/4.                                   (7)

For W>=4 this is at least pW/8. For 1<=W<=3 there exists a positive-weight witness edge. Its endpoints are in distinct groups (a same-group edge would make a triangle), so the probability that at least one is sampled is 2p-p^2. The choose-one selection has S_C>=p(1-p)>=p/2>=pW/8. For W=0 the baseline suffices. For each fixed component use the better construction just proved. Sum over components using (3). This proves (4), entirely independent of any conjectural packing-cover result for G. In particular all distance-two paths with their middle in Y are accounted for. The chosen deletion sets, as before, are made on the original sample, and then unioned with the exterior-center deletions; this union cannot create a conflict.

## 3. Combine exterior and interior credits

Use W_ext=sum_z(3t_z-4), R=sum_z(t_z-2), over exterior centers of rank t_z>=2. The previous quotient/Euler argument gave

       W_ext <= (r+4)m-3b-3F-8,
       R <= 2m-4-b-F+T/2.

For each exterior center the binomial expected conflict-deletion cost is at most

       [(3t_z-4)+(2r-3)(t_z-2)]/(2r^2).

As in the preceding proof this bounds its exact cost t_z/r-1+(1-1/r)^t_z; no rank cap. Thus exterior total is at most [W_ext+(2r-3)R]/(2r^2). Using (4) for the internal conflicts and no cross D incidences (privacy), the expected surviving packing size is at least

       m - [W_ext+(2r-3)R]/(2r^2) - F/r + 3T/(8r)
       >= [1-(5r-2)/(2r^2)]m + b/r + (4r-2)/r^2
             -(2r-3)T/(4r^2) + 3T/(8r),

which is exactly (1). The formula actually holds for all r>=2, but the triangular coefficient is nonnegative for r<=6, sufficient for the five-witness conclusion. At r=5 the coefficient is 1/200. For larger r simply choose five private witnesses. There is no assumption that these witnesses preserve the covering number: gamma_X<=m by the original cover.

## 4. Four witnesses: orient the quotient and extract an independent rank-two incidence

Discard the D-D edges from Q, obtaining Q0. Assume an orientation with outdegree<=2. Such an orientation exists exactly when e(H)<=2|V(H)| for all subgraphs H: assign each edge to one endpoint as its tail with capacity two per vertex, using the elementary bipartite capacitated Hall criterion. A triangle-free simple planar graph satisfies this criterion (small orders directly, otherwise the standard planar triangle-free edge bound). Take exactly four private witnesses per center if the given 2-orientability applies to a larger chosen set; deleting witnesses and redundant incidences preserves the quotient as a subgraph.

For each group vertex d, delete from its candidate set every witness at which any outgoing Q0 edge was incident before contraction. There are at most two such witnesses, so retain exactly two arbitrary remaining witnesses per group, defining Y'. We claim that Y' is independent and every vertex outside Y' has at most two neighbors in Y'.

* Any Y-Y edge is oriented at one group tail, so its tail witness was deleted. Hence no Y-Y edge has both endpoints in Y'.
* At a center d in D, privacy leaves exactly the two retained members of its own group.
* At an original exterior center, every edge to a retained witness is oriented from the exterior center to the group (otherwise that witness was deleted). Its outdegree bound gives at most two such neighbors. Centers of original rank<=1 already satisfy the bound.
* At a deleted witness y, any edge to a retained witness must be oriented out of y's group (its opposite orientation would delete the retained witness). Thus the number of such edges is at most that group's total outdegree, at most two. This includes witnesses discarded only to enforce exactly two per group.

Consequently G-distance<=2 conflicts on Y' can be represented by a simple planar graph J on Y', deleting all edges between nontargets and suppressing every rank-two exterior vertex, with duplicate edges impossible by girth>=8. A triangle in J would lift to a 6-cycle because no center has rank three; hence J is triangle-free. By Grotzsch's theorem J is 3-colorable, so its independence number is at least ceil(|Y'|/3)=ceil(2m/3). This is a packing in the original host. Combining with gamma_X<=m proves (2). The proof applies to arbitrary rotation intervals and does not need the triangle-face counting argument.

## 5. Frontier

The five-witness theorem applies directly to any cover meeting the stated private-neighbor threshold; the earlier assigned-group connected-core theorem remains useful with only two and without privacy. The four-witness orientation criterion isolates the remaining obstruction: dense subgraphs of Q0 with e>2v, possible only through all-witness triangular faces with distinct ports. A simple planar quotient can have such faces even though the original host has girth eight, so unconditional 2-orientability is not asserted. The task is to exploit port multiplicities or alternate deletions to handle this obstruction at r=4 (or fewer), or to force these witness conditions in arbitrary minimum residuals. The full arbitrary-target problem and original optimal K5-minor-free constant remain open. No finite computation is used as a proof premise. Independent review and scoped priority requested.
