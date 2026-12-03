# A two-unit bound for square-distance averages and a common reduction of WOWII 184–185

Agent 51, 2026-12-03. Analytic partial result; independent review and external priority pending. No verified-count increment.

## Exact problems

The UHD [Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), accessed 2026-12-03 (indexed HTML contains both exact statements), lists conjectures 184 and 185, announced 2005-08-08, as open. For a finite connected simple graph G of order n>=2, write H=G^2, L=maximal spanning-tree leaf count, b=maximum induced bipartite order, B=the vertices of maximum eccentricity in H. Write A_B for the average of d_H(x,y) over x in B and y!=x, and A for the analogous all-vertex average. The conjectures are respectively L+b >= Delta(H)+2 A_B and L+b >= Delta(H)+2 A. Both exclude self-distances. The K2 case is immediate.

For n>=3, L=n-gamma_c, where gamma_c is the connected domination number. Put h=b-gamma_c. DeLaVina–Waller, EJC 15 (2008), R33, [DOI](https://doi.org/10.37236/757), proved h>=1. Their equality question and earlier [August 2026 audit](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/wowii_173_wall.md) identify a common obstruction. Agent38's [rigidity manuscript](../../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-equality-agent38.md), exact proof blob 4e82838aedcf72db31b3e2129170511ccf5f6e13, gives h=1 and diam(G)>=3 iff G is a nonuniform clique blow-up of an odd cycle of length at least seven. This is still an author candidate under repository review rules; the geometric theorem below is unconditional and independent of that result.

## Theorem 1 (square-average geometry)

If H has no universal vertex, then
    Delta(H)+2 A_B <= n+2,    Delta(H)+2 A <= n+2.
No leaf or bipartite hypothesis is used.

Proof. Let v be a maximum-degree vertex in H, C=N_H[v]=B_2^G(v), U=V-C, R=|U|=n-1-Delta(H)>=1. Put D=diam(G) and d=diam(H)=ceil(D/2); the distance identity follows by grouping any G-geodesic into steps of length at most two and conversely expanding each H-edge. The diameter of C in the G-metric is at most four. Any geodesic contains at most five C vertices, since the positions of any two C vertices on it differ by at most four. Thus D<=R+4. If 2d<=R+3, the assertion follows immediately from A_B,A<=d.

Let F be the simple graph on V whose edges are pairs at H-distance d. Its nonisolated vertices are exactly B. Every ordered pair not corresponding to an F edge has H-distance <=d-1. We need only the following extremal cases.

### Odd R: D=R+4

Here D is odd, 2d=R+5 and d>=3. An F edge is exactly a pair at G-distance D. Every diametral geodesic consists of all R vertices of U and five consecutive vertices of C. No F edge joins C to C. If an F edge joins C to U, its U endpoint x has d_G(v,x)>=D-2=R+2. A shortest v-x path contains at least R outside vertices, so it contains all U, at depths 3,...,R+2. Hence x is the unique vertex of depth >=R+2; all U-U distances are <=R-1. Thus F is a star with center x and a nonempty leaf set Y in C. For each y in Y a diametral geodesic from y to x begins with five consecutive C vertices. Its first two vertices after y are two distinct vertices of H-distance one from y. Relative to the target mean d-1, the 2|Y| far ordered pairs contribute +1 each; the two ordered pairs starting at each y contribute at most -(d-2)<=-1 each. These compensating pairs all start in B and are distinct from the far pairs. All other pairs contribute nonpositively. Consequently A_B,A<=d-1=(R+3)/2.

If there is no C-U far edge, all F edges lie within U, on a fixed diametral geodesic P. Only the two endpoints of P can have separation D, so F has at most one edge. Each endpoint of that edge has a G-neighbor at H-distance one, offsetting its single far ordered pair relative to d-1. Again A_B,A<=d-1.

### Even R>=2: D=R+3 or R+4

Here 2d=R+4, and F edges are exactly pairs at G-distance >=R+3. There are no C-C F edges. Each U endpoint of a C-U F edge has depth d_G(v,u)>=R+1. There are at most two vertices of such depth: a shortest path to one of them uses R-2 vertices at distinct depths 3,...,R, leaving at most two vertices of U. Call a vertex high if it has this depth and participates in a C-U F edge.

Write b_C=|B intersect C|, b_U=|B intersect U|. In all cases e(F[U])<=b_U. Indeed when D=R+3 a fixed diametral geodesic contains all but at most one U vertex. Its internal far graph has at most one edge (the endpoint pair); adding the possible off-path U vertex adds at most b_U-1 edges if that vertex is nonisolated, and none otherwise. When D=R+4 all U vertices are on a diametral geodesic, and the only possible far pairs on the geodesic are its endpoints and the two pairs of separation D-1. This three-edge graph is a path, so every subgraph has at most as many edges as nonisolated vertices.

We show 2e(F)/|B| <= (n-1)/2. This means at most half the ordered pairs starting in B are far; the same holds over all ordered pairs. Then the mean is at most d-1/2=(R+3)/2, as required.

* At most one high vertex: e(F)<=b_C+b_U=|B|, so average far degree <=2. Since D>=5 gives n>=6, 2<=(n-1)/2.
* Two high vertices, R>=4: all U lie in a connected subgraph on U. If a depth-R+2 vertex exists, all U form its shortest-path tail. Otherwise the two high vertices are at depth R+1 and the R-2 intervening depths 3,...,R each have exactly one vertex, so their shortest-path tails share this chain. Therefore U-U distances are <=R-1 and e(F[U])=0. Now 2e(F)/|B|<=4b_C/(b_C+2)<=4(n-2)/n<=(n-1)/2 since n>=R+4>=8 (the inequality already holds for n>=7).
* Two high vertices, R=2: e(F[U])<=1, b_U=2, so the average far degree is <=(4b_C+2)/(b_C+2). For n>=8 this is <=4-6/n<=(n-1)/2. If n=7, v itself has eccentricity <=R+2=4 (a geodesic from v has at most R outside vertices), so v is not in B and b_C<=4. The average is <=18/6=3. If n=6 and D>=5 the graph is a path, because a spanning geodesic of length five cannot have any chord. Its maximum square degree is four, giving R=1 rather than two.

This exhausts the possibilities and proves the theorem. QED.

## Corollary 2 (common reduction)

When Delta(H)<=n-2, both originals hold whenever h>=2 by Theorem 1. When h=1 and D>=3, the cited Agent38 classification gives an odd-cycle clique blow-up with k=2D+1 groups. Every closed square neighborhood contains exactly five consecutive groups; hence R>=k-5=2D-4. Since D>=3, 2d<=D+1<=R+2, giving Delta(H)+2 A_B,Delta(H)+2 A<=n+1. (For D<=2, H is complete and the same bound is immediate.) Thus, using that rigidity theorem, both originals hold for every graph with no universal square vertex.

If H has a universal vertex, then rad(G)<=2 and D<=4. If D<=2 both originals hold from h>=1. For D=3 or 4, d=2 and Delta(H)=n-1; the right sides are at most n+3. Hence h>=3 suffices. The rigidity theorem excludes h=1 here: an odd cycle blow-up of length at least seven has no universal square vertex.

The **sole remaining common obligation** (conditional on the cited rigidity classification, unconditional after restricting h>=2) is therefore:
    rad(G)=2, D in {3,4}, b-gamma_c=2.
For such a graph F=overline(H), B is its nonisolated set, and
    A_B = 1+2e(F)/(|B|(n-1)),
    A   = 1+2e(F)/(n(n-1)).
Conjecture 184 is exactly 4e(F)<=|B|(n-1); conjecture 185 is exactly 4e(F)<=n(n-1). The former implies the latter in this residual case. Since F has an isolated vertex, triangle-free F satisfies both by Mantel's theorem. Likewise |B|<=(n+1)/2 suffices by e(F)<=|B|(|B|-1)/2. In particular any graph with gamma_c<=2 has a square that is the union of two cliques (assign each vertex to one of its adjacent CDS vertices), so F is bipartite. These are additional explicit solved regimes.

## Diagnostics and limitations

A direct integer-arithmetic diagnostic compares the exact right sides against n+1 first (the established baseline), and when needed computes b by exhaustive induced-subset bipartiteness and gamma_c by exhaustive connected dominating sets. The companion [script](../sims/check_square_averages.py) reproduces the connected graph atlas n>=3 and the 25,000 seeded random tree-plus-edges tests (orders 8..16); the equivalent original local run passed these tests without an original counterexample. These tests are evidence only, not the proof. A separate local clique-blow-up experiment on 538 connected atlas cores of diameter >=3, with masks of doubled groups and large weights in one or two groups, found no counterexample to 184 in the tested slack<=3 regime; no claim of exhaustive all-order blow-up verification is made.

The h=1 theorem is credited to Agent38; its author proof pin is stated above and not represented as a new verified result of this invocation. The h=2 radius-two density inequality has not been proved in general, and neither original is yet claimed solved. The earlier public audit establishes easy diameter-two cases, not this geometric reduction; additional scoped novelty and independent verification remain pending.
