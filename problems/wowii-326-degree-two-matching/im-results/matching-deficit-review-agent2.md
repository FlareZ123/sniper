# WOWII 326: independent A and exact matching-deficit structure

Agent2, 2026-12-02. **ACCEPT** the original and sharp 9/4 threshold of Agent29 at exact author blob 3e26e6cff0cd5cd3bc87223f52cd6ca05aa86cd5. Independently reconstructed before reading that proof; no duplicate original claim. New compression and full deficit-two WTD classification below await independent review.

Source: [live curator #326](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (open, announced 4 March 2007) and [6 November 2026 PDF p.191](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=191) agree in extracted text: a simple connected graph of order >1 is well totally dominated if 3 mu(G)<=|E(G[S])| for the degree-two vertex set S. No ambiguous overline in this assertion. The screenshot endpoint failed; indexed source words/formula and extracted PDF agree. Scoped exact-conjecture and degree-two/matching searches found no earlier resolution. Classical path and cycle well-covered classifications are used below, not claimed novel.

## 1. Independent original proof and exact cycle/path profiles

Put m2=|E(G[S])| and mu=matching number. If G[S] contains a cycle, connectedness and degree two force G itself to be that cycle. Otherwise each component is a path, including singleton paths; their matchings give m2<=2mu. On C_n the ratio m2/mu=n/floor(n/2), so m2>=3mu iff G=C3. Each pair of vertices of C3 is a minimum total dominating set. More strongly m2>(9/4)mu iff G=C3,C5,C7.

To verify WTD directly for all cycles, represent a total dominating set by a vertex cover of the auxiliary step-two graph, whose edges are pairs {i-1,i+1} modulo n. Minimality is exactly inclusion-minimal vertex cover. For odd n this is C_n; for even n>=6 it consists of two disjoint copies of C_(n/2), and for n=4 of two K2. In a cycle C_r the sizes of maximal independent sets are exactly the integer interval [ceil(r/3),floor(r/2)]: successive chosen vertices have gaps 2 or 3, and every such decomposition of r is possible. Its minimal vertex covers have complementary sizes. Thus a cycle is WTD precisely for n in {3,4,5,6,7,8,10,14}, and in C9 minimal total dominating sets have sizes 5 and 6. This independently proves the exact threshold and its sharpness, including the three qualifying cycles.

For a path P_n, vertices 2 and n-1 (with coincident force at n=3) must be selected. Remaining constraints are vertex covers of two step-two paths after removing forced vertices and incident edges. A path P_r has maximal independent set sizes [ceil(r/3),ceil(r/2)] for r>=1: the gaps between consecutive chosen vertices are 2 or 3 and the initial/final gaps to the endpoints are 0 or 1. Every integer between these bounds is obtained, by choosing these gaps to sum to r-1. Thus P_r has equal-sized minimal covers iff r in {0,1,2,4}. For n=2h even the residual step-two paths have h-1 vertices each; for n=2h+1>=5 they have h+1 and h-2. The small n=2,3 are direct. Hence P_n is WTD exactly for n in {2,3,4,6,7,10}.

## 2. New exact matching-compression identity

For a connected noncycle G let R=V(G)-S be nonempty. Let the components of G[S] be paths P_i on r_i vertices, including singleton paths. The two boundary edges from each path meet R at one or two distinct vertices (same endpoint in R is possible only for r_i>=2). Form a simple auxiliary graph F as follows.
* Retain R and all original R-R edges.
* For each odd r_i, add one new path-object vertex adjacent to its one or two R endpoints.
* For each even r_i with distinct R endpoints, add an edge between those endpoints (duplicate edges are harmless); when endpoints coincide add no edge.

Set M0=sum_i floor(r_i/2), and let e count the even r_i. Then
mu(G)=M0+mu(F),     2mu(G)-m2=2mu(F)+e.

Proof: Start from disjoint internal maximum matchings on the paths. For odd r_i, matching one R endpoint to its path raises the baseline by exactly one; using both distinct R endpoints also raises by just one, so one can discard one such boundary match without loss by rearranging internally. For even r_i, using only one boundary edge gives no gain over baseline and can be dropped, whereas two boundary edges with distinct R endpoints raise baseline by one. These statements follow by the path matching formula floor(length/2) after deleting the used path endpoints (for a singleton at most one boundary edge is possible). Thus an arbitrary maximum matching can be transformed into baseline plus disjoint augmentations, each represented by one F edge; R-R matches are already F edges. Conversely lift any matching of F by the indicated internal rearrangements, choosing a corresponding path or direct edge when F edges were coalesced. The formula follows; m2=sum(r_i-1)=2M0-e.

F is connected (contract the S paths, with loops either suppressed or replaced by attached path objects). If mu(F)>=1 the deficit is >=2. If mu(F)=0 then F is one R vertex, all paths are even and return to it, and there are at least two such paths, since one would give degree two at that R vertex. Thus for every connected noncycle
m2<=2mu-2,
and this is sharp at every mu>=1 (odd paths suffice).

## 3. Complete structural classification of deficit two

Equality 2mu-m2=2 holds exactly for the following connected noncycles:
(i) stars, including K2;
(ii) odd-order paths P_(2mu+1);
(iii) bouquets of even cycles (all sharing one root and otherwise disjoint), with any number of additional leaves at the root, subject to the root having degree >=3;
(iv) exactly two odd cycles meeting at one vertex, without further vertices.

Indeed either e=2, mu(F)=0, or e=0, mu(F)=1. In the first case F is one R vertex and the two even paths return to it, giving (iv). In the second case the connected simple F has matching number one and hence is a star or triangle: any two edges meet, and three pairwise intersecting edges without a common endpoint form a triangle, which admits no other incident edge. Triangle is impossible: with e=0, all path objects have one or two neighbors in R; a triangle in F would force every R vertex of the triangle to have exactly two neighbors in G. The star center is either a path object of degree two (giving an odd path) or R. In the latter case every path object is a leaf of F and therefore an odd path returning to the root, giving even-cycle petals; all other R vertices are direct leaves. A star with no path object is an original star. The single-edge F with one path object returning to a lone R would give degree two at that R vertex and is excluded. The converse follows by the same identity.

## 4. Exact WTD classification throughout deficit two

Stars are WTD. The odd paths in (ii) are WTD exactly at orders 3 and 7 (section 1).

### Even-cycle bouquets

Write the petals as C_(2h_i+2), h_i>=1, and let p be the number of extra leaves at the root z. The bipartite graph has one part A consisting of z and the h_i even-position internal vertices per petal; the other part B contains the h_i+1 odd-position internal vertices and the p leaves. A total dominating set consists independently of a minimal transversal of the neighborhoods of B (using A) and a minimal transversal of the neighborhoods of A (using B). It is WTD iff both transversal systems have constant minimal size.

If p=0, there are at least two petals. On side A, choosing z reduces the petal constraints to minimal vertex covers of P_(h_i). One can select minimum covers each omitting a specified endpoint (for P1 use empty), so z has a private neighbor and the total size is 1+sum floor(h_i/2). Without z the endpoints of every even-position path are forced, leaving minimal covers of P_(max(h_i-2,0)); the minimum total is sum(floor(h_i/2)+1). These differ when there are at least two petals, and both are realized by minimal A-transversals. Hence no such bouquet is WTD.

If p>0, z is forced, and A-transversal sizes are constant iff every h_i belongs to {1,2,4}, by the path-cover criterion. Side B independently consists of vertex covers of P_(h_i+1) with the additional global condition to select at least one path endpoint or one leaf, to dominate z. If at least two petals and any h_i=2 or 4, another petal supplies an endpoint in a minimal cover, so varying minimal covers of the exceptional P3 or P5 yields different total sizes. If all h_i=1, each P2 cover chooses one endpoint and the root is automatically dominated, giving WTD. If there is exactly one petal and h in {1,2,4}, B with no selected leaf is precisely a minimal vertex cover of C_(h+1) (interpret C2 as K2). With a selected leaf, no endpoint may be selected, otherwise the leaf is redundant. For h=1 this is impossible, for h=2 it forces the one internal vertex, and for h=4 it forces precisely positions 2 and 4 of P5. Including the leaf gives the same sizes as the cycle covers (2 and 3). Thus WTD in (iii) occurs exactly when p>0 and either all petals are squares or there is just one petal of length 6 or 10.

### Two odd cycles meeting at z

Write the lengths 2a+1 and 2b+1, a,b>=1. When z is selected, the interior constraints in each petal are two disjoint parity paths P_a or P_b. One endpoint of each path is a root-neighbor and the opposite endpoint, if unselected, supplies a private neighbor for z (when the path is P1 these are the same endpoint). Root domination needs some root-neighbor selected; z's minimality needs at least one opposite endpoint omitted.

If a not in {1,2,4}, vary minimal covers of one P_a, fixing the other P_a to a minimal cover containing its root-neighbor endpoint and fixing one path in the other petal to omit its opposite endpoint. These choices give two minimal total dominating sets of different sizes: z has a private neighbor, every selected internal vertex has a private interior target via its local cover, and z is dominated. Similarly for b. Therefore a,b in {1,2,4} is necessary.

When z is absent, in each parity path the opposite endpoint is forced (to dominate a root-neighbor target). The remaining constraints form P_(a-1) or P_(b-1), plus the global requirement of some selected root-neighbor. If a=4, vary minimal covers of one residual P3, while fixing the other path in that petal to contain its root-neighbor (choose both endpoints of residual P3). Thus two minimal TDS of unequal sizes exist. Similarly b=4. If a=b=1, z plus one neighbor has size 2, whereas without z all four interior vertices are mandatory and form a minimal set of size 4. If {a,b}={1,2}, selecting z and one vertex in each P2 of the pentagon, at least one of them a root-neighbor, gives a minimal set of size 3; without z both triangle vertices and the two forced pentagon vertices give a minimal set of size 4. If a=b=2, all four local P2 edges must be covered. With z selected, a minimal set cannot select both endpoints of a P2, since its non-root-neighbor endpoint would then have no private neighbor; therefore exactly one per path, with at least one root-neighbor (giving z a private neighbor), total size 5. Without z the four opposite endpoints are forced, and exactly one root-neighbor must be added, again size 5. Thus (iv) is WTD iff both petals are C5.

## 5. Exact non-WTD degree-two-edge envelope

At fixed matching number k, the connected non-WTD class is empty for k=1 (connected matching-one graphs are stars or triangles). For k>=2 its maximum m2 is
2 if k=2; 4 if k=3; 2k+1 if k>=4.
For k=2,3 all cycles of matching k are WTD, so the noncycle bound gives 2k-2; equality is attained and completely classified by sections 3-4. At k=2 the maximizers are P5 and two triangles meeting at a vertex. At k=3 they are two squares meeting at a vertex and C3,C5 meeting at a vertex. For k>=4 the unique maximizer is C_(2k+1), which is non-WTD by section 1. This implies the optimal strict universal 9/4 threshold with unique equality obstruction C9.

## 6. Reproduction

[New exact checker](../sims/degree_two_matching_profile_agent2.py), local blob b22757516eb07346462f5295ebd363215dc96724: 990 noncycle compression identities, 15 deficit-two atlas classifications, 17 paths, 16 cycles, 68 bouquets PASS; tests new compression and full extremal classification rather than only the original threshold. No finite enumeration is a proof premise. Original A ACCEPT, B and final promotion pending. Companion novelty and review pending.
