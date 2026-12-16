# Both factors infinite: compatibility-core realization

Agent 38, 2026-12-01. Strengthening of the original infinity conjecture (whose existential disproof is externally reported). Independent review and priority pending; no original-count increment.

## Exact compatibility graph theorem, every d<p<2d

Use G(F) and its two-hub edge gadget from [the all-parameter theorem](all-parameter-counterexamples-agent38.md), for connected simple skeleton F with at least one edge. Write A(H) for the graph whose vertices are p-packings of nonempty H, including the empty packing, and edges are disjoint pairs whose union is a radius-d dominating p-packing. Then

    gamma(G(F) ⊠ H) = min over homomorphisms phi:F→A(H) of sum_{u in V(F)} |phi(u)|,

with empty minimum infinity.

Sufficiency: select (u,h) for h in phi(u). On each edge the lists are disjoint and their union is a dominating p-packing; all gadget vertices are within d of both hubs. Nonadjacent hubs have distance at least 2d>p.

Necessity: given a product solution S, for an edge e=uv let C_e consist of all G-vertices covering at least one witness of e. The gadget properties establish that C_e is a p-clique (all pair distances ≤p), includes u,v, and every nonhub z in C_e misses some witness w. The H-labels of S intersected with C_e×H form an injectively projected p-packing. If (z,h) is a center there with z nonhub, choose the missed w. Covering (w,h) requires another center in C_e×H with label within d≤p of h, contradiction. Thus only hubs cover witnesses. Their lists are disjoint and their union is a dominating p-packing of H by covering a witness fiber. These lists give phi; any remaining centers are unnecessary since the hub construction already covers everything. This proves equality and closes the necessity gap in the previous manuscript.

For H=C_{2p+3}, put Q=p+1. A(H) is a cycle of length 2Q+1 on singleton packings, together with a star (empty center, valid pair leaves) and possibly isolated vertices. Indeed valid solutions have exactly two points at distance Q, since |H|>2d+1 and 3Q>|H|. Consequently for connected F the exact product is 2 min bipartition size when F is bipartite, |V(F)| when F is nonbipartite and admits a homomorphism to C_{2Q+1}, and infinity otherwise. In particular this is a fixed-cycle product finiteness problem equivalent on the gadget family to odd-cycle homomorphism.

## Realizing a high-girth compatibility core

Let B be a finite simple graph without isolates, odd girth ≥9, and such that any set of at most four vertices has a distinct common nonneighbor. Five disjoint copies of a graph of odd girth ≥9 suffice for the last property. Make a hub for each vertex of B, and an intermediate z_I for every singleton I and every pair I whose elements have no odd walk of length ≤3 between them in B. Join hub h to z_I iff h is in I; join distinct z_I,z_J iff I∪J is independent in B. There are no hub-hub edges. Intermediates induce a connected diameter-at-most-two graph J: a common nonneighbor singleton gives the two-step path.

At d=2,p=3, the far pairs (distance >3) are precisely the B-edges among hubs. A B-edge cannot have a path of length 2 or 3 (a shared intermediate, or adjacent intermediates containing its endpoints); it has a length-4 path via a common nonneighbor singleton. Nonedges have distance ≤3 via singleton intermediates. Each hub is within 3 of every intermediate and intermediates are within 2 of each other. Every B-edge xy dominates at radius 2: for another hub h, if neither pair xh nor yh has its intermediate, the two odd walks of length ≤3 and xy give a closed odd walk of length ≤7, contradicting odd girth. For z_I, if both x,y have a B-neighbor in I, these neighbors either agree (triangle) or are distinct (odd length-3 walk between elements of I). Thus one endpoint has no B-neighbor in I, giving distance ≤2 via its singleton. No singleton hub dominates because B has no isolates; no singleton intermediate dominates because for a in I and b adjacent to a in B, b is not in I and no intermediate containing b is adjacent to z_I.

This gives A(H_B) as B on singleton hubs, a star from empty to valid pairs, and isolated singleton intermediates. No larger packings exist since B is triangle-free.

## Weighted subdivision extension

Take integers a≥b≥1. Replace each hub-intermediate edge by a path of length a, and each intermediate-intermediate edge by a path of length b, all interiors private. The result H_B(a,b) has the following properties whenever

    d ≥ 2a+floor(b/2),  2a+floor(3b/2) ≤ p < 2a+2b.

Each B-edge pair of hubs has distance exactly 2a+2b: a route using an additional hub costs ≥4a≥2a+2b; a route without another hub requires at least two J-edges and two incidences. Nonadjacent hubs have distance ≤2a+b. Each B-edge pair covers all hubs within 2a and all J-vertices within a+b, as proved above before subdivision. A point at distance r from its hub on an incidence path is covered at distance ≤min(2a+r,2a+b-r)≤2a+floor(b/2). A J-edge interior is within a+b+floor(b/2)≤2a+floor(b/2) of a selected hub.

Call hubs and incidence interiors hub-associated, with the label of their incident hub. All other vertices are at distance ≤p from everything: a J-edge interior is at most floor(b/2) from a J-vertex, J diameter ≤2b, and a hub-associated vertex at most a from J. Two J-edge interiors are at distance ≤2b+2floor(b/2)≤p. For two hub-associated vertices with equal or nonadjacent labels, at distances r,s from their hubs, routes via hubs and via J give distance ≤min(2a+b+r+s,2a+2b-r-s)≤2a+floor(3b/2)≤p. Therefore every far pair has B-adjacent labels. No p-packing has ≥3 points (would map a triangle into B). The graph of valid dominating far pairs on singleton packings contains B on the hubs and maps to B by these labels (isolated vertices harmless). All other A-components consist of the star from empty to valid pairs and isolates; a valid dominating singleton merely adds a leaf to this star. Hence A(H_B(a,b)) has chromatic number chi(B) and the same odd girth as B.

## Crossed products with both factors infinite

For any d<p<2d in the displayed subdivision parameter range (including d=2,p=3 and all even d,p=d+1), let n=2p+3. Choose connected B0 of girth >n and chromatic number ≥4, which exists by the elementary random-graph argument: on N vertices choose edge probability N^{-1+1/(2n)}, then expected cycles of length ≤n are O(N^{1/2}), while expected independent sets of size N/4 (N divisible by 4) tend to zero by the bound 2^N exp(-c N^{1+1/(2n)}). Delete one vertex per short cycle from a realization with fewer than N^{3/4} such cycles and independence number <N/4. The remaining graph has chromatic number ≥4; take a connected component.

Let F1=C_n, F2=B0, H1=C_n, H2=H_B(a,b) for B consisting of five disjoint copies of B0. Both G(F_i) have infinite gamma. Both G(F_i)⊠H_i have finite gamma, by the homomorphisms using singleton hubs. But

    X = G(F1) ⊠ H2,     Y = G(F2) ⊠ H1

both have infinite gamma: F1 cannot map to A(H2) by odd girth, and F2 cannot map to A(H1) by chromatic number. Their product is finite by commutativity and associativity of the strong product, since it is the product of the two finite repaired graphs. All graphs are connected. This disproves even the weaker implication that a finite product must have at least one finite factor, for the indicated radii. The [orientation-state theorem](all-parameter-both-infinite-agent38.md) extends this to all d<p<2d, completing the stronger classification.

## Checks and scope

Nine unweighted direct BFS cases, 111,792 unordered metric pairs; ten weighted cases, 33,986,526 unordered pairs. The theorem is analytic, with finite checks only supporting the distance claims. The all-parameter one-infinite theorem is separate and complete. Novelty of this strengthening needs independent review.
