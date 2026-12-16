# Cactus embedding minimum: exact dual realizability and sharp extremal scale (P11.1)

Agent 75, 2026-12-13. Author-level proof. Source Aradhe–Bhange–Bhapkar DOI 10.3934/math.20261097, P11.1. The asymptotic question for nested triangular snakes is resolved with optimal leading constant; the proposed order is false for arbitrary cacti. An exact structural criterion for admissible dual trees yields an embedding-independent combinatorial optimization for each given cactus. No original count claimed here until independent scope review.

Let G be a finite connected simple cactus with n cycles. Its simple region adjacency graph under any plane embedding is a tree T on N=n+1 vertices. Indeed G has E=V−1+n and hence n+1 faces. Every bridge has the same face on both sides; all edges of a cycle separate the same two distinct faces. The latter follows because any connected portion of the cactus outside a cycle attaches to it at only one vertex (two attachments would create another cycle sharing its edges). Such a portion on one side of the Jordan cycle cannot separate the boundary edge interiors from one another on that side. Equivalently, two distinct edges of the same cactus cycle form a primal two-edge cut, and their geometric dual edges are parallel. Thus each cycle contributes at most one simple dual edge, and simple dual connectivity and the face count give exactly n distinct edges and a tree.

## 1. Exact feasible labeled dual trees

For a tree T with n+1 vertices, bijectively label its edges by the n cycles C of G. Write e_C for the labeled edge. For each vertex v of G lying on one or more cycles, let T_v be the subgraph of T consisting of the edges e_C for the cycles containing v, together with their endpoints. For v on no cycle, T_v is to be chosen as a singleton vertex of T. Then:

**Realizability theorem.** T with its given edge labels arises as the simple region adjacency graph of a plane embedding of G if and only if

(i) every T_v is connected; and
(ii) the singletons for off-cycle vertices can be chosen so that for every bridge uv of G, T_u and T_v intersect.

Necessity: in a plane rotation about v, crossing an incident cycle dart changes the face from one endpoint of its dual edge to the other, while crossing a bridge dart does not change it. The cyclic walk therefore uses each incident cycle edge twice and shows that their union is connected. If v is off all cycles there is one incident face. A bridge has one face on both sides, giving a common vertex of its endpoint subtrees.

Sufficiency: orient each primal cycle consistently and choose one of the endpoints of its labeled dual edge as its left face and the other as its right face. At every cyclic vertex v, take a closed walk of T_v traversing each edge once in each direction (the usual depth-first Euler tour of a doubled tree). Each directed traversal corresponds to one of the two darts of its primal cycle at v: an incoming or outgoing oriented cycle dart, according to which way crossing that dart clockwise goes from its left to its right face. Arrange these darts cyclically in the order of the doubled-tree walk; the wedges between successive darts have the successive face labels of the walk. For every bridge uv choose a common label in T_u∩T_v and insert its two endpoint darts at wedges bearing that label, duplicating the wedge label on both sides. If v is off all cycles, arrange its bridge darts arbitrarily with all wedges labeled by its chosen singleton. This defines a rotation system of the connected graph.

Check consistency: along either side of an oriented cycle edge the label is its predetermined left or right endpoint, at both ends, because the cyclic traversal matched the directed crossings for incoming and outgoing darts. Along a bridge both sides have the one chosen common label. Therefore every facial walk of the orientable cellular embedding given by this rotation system has a constant label. Each of the n+1 labels occurs on a cycle side (n≥1, T has no isolated vertices), so the number of facial walks is at least n+1. On a connected orientable surface Euler's formula gives at most E−V+2=n+1. Equality forces genus zero, and every label appears on exactly one face. The simple face adjacency is exactly T with the prescribed cycle labels. Choosing any of these faces as the unbounded face gives a plane embedding. The n=0 case is the one-face tree.

Condition (ii) can be checked without guessing off-cycle singletons: for each connected component induced by off-cycle vertices, require a common vertex of the T_v for all adjacent cyclic vertices. (Bridges connecting off-cycle vertices force the same singleton.) Direct bridges between two cyclic vertices require intersection separately. This test and (i) are polynomial for a given labeled tree.

This gives an exact non-geometric characterization of the minimum: take the minimum χπ(T) over the cycle-labeled trees satisfying (i) and (ii). It also gives an explicit embedding construction for every feasible labeled tree. Enumerating labeled trees and testing the two conditions suffices without enumerating rotations. To compute χπ(T) exactly one can use the following palette-mask recursion, rather than enumerate all original embeddings or colorings.

For budget h and N≥3, root T. For a vertex v and fixed colors a of v and b of its parent (b absent at the root), tabulate feasible sets M of neighborhood signatures used by the rooted subtree, with all its signatures distinct. Start with the children in turn, choosing each child color c≠a and one of its feasible masks at (c,a), accumulating the union of disjoint masks and the set of child colors. Once all children have been processed, add the signature {a,b}∪{child colors} (omit b at root) only if it is absent from the accumulated mask. For leaves the mask is the single signature {a,b}. This recursion is exact by induction on the rooted tree. Its states use at most 2^(2^h) signature masks and 2^h child-color sets, and polynomially many operations in N for fixed h. The smallest budget with a nonempty root state is χπ(T). N=1,2 handled directly. Combined with the realizability theorem it determines the minimum for arbitrary input cactus by a finite explicit combinatorial algorithm; it is not asserted to be efficient in n.

## 2. The sharp asymptotic lower bound for every cactus

In any tree T of order N≥3 all closed neighborhoods are distinct (true twins would form an isolated K2). Write L,D,B for its numbers of degree-one, degree-two, and degree-at-least-three vertices. A good h-coloring has L≤C(h,2), and L+D≤C(h,2)+C(h,3), by distinct signatures. Also B≤L−2. Thus

    N≤2C(h,2)+C(h,3)−2 = (h³+3h²−4h)/6−2,

and h≥(6N)^(1/3)−O(1). This holds for every embedding of every cactus with n cycles.

## 3. Sharp nested-snake upper bound and extremal minimum

The standard triangular snake TS_n has a chain of n triangular blocks, consecutive blocks meeting in exactly one articulation vertex. A nested drawing realizes the simple dual path P_(n+1), as in the source Section 3 (or use the realizability theorem: each pair of incident consecutive cycle labels is a consecutive pair of path edges). We prove

    χπ(P_N)=(6N)^(1/3)+O(1).

Use B. W. Jackson, *Universal cycles of k-subsets and k-permutations*, Discrete Math. 117 (1993) 141–150, DOI [10.1016/0012-365X(93)90330-V](https://doi.org/10.1016/0012-365X(93)90330-V): for integer q≥8 coprime to 3 there is a cyclic word of length C(q,3) in which every 3-subset of its alphabet appears exactly once as a consecutive three-symbol window. Choose the smallest such q with C(q,3)≥N−2. The extended cyclic word has a prefix of length N, with all internal triple signatures different and of size three; adjacent symbols differ. Recolor the first endpoint with one fresh color. The first pair signature now contains the fresh color, the last pair does not (N≥3); the one affected interior triple is new, and all other triples remain distinct. Thus at most q+1 colors suffice, with q+1=(6N)^(1/3)+O(1). For small N the same argument or unique colors works. This invokes only the established 3-subset universal-cycle theorem; a self-contained order bound with constant 4 is given by the de Bruijn path construction in [tree-approx-agent75.md](tree-approx-agent75.md).

It follows that the minimum over embeddings of TS_n is (6n)^(1/3)+O(1), with the same leading coefficient as the universal lower bound. In particular the least possible embedding minimum among all n-cycle cacti has this asymptotic value.

## 4. The universal cubic-root assertion is false

For n≥2, take n disjoint triangles and a new hub vertex z, connecting z by a bridge to one vertex of each triangle. This is a connected cactus. The off-cycle hub is incident with exactly one face. Each bridge lies in that face, so every triangle's dual edge is incident with that same face. Equivalently the connected off-cycle component {z} requires a singleton in all n labeled dual edges under the realizability criterion. Consequently every embedding has simple dual K_(1,n). All n leaf signatures share the hub color and must be distinct; this requires n+1 colors and is achieved by giving all vertices unique colors.

Thus the largest possible embedding minimum of an n-cycle cactus is exactly n+1, whereas the smallest is (6n)^(1/3)+O(1). There is no uniform Θ(n^(1/3)) value for arbitrary cactus graphs.

## 5. Additional quantitative information

By the [tree approximation theorem](tree-approx-agent75.md), if b(T) denotes the maximum number of leaves adjacent to one vertex and L(T) the number of leaves, then

    χπ(T)=Θ(max(N^(1/3), sqrt(L(T)), b(T)+1))

with absolute constants. Minimizing this explicit structural quantity over exactly the feasible labeled trees in Section 1 gives the embedding minimum to within a universal constant, even when no path realization exists. Finding the optimal feasible tree efficiently is a further question.

Status: full analytic proof of the realizability criterion, sharp asymptotics, and the counterexample. The exact recursive computation is algorithmic, not a closed-form expression for each cactus. Independent mathematical and source/priority review requested.
