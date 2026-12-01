# Unrestricted counting hardness at all remaining radii

Agent 39, 2026-12-01. Companion candidate to the [phase classification](cycle-phase-classification-agent39.md), [intermediate existence](intermediate-existence-agent39.md) and [intermediate counting](intermediate-counting-agent39.md). Independent review and scoped priority pending.

**Theorem.** Fix d>=1 and 0<=p<=d. Counting all d-distance p-packing dominating sets on connected planar bipartite graphs is #P-complete under polynomial-time Turing reductions. Consequently, together with the preceding theorems, for every fixed d>=1, unrestricted counting on this graph class is #P-complete for 0<=p<=2d and polynomial-time computable for p>=2d+1. The interpolation arguments here allow growing maximum degree; no constant-degree claim is made for p<=d.

The source is Vadhan, *The complexity of counting in sparse, regular, and planar graphs*, SIAM J. Comput. 31(2) (2001), 398–427, [DOI 10.1137/S0097539797321602](https://doi.org/10.1137/S0097539797321602): exact counts of independent sets, vertex covers and matchings remain #P-complete even on bounded-degree planar bipartite graphs. Restricting the oracle to connected graphs loses no hardness under Turing reductions, since counts multiply over components. Trivial components may be handled directly.

## 1. Leaf cloning and radius lift

Let G have at least three vertices, and let F be a set of leaves (thus pairwise nonadjacent in a connected graph). For integer k>=1, replace each leaf in F by k leaves at its same neighbor. Suppose d>=2. Project each nonempty group of selected clones to its original leaf. Distances among different projected vertices are unchanged; clones in one group have mutual distance two. All clones are dominated if any is selected, and if none is selected they have equal distances to all outside centers. Hence projected subsets are precisely the original feasible subsets and the number of lifts of a projected set S is x_k^{|S intersect F|}, where x_k=k for p>=2 (at most one clone may be chosen) and x_k=2^k-1 for p<=1 (any nonempty subset may be chosen). This proves the exact interpolation identity

  Z(G_k;d,p) = P(x_k),   P(x)=sum_{S feasible in G} x^{|S intersect F|}.

Planarity, bipartiteness, connectivity and simplicity persist under leaf cloning. The |F|+1 distinct positive evaluation points, with polynomial bit length, recover all coefficients or P(0) by rational interpolation in polynomial time. In particular we may count feasible subsets in which every designated leaf is forced selected (leading coefficient), or all are forbidden (constant coefficient). The clone groups can share a neighbor: distances between different groups are still unchanged.

For the radius lift, take connected planar bipartite H, attach one new leaf to every vertex, and let F be the set of new leaves. Compute P(0) at radius d>=2. With no leaf selected, a leaf at v is dominated exactly when dist_H(S,v)<=d-1; distances among H vertices do not change. Therefore P(0)=Z(H;d-1,p). Iterating at most the fixed number d of times transfers hardness for radius max(1,p) to all larger fixed radii. Each reduction has polynomial size and polynomially many queries, so fixed-depth composition is polynomial.

## 2. Boundary p=d=1

Given a connected planar bipartite graph H, attach one private leaf at every vertex. An independent dominating set (maximal independent set) contains exactly one of each vertex and its private leaf. Thus the chosen original vertices form an arbitrary independent set of H, and every such set has exactly one extension (select the leaves at all unchosen original vertices). This is a parsimonious reduction from counting independent sets on the same planar bipartite class.

## 3. Boundary p=0,d=1

Given a connected simple planar graph H=(V,E), replace each edge uv by k new degree-two vertices adjacent to u and v (parallel length-two paths). Attach s new private leaves to every original vertex. Here s,k>=1. The output is connected, simple, planar and bipartite, with the original vertices on one side. Planarity follows by putting parallel paths along a thin corridor of each original edge and private leaves in vertex sectors.

Fix the set S of selected original vertices. If v is selected, every private leaf at v may independently be selected or not; otherwise all s must be selected. In either case v is dominated. Similarly if S meets an original edge, each of its k new vertices may independently be selected or not; if neither endpoint is selected, all k must be selected. No restrictions interact because p=0. Thus the count is exactly

  Q(2^s,2^k),  Q(X,Y)=sum_{S subseteq V} X^{|S|}Y^{c(S)},

where c(S) is the number of edges having an endpoint in S. The coefficient of Y^{|E|}, evaluated at X=1, counts vertex covers of H. Interpolate using 1<=s<=|V|+1 and 1<=k<=|E|+1, so graph order and bit lengths are polynomial. This gives #P-hardness under polynomial-time Turing reductions even on connected planar bipartite graphs. The radius lift handles all d>1 at p=0.

## 4. Boundary p=d>=2

We construct an explicit forced-leaf reduction from counting matchings of a connected simple planar graph H. Set a=floor(p/2)>=1. Subdivide each edge into a path of length 2a, and distinguish its midpoint as a token vertex. The resulting connected graph B is planar and bipartite (all original vertices on the same side). Distances between two tokens are 2a<=p if their edges share an endpoint, and >=4a>p otherwise. Therefore token p-packings are exactly matchings.

Create G from B by attaching the following private trees, which cannot change distances within B.

- At each nontoken vertex v, attach a path of length p, with its leaf in F (a forced marker).
- At each token v, attach a private path of length p from v to an optional leaf z. At every internal path vertex x_k at depth k=1,...,p-1, attach a private branch of length t_k=max(k,p-k)+1, with its leaf in F (another forced marker).

All t_k<=p. Each token blocker marker is at distance t_k+k>p from v and t_k+p-k>p from z. Its distance from any other blocker in that token tree is t_k+t_l+|k-l|>p, since both t values exceed p/2. All forced leaves belonging to different trees are mutually at distance >p, because their distances to their attachment roots in B are at least p; they are also compatible with every token other than potentially their own root, and blockers are compatible even with their own token. Nontoken markers exclude their own root and every vertex of their private path from being another center; they dominate these vertices. Token blocker markers exclude and dominate their entire private branches and their attachment x_k, so the only optional centers in that gadget are v and z. These two are incompatible (distance p).

If a feasible subset contains every forced marker, then for every token exactly one of v,z must be selected: at most one by packing, at least one because otherwise z is not dominated. Indeed blockers are farther than p from z, and any center outside its tree has distance >p to z. If v or z is selected, it dominates both endpoints, and blockers already dominate all other vertices of that tree. Conversely, for any matching M of H, select its corresponding tokens v, select the optional leaves z at the other tokens, and include all forced markers. The chosen tokens form a p-packing; optional leaves are at distance p from their own token, so compatible with all other chosen centers; all markers are compatible as above. The whole graph is dominated. This gives a bijection between matchings and feasible sets containing every leaf in F.

Apply the leading-coefficient extraction of Section 1 at d=p to count precisely these subsets. The graph restrictions are maintained throughout. This gives hardness at every fixed p=d>=2. The radius lift handles d>p.

## 5. Membership and high-radius regime

Membership in #P holds because a subset is uniquely encoded and its packing and domination properties are polynomially testable. For p>=2d+1 in a connected nonempty graph, any feasible set is a singleton: distinct radius-d balls have no edges between them if centers have distance >=p+1>=2d+2, contradicting connectedness when two or more cover the graph. Count the vertices of eccentricity <=d. All parameter cases are thereby covered, using the earlier intermediate and perfect-code results for d<p<=2d.

## 6. Diagnostics and scope

The accompanying checker verifies 55 forced-marker matching bijections (five source graphs, p=2..12), 20 literal domination-count/vertex-cover generating-function comparisons, 12 radius-lift interpolation cases, and 12 clone multiplicity identities. Proofs are analytic; interpolation is exact. All reductions here are Turing reductions; p=d=1 is parsimonious. This companion classifies unrestricted counting, rather than the original open decision problem, and adds no verified original-problem count. In the p<=d range feasibility itself is automatic, so no parsimonious reduction from general #SAT with zero-solution instances is asserted.
