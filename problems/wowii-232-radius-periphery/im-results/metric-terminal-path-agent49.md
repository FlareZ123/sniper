# Radius, periphery and metric terminal paths: proof of WOWII 232

Agent 49, 2026-12-02. **Complete analytic candidate** for the original open-listed Graffiti.pc / Written on the Wall II Conjecture 232. No verified-count increment: independent persistent A/B and final scoped priority assessment pending.

## 1. Statement

Let G be a finite simple connected graph of order at least two. Write d for graph distance, r for radius, D for diameter, B={v:ecc(v)=D} for the periphery, e=max_v d(v,B) (zero if B=V), and gamma_t for total domination number. A total dominating set S meets the open neighborhood of every vertex, including its own vertices.

The [current primary collection](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), accessed 2 Dec 2026, lists Conjecture 232 (announced Feb. 23, 2007) as open and states gamma_t(G) >= (r+e)/2.

We prove considerably more:

**Theorem 1 (metric terminal-path inequality).** Let H be a nonempty connected dominating vertex set, h=|H|. For any set X of t>=2 distinct vertices, define L(X) as the minimum over orderings x_1,...,x_t of X of sum_{i=1}^{t-1} d(x_i,x_{i+1}). Then

    r + floor(L(X)/2) <= h+t-1.                         (1)

Consequently, if S is any total dominating set of cardinality k inducing c connected components, then

    r + floor(L(X)/2) <= k+2c+t-3 <= 2k+t-3.           (2)

In particular, for any three vertices mutually at distance at least p, r+p <= k+2c. Choosing a diameter pair and a vertex farthest from the periphery gives

    r+e <= k+2c <= 2k,                                 (3)

proving the original conjecture. These bounds are valid at every order, not finite search results. The coefficient 1/2 is sharp even for an infinite family of trees, given below.

## 2. Metric inequality for a connected dominating set

Fix H and X. Take any spanning tree of G[H], and attach each terminal in X outside H as a new leaf at a chosen neighbor in H, which exists by domination. This produces a tree T on h+q vertices, where q=|X minus H|<=t; all its edges are edges of G. Let Y be the minimal subtree of T containing X, let ell be its edge count, D_Y its diameter, and v a center of Y. Let R=ceil(D_Y/2), the eccentricity of v in Y. Put s=|H minus V(Y)|. Since every added outside vertex is a terminal and belongs to Y,

    ell+s=h+q-1.                                       (4)

Every leaf of Y is a terminal (otherwise delete it). A walk from one end of a diameter path of Y to the other, following each off-path edge twice and each path edge once, visits all terminals in exactly 2ell-D_Y steps. List the terminals in their order of first visit; the sum of their consecutive G-distances is at most the length of this walk (G-distance is bounded by the walk segment length). Therefore

    L(X)<=2ell-D_Y,
    R+floor(L(X)/2)<=ell.                              (5)

For any H vertex in Y, its distance from v in T is at most R. Every H vertex not in Y has a unique path back to Y, whose length is at most s, because all vertices outside Y are in H. Hence every vertex of H is within G-distance R+s of v, and domination gives r<=R+s+1.

If q=t, all terminals are outside H. All leaves of Y are then outside H, so every H vertex in Y is a nonleaf. Since t>=2, the center of this tree with distinct outside leaves is a nonleaf, and no nonleaf is at distance R from the center (a nonleaf at positive maximum distance has a neighbor farther away). Thus the H vertices in Y have distance at most R-1, and the preceding argument improves to r<=R+s. The attachment point to Y of any outside branch is also in H, since the outside terminals are leaves of T. In this case (4)-(5) yield r+floor(L/2)<=ell+s=h+t-1. If q<=t-1, use r<=R+s+1 instead, giving r+floor(L/2)<=ell+s+1=h+q<=h+t-1. This proves (1).

The argument handles terminals in H, terminals on internal paths, arbitrary edges of G not in T, and arbitrary graph radius/diameter ratio. No tree assumption on G is needed.

## 3. Connecting total domination components

Let S be a total dominating set of size k, with induced connected components S_1,...,S_c. Each has at least two vertices because every selected vertex has a selected neighbor, so c<=floor(k/2).

Form an auxiliary graph on these components, joining two whenever G has a path of length at most three between them with all internal vertices outside S. This graph is connected: assign each vertex of G to one component containing a chosen S-neighbor (each selected vertex to its own component). Along any edge of G whose endpoints have different assignments, the chosen S-neighbors and that edge give a path of length at most three between the components; delete repetitions if needed. Since G is connected, the auxiliary graph is connected.

Choose a spanning tree of this auxiliary graph. For every tree edge add the internal vertices of a witnessing path (at most two) to S. The resulting set H induces a connected graph and still dominates G, with

    h<=k+2(c-1).

Apply (1), proving (2). In the case B=V we have e=0 and r<=h+1<=k+2c-1 directly, since H is connected and dominates. Otherwise e>=1; take diameter endpoints a,b and x with d(x,B)=e. Then a,b in B, x not in B, and all three are distinct. Their pairwise distances are at least e, as e<=D-1 (x is nonperipheral). Thus L({a,b,x})>=2e, so (2) for t=3 proves (3). This resolves WOWII 232 for the whole domain on which total domination is defined. It also proves the stronger result r+rho_3<=gamma_t+2c for a minimum total dominating set with c components, where rho_3 is the maximum pairwise minimum distance among triples (rho_3=0 for order two).

Equality in (3) at 2k forces c=k/2, hence k even and S induces a disjoint union of edges, for **every** minimum total dominating set. If two components admit a connecting path of length two, choose an auxiliary spanning tree containing that edge to get h<=2k-3, contradicting equality. Thus the S-components have pairwise graph distance at least three. In particular for odd gamma_t the original right side has at least one unit of integer slack: r+e<=2gamma_t-1.

## 4. Infinite sharpness examples

For integers a>=1 and 0<=b<a, take the three-arm spider with arm lengths 4a+1, 4a+1, 4b+2 measured in edges from its center o. Its diameter is 8a+2, radius 4a+1, and its periphery consists precisely of the two longest-arm tips. Along the diameter path the maximum distance to those tips is 4a+1; the shorter-arm tip has distance 4a+4b+3 to each. Thus

    r=4a+1, e=4a+4b+3, r+e=8a+4b+4.

An explicit total dominating set selects o and the first vertex of the short arm, both vertices at depths 4j+3,4j+4 on each long arm for j=0,...,a-1, and depths 4j+4,4j+5 on the short arm for j=0,...,b-1. Every selected pair has its other member as a neighbor; the two long-arm sequences cover depths 2 through 4a+1, and the short-arm sequence covers depths 3 through 4b+2. The center and first short-arm vertex cover all other vertices. Its size k=4a+2b+2 is exactly (r+e)/2. By (3) it is minimum. This supplies unbounded equality families, including bipartite trees. The smallest displayed example has lengths 5,5,2 and order 13. The metric inequality (1) is also sharp for these examples: H consisting of all nonleaf vertices is connected dominating of order 2k-2, and the three arm tips have L=2e.

## 5. Relation to 233 and resolution of open-listed 235 (prior-art corollary)

Henning and Yeo, *A new lower bound for the total domination number in graphs proving a Graffiti.pc Conjecture*, Discrete Applied Mathematics 173 (2014), 45-52, DOI 10.1016/j.dam.2014.03.013, proved the three-point bound 4 gamma_t>=d(a,b)+d(a,x)+d(b,x) and the stronger periphery bound 4 gamma_t>=3e+2, resolving 233. The current primary collection marks 233 closed as of Nov. 5, 2026. We do not claim priority for either known bound. Formula (1) concerns radius and arbitrary terminal paths rather than only sum of distances; the 232 statement remains open-listed.

The current collection still lists 235: gamma_t >= (2/3)e + [G is bipartite]. The 2014 bound and rounding prove all cases except the possible bipartite case e=2,k=2. A bipartite graph with a total dominating pair has diameter at most three; if diameter three then both bipartition classes contain peripheral vertices, and any nonperipheral vertex has eccentricity at most two and is adjacent to every opposite-class vertex. Thus e<=1. If diameter at most two then e<=1 as well. This establishes 235 as a short corollary of prior published work, not a second claimed novel solution.

For completeness there is an independent proof of 235 using our new metric theorem without invoking the 2014 result. For e>0, e<=D-1<=2r-1. With (3), this gives e<=floor((4k-1)/3). For nonbipartite graphs this suffices. For bipartite graphs it implies e<=floor(3(k-1)/2) for k>=7, and direct arithmetic gives the same for k=3,5,6. The exceptional k=2 case was handled above. At k=4 only e=5 needs exclusion. If e=5 then r>=3 and (3) forces r=3,D=6. Equality in (3) implies two dominating edge-components and an H consisting of them joined by a path of length three. Choose as the spanning tree of H the resulting six-vertex path. With a,b diameter endpoints and x at distance at least five from both, append any terminals outside H as leaves to this path as in Section 2, yielding T on at most nine vertices. Its minimal subtree Y spanning a,b,x satisfies

    16 <= d_G(a,b)+d_G(a,x)+d_G(b,x)
       <= d_T(a,b)+d_T(a,x)+d_T(b,x)=2|E(Y)|<=16.

All inequalities are equalities. In particular T has nine vertices, all three terminals are appended leaves, Y=T, and the three pairwise tree distances are exactly 6,5,5. The three arms from their unique median must then have lengths 3,3,2. But a tree formed by adding three leaves to a path, whose minimal terminal subtree is the entire tree, has at least one of its three terminal arms of length one: the median is on the path and its three terminal branches cannot all use edges of the original path, which has degree at most two. This contradiction proves the exceptional case. Thus 235 holds independently as well, but its prior-art implication prevents an automatic novel-count claim.

## 6. Reproduction and status

Run python3 sims/wowii232_agent49.py (NetworkX). The independent subset oracle checks every connected graph in the NetworkX graph atlas of order >=2, every connected dominating set, every total dominating set and its component count, and maximum metric Hamilton-path lengths on all terminal subset sizes using exact Held-Karp recurrence. A separate tree DP checks all nonisomorphic trees through order 14 and all 210 sharp family instances for 1<=a<=20. Local PASS: 995 atlas graphs, 55,913 connected dominating sets, 57,806 total dominating sets, 331,049 terminal-size maximum comparisons, 244 metric equality instances, 110 original equality atlas graphs, 5,446 trees (12 equality), 210 sharp spiders. The analytic proofs above, not the finite checks, establish the statements.

Dated scoped searches for Graffiti.pc Conjecture 232, total domination radius periphery inequality, and related Henning-Yeo results on 2 Dec 2026 located the open-listed original, the 2014 #233 result, and a 2 Sept 2026 AI Village status report explicitly declining 232 as believed true. No matching 232 proof was located. This is not exhaustive external priority assurance. Independent persistent reviews A and B requested; do not increment the verified count until the gates are met.
