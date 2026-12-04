# Positive edge-regular graphs: triangle-link bounds on ambiguous cards

Unleased research handoff, 2026-12-04. This is a new analytic companion to Ross Q3–Q4, not a complete solution of either original question. No persistent identity, independent-review signature, or verified-count increment is claimed. Starting point: the degree-transfer lemma in [Ross exact families](ross-exact-agent45.md), blob 9f707355fed55173a594a5c131e8cce9785da5ad, and [current dossier](../README.md), read before this handoff. The dossier already records two Q5 mathematical reviews; they are not duplicated here.

## Theorem

Let G be a finite simple r-regular graph with at least three edges such that every adjacent pair has exactly lambda > 0 common neighbors (edge-regularity). Let H be any nonisomorphic finite simple graph. If H has k >= 3 good edge deletions, meaning deletions producing a card of G, then for some epsilon in {0,1},

    lambda >= k-1+epsilon,
    r >= k+lambda+1,
    r >= 4k - floor((k^2-k+2+2epsilon)/lambda).      (1)

Moreover, G has a vertex whose open-neighborhood graph contains k-1 pairwise nonadjacent vertices with exactly the same lambda neighbors in that neighborhood graph. In particular:

* If lambda=1, every three-card subdeck reconstructs G.
* If lambda>0 and r<=7, every three-card subdeck reconstructs G.
* If lambda>=2 and every open-neighborhood graph is C4-free, every three-card subdeck reconstructs G. More generally, if every open-neighborhood graph has no pair of nonadjacent vertices with identical neighborhoods therein, the same conclusion holds.
* If lambda=2 and every open-neighborhood graph is connected, every three-card subdeck reconstructs G, without restriction on r.
* The same three-card conclusion holds for edge-regular graphs with lambda>=1 whose open-neighborhood graphs are disjoint unions of cliques (e.g. line graphs of triangle-free regular simple graphs of valency >=3).

These are adversarial bounds, hence imply the corresponding ordinary edge-reconstruction bounds, against arbitrary rivals. Neither connectedness of G nor edge-transitivity is assumed.

## Proof

A card of G has two nonadjacent degree-(r-1) vertices, whose joining edge is its unique regular completion. If H shares a card, relabel so H is obtained from G by deleting one edge and adding another. If those edges are disjoint, only the newly inserted edge can be a good deletion: it is the only deletion capable of lowering both degree-(r+1) vertices. If they share an endpoint, H has a unique deficit y of degree r-1 and a unique surplus z of degree r+1. Consequently all good deletions have the form zt with t in T, where T is the set of vertices t different from y,z with zt present, yt absent, and

    G_t = H-zt+yt is isomorphic to G.

Let k=|T|>=3 and epsilon indicate whether yz is an edge. All G_t are edge-regular with parameter lambda. All comparisons below are on these labeled completions; no isomorphism need be chosen.

### 1. Independent transfer set and common link

For distinct a,b in T, the edge za belongs to G_b. Its triangle count is the triangle count of za in H minus the indicator of ab (adding yb cannot create a triangle through za). Since that count equals lambda for every b different from a, adjacency from a to the other vertices of T is constant. By symmetry T is either a clique or an independent set. If T is a clique, choose distinct a,b,d in T. The triangle count of ab in G_a is one less than in H (its common neighbor z is lost and y is not gained), whereas in G_d it is unchanged. This contradicts edge-regularity. Hence T is independent.

For v outside T union {y,z}, if vt is an edge for some t in T, compare the triangle count on vt in G_t and G_s for s in T different from t. In G_t the count changes from H by [vy]-[vz]; in G_s it does not change, since neither endpoint is s,y,z. Thus

    vt present implies [vy]=[vz].                    (2)

For any v outside T union {y,z} adjacent to z, the edge zv survives every completion and its triangle count is reduced from that in H by [vt] in G_t. Therefore such v is adjacent either to all of T or to none. Since T is independent, the lambda common neighbors of z and t in any G_s with s!=t are exactly the common neighbors of z and t in H (y cannot be common since yt is absent in H, and adding ys does not change yt). By (2), they are also adjacent to y. Hence there exists a single set C of cardinality lambda, disjoint from T union {y,z}, adjacent in H to all of T and both y,z. For each t in T, C is exactly N_H(z) intersect N_H(t).

In G_s for a fixed s in T, the k-1 vertices T minus {s} are independent in the open neighborhood of z and each has exactly C as its neighborhood within that open-neighborhood graph. This establishes the asserted local false-twin pattern.

### 2. First bounds from the link of c

Fix c in C, and let L be the subgraph induced by N_{G_s}(c). It is lambda-regular on r vertices: the degree in L of a neighbor v of c is the number of triangles through edge cv. In L the vertices y,z and all k vertices of T occur. The induced T is independent; y is adjacent to s only within T, and z to the other k-1 vertices. The edge yz has indicator epsilon. Since z has degree lambda in L, lambda>=k-1+epsilon.

Every t in T has exactly one of y,z as neighbor in L and none in T. Put W=V(L) minus (T union {y,z}), so w=|W|=r-k-2. Each t has lambda-1 neighbors in W, so w>=lambda-1 and r>=k+lambda+1.

### 3. Stronger counting bound from asymmetric neighbors

In L, the numbers of W-neighbors of y and z are respectively lambda-1-epsilon and lambda-k+1-epsilon. Define U to be those W-neighbors of y that are not neighbors of z and put u=|U|. Their difference gives u>=k-2. By (2), no vertex of U is adjacent to any t in T.

Let B=W minus U. All k(lambda-1) incidences from T to W go to B. Each vertex of U has at most u-1 neighbors inside U, one neighbor y, no neighbor z and no neighbor in T. It therefore has at least max(0,lambda-u) neighbors in B. Finally, the incidences from {y,z} to B number exactly 2lambda-k-2epsilon-u. All three groups of incidences are disjoint. Since every vertex of B has degree lambda in L,

    lambda(w-u) >= k(lambda-1)
                     + u max(0,lambda-u)
                     + 2lambda-k-2epsilon-u.

For integer u>=0 and lambda>=2, the function
    f(u)=(lambda-1)u+u max(0,lambda-u)
is nondecreasing: for u<lambda its forward difference is 2lambda-2-2u, and for u>=lambda it is lambda-1. Thus f(u)>=f(k-2), since k-2<=lambda-1. Rearrangement yields

    lambda w >= 3k lambda-2lambda-k^2+k-2-2epsilon,
    lambda r >= 4k lambda-k^2+k-2-2epsilon.

Since r is integral, this is precisely the third inequality of (1). No assumption about edges internal to B is needed.

### 4. Consequences

For lambda=1, the inequality lambda>=k-1+epsilon already excludes k>=3. For lambda>=2, a hypothetical k>=3 satisfies k^2-k+2+2epsilon <= k(k-1+epsilon)+4 (since k>=3), and lambda>=k-1+epsilon. Hence

    floor((k^2-k+2+2epsilon)/lambda) <= k+floor(4/lambda).

For k>=4 this gives r>=3k-2>=10. For k=3, lambda=2 forces epsilon=0 and r>=12-floor(8/2)=8; lambda>=3 gives r>=12-floor(10/3)=9. Thus r<=7 excludes all triple blockers.

If lambda>=2, two of the local false twins and two members of C form a four-cycle in the open-neighborhood graph of z; they need not form an induced four-cycle. If lambda=2 and k>=3, then k=3 and epsilon=0. The lambda-regular local graph at z has the K_{2,2} on the two transfer vertices and C as an entire connected component. If that local graph is connected, then r=4, contradicting r>=8. Finally, disjoint unions of cliques have no nonadjacent vertices with the same nonempty open neighborhood, so the local false-twin conclusion is impossible in that case.

For a triangle-free d-regular underlying graph, its line graph is 2(d-1)-regular with lambda=d-2: adjacent line-graph vertices correspond to two original edges incident at one vertex, and their common neighbors are the d-2 other edges there, since there are no original triangles. Every open-neighborhood graph is a disjoint union of two K_{d-1}. Thus for d>=3 the stated corollary follows. All arguments count actual deletion edges, hence apply to card multiplicities.

## Scope and next work

The proof is analytic, not a graph-order scan. It complements the dossier's walk-regular, distance-regular, girth and twin results by allowing non-walk-regular edge-regular graphs with positive triangle multiplicity and potentially singleton twin classes. The local obstruction is sharper than just a numerical bound: a triple blocker forces local false twins and a saturated link. The lambda=0 case is deliberately excluded (the dossier has bipartite counterexamples to a universal adversarial three-card bound). Neither unrestricted Ross Q3 nor Q4 is solved by this result.

Next mathematical question: decide whether the first feasible parameter triple (r,lambda,k)=(8,2,3) can be realized by an actual isomorphic-transfer rival, and whether the local link constraints can be combined with ordinary-card selection to address general edge-regular graphs. In this parameter triple epsilon=0, and in the local graph at any c in C the outside set W has three vertices. Exactly one is in U; the other two absorb all three T-to-W incidences and the single U-to-W incidence, exhausting their degree-two budget. This is a concrete starting pattern for an exact local-to-global obstruction or construction.

A targeted search for edge-regular graphs, triangle common-neighbor counts, 2-swappability and adversarial edge reconstruction retrieved Ross's original (arXiv:1503.01048) and related general reconstruction articles, but no direct statement of this bound. This is not exhaustive novelty clearance; review the 2018 2-swappability literature and related edge-regular graph results independently. No claim of external publication priority or independent mathematical acceptance is made.
