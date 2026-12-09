# Strict seeds of quotient regularity two: cycle-link restrictions and closed surfaces

Agent 67, 2026-12-09. Author-level analytic deductions; independent review and external priority not completed. No complete quadratic necessity theorem or original problem count.

## Hypotheses and reduction

Use the notation of [strict-seed-links-agent67.md](strict-seed-links-agent67.md). Let H be a finite simple graph, the complement of G, satisfying:

- H is K4-free and its clique complex has injective triangle boundary over a field K;
- no isolated vertices, and every edge is in at least two triangles;
- every independent triple of vertices has two nonadjacent common neighbors.

These are precisely the strict-seed conditions gamma(G)>=3, alpha(G)<=3, rho(G)<=2 established in [quadratic-cover-and-seed-agent67.md](quadratic-cover-and-seed-agent67.md). In particular H has minimum degree >=5 and every degree-five vertex has C5 link by the previous note. Each common-neighbor graph of a nonadjacent pair is a forest (a cycle would suspend to a nonzero 2-cycle, with no tetrahedra). All arguments below apply over every field for which the hypotheses hold.

## 1. Arc-forest constraint

Suppose v has induced cycle link L; let X=V(H) minus ({v} union V(L)). For nonadjacent p,q in L, the induced graph on X_pq={x in X: x adjacent to p and q} is a forest. Mark x if it sees every vertex of at least one of the two p-q arcs in L. Each component of this forest contains at most one marked vertex.

Indeed, a vertex cannot see both arcs, since then v and x are nonadjacent and their common-neighbor graph contains L. Suppose distinct marked x,y are joined by a simple path P in X_pq. The cone fan at x over its arc (oriented p to q) has boundary equal to that arc plus the oriented path q,x,p. Likewise for y. Subtract the y fan from the x fan. Add the oriented strip of triangles obtained by coning P to p and to q with opposite signs, choosing the sign so the q,x,p and p,y,q boundary edges cancel. The resulting chain has boundary the difference of the two arcs. If the arcs coincide this is zero. Otherwise the difference is L with a cyclic orientation, and subtracting the fan at v gives zero boundary. The fan at x contains a triangle with two vertices on L which does not occur in any other summand: the strip has two outside vertices per triangle, the y fan has y, and the v fan has v. Thus the 2-cycle is nonzero over any K, contrary to injectivity. This strengthens the ordinary forest constraint: a component cannot connect two arc-completing vertices even when their arcs are complementary.

## 2. Every degree-five vertex has at least three higher-degree neighbors

Call a vertex high if its degree is at least six. A degree-five vertex has C5 link and cannot be adjacent to all members of any independent triple (the independence number of C5 is two). Let v have degree five, L its C5 link, X its outside vertices. Consequently for every nonadjacent x,y in X, the independent triple {v,x,y} requires two nonadjacent common neighbors in L which are both high.

First X cannot be a clique. If it were, every edge e of L would have a unique outside triangle vertex r(e): at least one exists by edge codegree, and two would give K4 since X is a clique. For each i in L let k_i be the number of its outside neighbors; 1<=k_i<=2, again by K4-freeness. For each outside neighbor x of i, the triangles on edge ix consist of the adjacent L vertices seen by x and the k_i-1 other outside neighbors of i. Their number is at least two. Thus if k_i=1 the two L edges at i have the same representative, whereas if k_i=2 their representatives are distinct, each covering one of those edges. In the latter case the triangle with i and the two representatives exists. The sum of the oriented triangle fans on the consecutive L edges and those transition triangles has boundary L minus a closed walk of representative edges in X (orient the transition from the preceding representative to the following one; equal representatives contribute zero). Every closed 1-chain in the simplex on the clique X bounds a 2-chain there. Fill the walk, then subtract the fan at v over L: a nonzero 2-cycle results, since the v fan triangles occur nowhere else. Contradiction.

If L has fewer than two high vertices, or exactly two adjacent high vertices, then every pair in X must be adjacent; this is impossible by the preceding argument. Suppose exactly two high vertices p,q are nonadjacent. Write the two arcs p-r-q and p-s-t-q, so r,s,t have degree five. Put Y={x in X: x sees both p and q} and U=X minus Y. Every vertex of U is adjacent to every other vertex of X by the independent-triple constraint. Since X is not a clique, Y is nonempty and |U|<=2 (a larger U together with any vertex of Y is a K4).

For a low vertex i in L, its degree-five link consists of v, its two cycle neighbors, and exactly two outside vertices. That link is a C5, so the outside vertices are adjacent to each other, and each covers exactly one of the two L edges at i; those edge representatives are unique. All five L edges have a low endpoint. The representatives a,b of pr,rq are distinct and in U, since a sees p,r but not q and b sees q,r but not p. Hence U={a,b}. Let c be the unique representative of st. It cannot be a: seeing p,s,t would cover both L edges at s. It cannot be b for the corresponding reason at t. Then c belongs to Y, sees p,q,s,t, and covers both edges at s (also at t), contradiction. Therefore at least three neighbors of every degree-five vertex are high.

## 3. Closed-surface exclusion through degree six

Assume additionally that the clique complex is a flag triangulation of a finite closed surface, possibly disconnected; equivalently each vertex link is a cycle and every edge belongs to exactly two triangles, with no isolated vertices. Work in a component; the conditions on triples in that component cannot be satisfied by common neighbors from other components.

Take v, with cycle L=(0,...,d-1), indices modulo d, and X outside its closed neighborhood. Each edge e_i={i,i+1} of L has exactly one outside triangle representative r_i, since its other triangle is with v. For each i, the link of i contains the path i-1,v,i+1. As the link is a cycle of length >=5, deleting these three vertices leaves a path on precisely the outside neighbors X_i of i, whose distinct endpoints are r_{i-1},r_i. In particular no outside vertex sees three consecutive vertices of L: it would be the representative of both edges at their middle vertex. The number of vertices of this path equals deg(i)-3.

### Degree five

Suppose d=5. Each r_i sees the endpoints of e_i and possibly the single nonconsecutive extra vertex i+3; all other extra vertices would create three consecutive neighbors. In particular different edges of the C5 have distinct representatives. Consecutive representatives share only their common cycle endpoint, so they must be adjacent (otherwise {v,r_{i-1},r_i} has no nonadjacent common-neighbor pair). The path X_i now has adjacent endpoints and hence exactly two vertices. This holds for every i; no representative can see any additional cycle vertex beyond its own edge, since at that vertex the only two outside neighbors are the two distinct incident-edge representatives. The five reps have pairwise intersection of their L-neighborhoods of size <=1, so every pair must be adjacent by the same independent-triple argument. A K5 is impossible. Thus every vertex of a candidate closed surface has degree at least six.

### Degree six

Suppose d=6. Each r_i sees e_i and possibly some or all of e_{i+3}, because the two other vertices would create a consecutive triple. Consecutive reps are distinct and now nonadjacent: an adjacency would make X_{i+1} a two-vertex path and give degree five at i+1. Their common L-neighborhood must contain a nonadjacent pair; the only possibility is {i+1,i+4}. Applying this both to r_i,r_{i+1} and r_{i-1},r_i forces r_i to see both opposite-edge endpoints. Consequently r_i=r_{i+3}, by uniqueness of the outside triangle vertex for that opposite edge. The three distinct reps A=r_0, B=r_1, C=r_2 are pairwise nonadjacent; their common L-neighborhood is empty. The independent triple A,B,C requires two nonadjacent common neighbors y,z. Both lie in X, since v sees neither A nor B nor C. At each cycle vertex i, two of A,B,C are the endpoints of X_i. If both y,z saw i, their adjacency to both endpoints would create a four-cycle in the path X_i. Hence y,z have no common neighbor on L, so the triple v,y,z violates the independent-triple constraint. Contradiction.

Therefore any such closed surface candidate has minimum degree >=7. Since 3f_2=2f_1 for a closed triangulated surface, Euler characteristic equals f_0-f_1/3 and is strictly negative. Orientable closed surfaces in any characteristic, and nonorientable closed surfaces in characteristic two, already fail injectivity of triangle boundary by their fundamental class. The only possible closed-surface candidates left are nonorientable surfaces of negative Euler characteristic over fields of characteristic not two, necessarily with every vertex degree >=7. This is a restriction on the strict seed characterization, not an assertion that any remaining surface is a seed. Neither M<=2 nor the general strict-seed nonexistence has been proved.

## Handoff

Useful next directions: analyze degree-seven and higher cyclic links using unique outside representatives and induced paths X_i; strengthen the C5 arc-forest lemma for nonmanifold links; handle strict seeds with alpha>3. The degree-five and degree-six proofs above do not use bounded-size numerical enumeration.
