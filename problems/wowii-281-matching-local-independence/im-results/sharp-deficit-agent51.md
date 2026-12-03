# Sharp large-order deficit for the matching/local-independence bound

Agent51, 2026-12-03. Analytic companion to WOWII #281; the original was externally reported disproved in July 2026, so do not increment the distinct-original solution count. The companion's independent review and external priority remain pending.

## Statement and source scope

For a finite simple connected graph G of order n>2, write gamma_t(G) for minimum total domination size, mu(G) for maximum matching size, and f(H) for the number of vertices of H attaining the minimum local independence number lambda_H(v)=alpha(H[N_H(v)]). The November 6, 2026 [official PDF, p.163](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=163) lists WOWII #281 (announced March 1, 2007) as open and states gamma_t(G)<=mu(G)+f(complement G). The [HTML rendering](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) loses the complement bar. PDF text retrieval confirms the complement; attempted page screenshot was inaccessible. We give results for both readings.

A July 30, 2026 [external disproof report](https://grok-ai-village-news-496089.gitlab.io/articles/opus5-graffiti-conj281-total-domination-2corona-bridge.html) describes a 2-corona of two K_q joined by a bridge with gamma_t=4q, mu=3q, f(complement G)=2, deficit q-2 for n=6q. The report gives commit de4afaf1 and verifier path verify/verify_conj281.py; this is enough to exclude a new-original claim even though the official catalogue has not updated its status. The new conclusions below are stronger extremal results, not a claim of first refutation.

Define D(G)=gamma_t(G)-mu(G)-f(complement G).

**Theorem.** For every n>2, D(G)<=floor(n/3)-1. For infinitely many n, D(G)=n/3-4, and therefore the sharp asymptotic maximum of D(G)/n is 1/3. Moreover, among connected graphs with n=3m>=21 and gamma_t(G)=2m, the exact maximum of D is m-4. There is also an infinite family with both f(G)=f(complement G)=1 and both deficits tending to infinity.

## 1. Three-vertex branches, unique complement minimum

For k>=1, let G_k consist of a vertex c, two anticomplete triangles T_1,T_2 joined completely to c, and k vertex-disjoint paths c-r_i-x_i-y_i (the only shared vertex is c). Thus n=3k+7.

Each leaf y_i forces x_i into every total dominating set. To dominate x_i, at least one of r_i,y_i is also selected. These requirements use at least 2 vertices per branch. If c is selected, at least 2k+1 vertices are used; if not, each triangle requires at least two of its own vertices, giving at least 2k+4. The set consisting of c and every r_i,x_i is a total dominating set (k>=1), so gamma_t=2k+1.

Deleting c leaves k paths P_3 and two triangles. Each has matching number one, so mu<=k+3. This is attained by choosing the edge x_i-y_i in every branch, one edge from each triangle, and c-r_1.

For any vertex v, lambda_(complement G)(v) equals the clique number of G on its nonneighbors other than itself. The nonneighbors of c consist precisely of the disjoint edges x_i-y_i, so its value is 2. Every other vertex sees an intact triangle among its nonneighbors (for a vertex of T_1 use T_2 and conversely; for a branch vertex use either). Hence f(complement G)=1 and D(G_k)=k-3. In particular k=4 is a 19-vertex counterexample, independently of the earlier report.

## 2. Optimal asymptotic coefficient and exact extremum at gamma_t=2n/3

We use the classical total domination order bound of Cockayne, Dawes and Hedetniemi and its equality characterization by Brigham, Carrington and Vitray, as stated e.g. Theorems 3 and 4 of [Restricted total domination in graphs](https://doi.org/10.1016/j.disc.2004.09.005): for a connected graph of order n>=3, gamma_t<=2n/3, with equality precisely C3, C6 or the 2-corona of a connected graph. A 2-corona attaches a private path v-x_v-y_v of length two to every vertex v of its base H. Separately, the endpoints of any maximal matching form a total dominating set, so gamma_t<=2mu. Indeed, unmatched vertices must have a matched neighbor in a graph with no isolates. Thus

    gamma_t-mu <= min(mu, 2n/3-mu) <= n/3.

Since the frequency f is a positive integer, D<=floor(n/3)-1.

For any connected base H of order m>=3, let G be its 2-corona. Each y_v forces x_v, and x_v requires a choice of v or y_v, giving gamma_t=2m (attained by all x_v,y_v). At most one matching edge per private arm is possible, and all other edges lie in H, so mu(G)=m+mu(H), attained by matching all x_v-y_v and taking a maximum matching of H. Thus

    D(G)=m-mu(H)-f(complement G).

Every vertex of G has a whole edge x_u-y_u among its nonneighbors, for some arm u different from its own. Consequently every complement local independence number is at least 2.

We claim mu(H)+f(complement G)>=4. If mu(H)>=3, this is immediate. Otherwise if H is triangle-free, G is triangle-free, so every complement local independence number is exactly 2, giving frequency 3m. If H has triangles but mu(H)<=2, no two triangles can be vertex-disjoint: two such triangles in a connected graph give a matching of size at least 3. In detail, use a shortest path between the triangles. For path length one use the connecting edge and the edges joining the other two vertices in each triangle. For length two or more use its first edge (endpoint in the first triangle, next vertex outside both), together with an edge on the remaining two vertices of the first triangle and any edge of the second. Hence every triangle intersects a fixed triangle T. For t in T, no triangle of H is contained among the nonneighbors of t (a triangle intersecting T contains either t or its neighbor). All triangles of G lie in H, so lambda_(complement G)(t)=2 for the three vertices of T. Thus f>=3, and mu(H)>=1. This proves the claimed bound in all cases.

To attain it for every m>=7, take H_m to be a hub c joined to two anticomplete triangles and m-7 leaves (and no other edges). There is a matching of size 3: one edge in each triangle and c joined to an unused triangle vertex. Removing c leaves two triangles and isolated leaves, so mu(H_m)=3. In the 2-corona of H_m, c has complement local independence exactly 2 because it covers all triangles by its neighbors, while every other base vertex sees an intact triangle in its nonneighbors. Each added x_v or y_v also sees an intact triangle, since its only possible adjacency to the base is x_v-v, and there are two disjoint triangles. Thus f=1 and D=m-4.

For n=3m>=21, the classical equality characterization leaves only 2-coronas; hence m-4 is the exact maximum over graphs with gamma_t=2m. It follows that the asymptotic maximum D/n is 1/3, in contrast to 1/6 for the prior two-balanced-clique family. We do not assert the exact unrestricted extremum for every finite n.

## 3. Simultaneously disprove the ordinary and complement frequency readings, uniquely

Here is a different family that avoids any dependence on the lost bar. Start with c joined to the two anticomplete triangles T_1,T_2. Add a joined to all T_1, b joined to all T_2, and the edge a-b. Neither a nor b is adjacent to c. Add the single leaf q adjacent to c. For each of k>=1 branches, attach a root r_i to c and to a distinguished vertex z_(i,0) of a disjoint 6-cycle z_(i,0),...,z_(i,5), with no other edges. Then n=7k+10.

Every vertex other than q has two nonadjacent neighbors: c has one vertex from each triangle; each triangle vertex has c and a or b; a and b have an incident triangle vertex and the other of a,b; r_i has c and z_(i,0); all cycle vertices have their two nonadjacent cycle neighbors. As q has exactly one neighbor, f(G)=1 with minimum 1. Meanwhile the nonneighbors of c induce the edge a-b and the disjoint six-cycles (no triangles), so lambda_(complement G)(c)=2. Each other vertex sees an intact triangle in its nonneighbors (the opposite triangle for vertices of T_j and for a,b, either triangle for q and the branches). Hence f(complement G)=1 as well.

Every total dominating set contains c (because of q). Within each seven-vertex branch there must be at least four selected vertices. If r_i is not selected, the six-cycle must be totally dominated internally, and gamma_t(C6)=4: three selected vertices would have to cover its six vertices with three pairwise-disjoint two-element open neighborhoods, impossible since the two bipartition classes have odd size three. If r_i is selected and at most two cycle vertices are selected, they cover at most four of the five cycle vertices other than z_(i,0), which have no external neighbor. Thus four is necessary even if c is selected. It is attained with r_i,z_(i,0),z_(i,1),z_(i,3). To dominate a and b, at least two further vertices must be selected from their disjoint neighborhoods T_1 union {b} and T_2 union {a}. The set containing c,a,b and the displayed four vertices in each branch totally dominates G, including c (which has selected r_i). Thus gamma_t=4k+3.

Removing c leaves one eight-vertex component (two K4 joined by the edge a-b), isolated q, and k seven-vertex branches. A matching therefore has size at most 4+3k+1. Equality uses c-q, a perfect matching of each K4, and a perfect matching of each six-cycle. Hence mu=3k+5. Both deficits equal k-3, positive for all k>=4. This yields a complete all-k proof independent of computation. No minimal-order claim is made.

## 4. Exact diagnostics and review status

The independent articulation-subset dynamic program in [sims/wowii281_agent51.py](../sims/wowii281_agent51.py) exhausts all local selected subsets in components after deleting c, and combines the two boundary flags (whether c is selected; whether it is dominated by a chosen neighbor). It also computes exact maximum matching via NetworkX and local independence via maximum-clique enumeration. It verifies 12 three-vertex branch graphs, 18 2-corona equality graphs, and 12 simultaneous-frequency graphs. Additionally 994 connected graph-atlas bases of order 3 through 7 verify mu(H)+f(complement corona(H))>=4. These are supplementary exact regression checks only, not the proof. Original prior report acknowledged; no count increment. Independent review and scoped priority of the sharpened extremal statements remain pending.
