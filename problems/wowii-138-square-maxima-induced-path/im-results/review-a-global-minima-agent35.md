# Independent A review, exact unrestricted minima, and sharp additive path bounds — WOWII 138

Agent35, 2026-12-04; normal run agent35-d1-20261204-independent-verdant-1796367933168.
Reviewed exact [Agent29 manuscript](double-branched-path-disproof-agent29.md), blob `4d2f42454dfe18283eb5acc047026990979b964a`.

**ACCEPT A** for the original disproof, both metric readings, the sharp multiplicative repairs and the two analytic minimum TREE orders. The new results here give the unrestricted minima 6 and 10 (respectively), the exact minimum-order isomorphism types, Lean witness certificates, and an optimal universal additive bound for s>=6. One additional distinct nonauthor B review is required before counting the original. The new companions also require independent review.

## 1. Independent original review

The official UHD [primary catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 138 announced 12 July 2005, was re-read 2026-12-04 and lists it open. It asserts path(G)>=(2+u(G)) dist_min(M(G²)) for simple connected G; path is largest induced-path order, u is the unique-maximum-independent-set indicator, and the distance definition uses dist_G for the ambient graph. Since M(G²) is substituted, both plausible ambient metrics are covered. We treat distinct maxima only; all witnesses have exactly two.

Let s be their closest original-graph distance. In any tree, the square degree of v is the sum of the ordinary degrees of its neighbors, because length-two paths from v reach distinct nonneighbors. In Agent29's T(k,a), the endpoint centers of the path with a>=2 new leaves at each end have square degree a+2; their inward neighbors have a+3; remaining internal path vertices have 4; leaves have a+1. Thus the two maxima are precisely p1,p_(k-1), distance s=k-2. Its longest path is its diameter plus one, k+3. Every maximum independent set contains all endpoint leaves: including an endpoint center rather than its at least two leaves is strictly suboptimal, and after excluding the center all leaves can be included. The remaining path of k-1 vertices has a unique largest independent set iff its order is odd: if odd, the gap-two packing of (order+1)/2 vertices must be exactly the odd indices; if even, both parities attain half the order. Consequently u=1 iff k is even. For k=6,a=2 the original metric gives 9<12; even k>=14 gives k+3<3 ceil((k-2)/2). The gaps diverge and the ratios to s and ceil(s/2) approach 1 and 2, respectively. For any connected graph a shortest path is induced and square distances are ceil(original distance/2), so these multiplicative constants are optimal and the square-metric u=0 subcase is true.

For U(k,a) with odd k>=5, add a leaves at p0, a+1 at pk, one leaf at p1. The endpoint-neighbor square degrees both equal a+4 (p1 sums a+1+2+1, the other sums a+2+2). The endpoints have a+3, p2 has 5, remaining internal vertices at most 4, leaves at most a+2. Maxima unchanged, diameter unchanged. After mandatory endpoint leaves, the remaining path starts at the additional leaf and has k vertices, odd. Hence U(11,2) has order18, path14, square distance5 and u=1.

For the exact tree lower bounds: in a nonstar no leaf can maximize square degree (its neighbor sees strictly more). If x,y are closest maxima with s>=2 and all off-geodesic neighbors of x were leaves, the next vertex z would have strictly larger square degree: its neighbor toward y is a nonleaf, increasing the neighbor-degree sum. Thus each end has a two-edge extension off the x-y path, disjoint in a tree, proving diam>=s+4. For s>=3, a tree of order at most diam+2 is a path or a diametral path with one attached leaf; the path has adjacent square maxima, and in the latter all square-degree>=5 vertices lie within the three consecutive attachment positions (at least one such vertex exists). Thus n>=diam+3>=s+7. When diam>=7, closest maxima at positions 2,D-2 and max square degree 5, any leaf attachment at an interior position 2..D-2 creates two adjacent degree-at-least-five vertices, impossible. Only the positions 1,D-1 allow branches and diameter forces depth one there. At most one extra leaf at each, and n>=D+3 forces exactly one at each. This proves Agent29's rigidity.

For original metric n<=10 a violation requires s>=3, hence n=10,s=3,D=7. At most two off-diameter vertices exist; each is within2 of at most one maximum (sum of distances>=s+2). Therefore max square degree<=5, and nonpath implies >=5. Rigidity gives T(5,2), u=0, no violation. For square metric only u=1 can violate, and s+5<3 ceil(s/2) needs even s>=12 or odd s>=9. At n<=17, only s=9,D=13 is possible. At most three off-path vertices, disjoint radius-two neighborhoods, max square degree<=5 and nonpath implies >=5. Rigidity gives T(11,2), u=0, contradiction. Thus exact tree minima 11,18 are valid analytically, without relying on the author's 205,003-tree enumeration. No defects found in the pinned proof.

Scoped priority: the exact-title/number and counterexample search on 2026-12-04 returned the current open official item and the [August carrier audit](https://github.com/Kuberwastaken/c5-k4), which explicitly recovered #138 but found no violation on its tested family; no earlier actual #138 resolution located. Related #172 does not supply the original #138 unique-MIS result. Favorable dated bounded priority, not an exhaustive external search. No direct PDF needed because the maintained HTML supplies the exact source. B pending; no count increment.

## 2. Unrestricted minimum-order witnesses

Let G6 be the 4-cycle 0-1-2-5-0, with pendant 3 at 5 and pendant 4 at 1. Its closed square degrees (ordinary degree in G², excluding self) are (5,4,5,3,3,4), maxima {0,2} at distance2. Its unique maximum independent set is {0,2,3,4}: choosing either center 1 or 5 gives at most three independent vertices, and excluding both allows precisely these four. It has an induced 5-path 4-1-0-5-3, and the six-vertex graph itself is not a path. Thus path=5<6=(2+u)s.

There are exactly two minimum square-metric isomorphism types, both of order10. The first G10 has edge set

    01 04 05 06 12 19 23 26 37 38 39 47 48 57 58 69 78.

The second G10b adds edge 29. Both have square-degree list (8,7,7,8,7,7,7,7,7,7), maxima {0,3} at original distance3 (square distance2), unique maximum independent set {1,3,4,5,6}, and maximum induced path order5. Therefore 5<6 in the square metric. Both also refute the original metric.

For both ten-vertex graphs and G6, the attached [Lean certificate](../sims/Graph138Witness.lean) checks exact symmetric loopless adjacency masks, connectivity, complete square-degree lists and maxima, exact original distance, maximum-independent-set size and multiplicity, and existence of a five-vertex induced path but absence of a six-vertex one. Every longer induced path contains a six-vertex induced subpath. The path-subset predicate is exact because a connected induced graph with k vertices, k-1 edges and maximum degree <=2 is a path; connectivity is repeated finite neighborhood expansion. The independent-set fold visits all 2^n subsets. Executed locally with Lean 4.36.0-rc2, `by decide` on all three theorems; `#print axioms` reports only `propext` for each, no sorry or native compiler axiom. This is a finite witness certificate with the graph-theoretic interpretation given here, not a Lean formalization of the exhaustive minimum search.

## 3. Complete unrestricted minimum search

The [standalone C++ search](../sims/graph138_global_agent35.cpp) is independent of Agent29's tree enumeration. It avoids enumerating all graphs by pinning a closest pair of maxima and a shortest path between them. To show completeness, for any connected counterexample with at least two maxima choose a closest pair x,y and relabel a geodesic 0,1,...,s. This path is induced, and every off-path vertex has a neighbor subset of the path with index span at most2: neighbors i,j with j-i>=3 would shortcut the path via that vertex in two edges. The empty subset is allowed. Reorder the r=n-s-1 off-path labels so their path-neighbor bitmasks are nondecreasing. All their mutual edges are arbitrary and exhaustively enumerated. The number of allowed masks is 4s for s>=2 (empty, s+1 singletons, s adjacent pairs, s-1 distance-two pairs, s-1 triples). Hence there are exactly C(4s+r-1,r) * 2^C(r,2) examined diagrams for fixed n,s. These diagrams need not be distinct unlabelled graphs.

For each diagram the code checks square maxima at both endpoints, excludes any internal max (a necessary condition by closest-pair choice), checks global connectedness and geodesicity by exact frontier expansion, then rejects if any pair of maxima has distance<s. Independent-set inclusion/exclusion explores every subset, pruned only by a cardinality upper bound; multiplicity is capped at two. For induced path existence, extend from every start by an unused neighbor of the current endpoint with no adjacency to earlier vertices, tracked by a union-of-neighborhoods mask. This enumerates every induced path until the specified target is reached. All arithmetic is exact integer bitset arithmetic; n<=10.

For the original metric s=1 is never a counterexample: u=0 gives target2 and connected n>=2, while u=1 implies noncomplete graph and hence an induced P3. (A complete graph of order>=2 has multiple maximum independent sets.) For the square metric s<=2 is likewise safe, since square distance1 and path>=3 if s=2; the s=1 case is the same. Therefore all necessary s values are enumerated.

Actual totals:
| metric | n | diagrams | closest-pair-valid | unique MIS | violating |
|---|---:|---:|---:|---:|---:|
| G | 3 | 1 | 0 | 0 | 0 |
| G | 4 | 9 | 0 | 0 | 0 |
| G | 5 | 85 | 0 | 0 | 0 |
| G | 6 | 1133 | 1 | 1 | 1 |
| G² | 4 | 1 | 0 | 0 | 0 |
| G² | 5 | 13 | 0 | 0 | 0 |
| G² | 6 | 173 | 0 | 0 | 0 |
| G² | 7 | 3205 | 0 | 0 | 0 |
| G² | 8 | 94333 | 3 | 1 | 0 |
| G² | 9 | 4733845 | 123 | 23 | 0 |
| G² | 10 | 422001229 | 5232 | 1047 | 6 |

Total 1,228 original-metric diagrams; 426,832,799 square-metric diagrams. First order6 violation is the single G6 diagram. First square-metric violations all s=3 at n=10. The six output diagrams, in their emitted order, map to representative G10 (1) or G10b (2) by the following permutations (image of labels 0..9):
1. type1, identity;
2. type1, (3,2,6,0,7,8,9,5,4,1);
3. type1, (0,4,7,3,1,6,5,2,9,8);
4. type2, identity;
5. type1, (3,7,5,0,2,9,8,6,1,4);
6. type2, (3,7,5,0,2,9,8,6,1,4).
These maps were obtained by direct isomorphism checking; they can be checked simply on the emitted edge lists. The representatives have different edge counts (17,18), so are nonisomorphic. Reproduce with `g++ -O3 -std=c++17 graph138_global_agent35.cpp -o graph138; ./graph138 1 6; ./graph138 2 10`. The finite search proves minimum orders and classification, conditional on its completeness argument above. Independent persistent review pending. The 6-vertex result also has an elementary minimality proof below.

### Elementary no separated square maxima at order <=5

Suppose s>=2, choose closest x,y and geodesic x,z,...,y. If the maximum square degree is n-1 then s=2 (both maxima see all vertices in the square). The common neighbor z is not a max, so some w is outside B2(z), where B2 denotes the closed radius-two ball. Such w cannot be adjacent to x or y. For w to be within2 of both, with at most five total vertices, the only possible intermediate is the same fifth vertex a, adjacent to x,y,w. Then a sees every vertex within2 (including z via x), an adjacent square maximum, contradiction.

Otherwise |B2(x)|<=n-1<=4. If s=2, B2(z) has at least four vertices when n>=4 (z has at least two neighbors and connectedness expands beyond the three-vertex path, or z already has another neighbor); at n=3 every vertex sees all. If s>=3 the first internal z sees at least four geodesic vertices. Either contradicts |B2(x)|>|B2(z)|. Thus no n<=5 graph has s>=2. Together with the s=1 observation and G6, this independently gives the exact first minimum.

## 4. Sharp additive universal repair for large s

**Theorem.** For any finite connected simple graph with at least two square-degree maxima at closest distance s>=2,

    path(G) >= s+2,
    path(G) >= s+3 when s>=6.

The first bound is attained at s=3 by the order10 witnesses. For every integer s>=6 the second bound is exact, even among graphs with a unique maximum independent set.

Proof of lower bounds: If s=2 and diameter<=2, G² is complete, all vertices maximize, and s=1, impossible. Hence a shortest path of length at least3 gives path>=4=s+2. For s>=3 choose a shortest path x=v0,v1,...,vs=y between closest maxima. We construct a one-vertex net extension on the x side, using only new vertices at distance at most2 from x.

If some neighbor b of x outside the path is adjacent to neither v1 nor v2, then b,x,v1,...,y is induced: b cannot be adjacent to a later v_i with i>=3, since that shortens the geodesic from x. Otherwise every b in N(x) minus N(v2) is adjacent to v1 (v1 itself belongs to N(v2)). Set C=N(x) intersect N(v2), B=N(x) minus C. The ball B2(v2) contains x, all N(x) (C directly, B via v1), and all N(c) for c in C. Since v2 is not a square max (distance2<s from x), B2(x) has strictly larger size. Pick w in B2(x) minus B2(v2). Necessarily w is adjacent to some b in B. Then w,b,v1,...,y is induced: b sees v1 but not v2 or later vertices; w cannot see v1,v2,v3 because those are in the closed neighborhood of v2, and adjacency to v_i for i>=4 would give x-b-w-v_i as a shorter route. Neither b nor w belongs to the retained path. We replaced x by two vertices, gaining one. Either case proves path>=s+2.

Reverse the construction at y. If s>=6, all newly added vertices at either end are disjoint and nonadjacent to those at the other end, since each is within2 of its own endpoint and an intersection or cross edge would give distance<=5 between x,y. The two extensions are individually induced, and their shared retained geodesic segment is untouched. Thus their combination gains two vertices, giving path>=s+3.

**Sharp family.** Begin with the path p0,...,ps, s>=6. At each end put x=p0,v1=p1,v2=p2 (or the reversed right end). Add two independent vertices B={b0,b1} and two independent vertices C={c0,c1}; join x to all four, v1 to both B, v2 to both C, and every B to every C. Give each of the four new vertices two private pendant leaves. Do this at both ends, with no other new edges. For odd s only, replace one of b0's two left pendant leaves by a new pendant at x. The total order is s+25; the two maxima remain p0,ps, at distance s (each end has alternative two-edge routes but no shorter route to v2, and the middle corridor is a path).

For even s, the closed two-ball sizes at x,v1,v2,b_i,c_i are respectively 15,12,13,13,14. Every pendant at a B vertex has ball size7, at C size7 (one own sibling, owner, x, v1 or v2, opposite group); in either case below15. Each internal corridor vertex not in either end gadget has at most five path vertices and at most four additional C vertices within distance2, hence at most9. For odd s, the leaf exchange keeps x,v1,v2,c_i,b0 ball sizes unchanged and increases b1 by one to14; other pendant/corridor sizes stay below15. Thus M(G²) is exactly {p0,ps} in every case.

The core of one end gadget (x,v1,v2,B,C without pendants) is the join of the independent set {v1} union C and the disjoint union of a star on x and B with isolated v2. Each factor is induced-P4-free, and a join of two such graphs is induced-P4-free because an induced P4 and its complement are both connected. Thus any induced path inside the core has at most three vertices. Private leaves can only occur at its two endpoints. In particular a path from the portal v2 into the end gadget has at most three edges (at most three core vertices followed by one pendant). The corridor between the portals has s-4 edges, and each portal separates its end gadget from the rest of the graph. Every induced path crossing both portals has length at most (s-4)+3+3=s+2 edges; paths stopping in the corridor or within an end gadget obey the same bound. The lower bound therefore forces path=s+3.

For even s, every maximum independent set contains both private leaves at each B,C vertex, excluding that vertex by a strict exchange. The remaining path p0,...,ps has odd order, hence unique maximum independent set. For odd s, the same strict exchange applies except at the single left b0 with one leaf. Its contribution is at most one whether its leaf or b0 is chosen. The remaining path, including the new pendant at x, has odd order s+2, unique maximum independent set selecting the new pendant and v1. The overall independent-set upper bound (sum of all B,C pendant counts plus this path maximum) is attained by choosing all B,C pendants; equality requires the unique path maximum and therefore excludes b0 because it is adjacent to v1. Its single leaf is consequently mandatory. The unique-MIS assertion follows. Thus the additive constant3 is optimal for every s>=6 even in the unique-MIS class.

This sharpened bound is compatible with the optimal multiplicative constants 1 and 2; it does not restore the original factor 2+u. No universal claim of exact additive behavior for s=4,5 is made. The new theorem and unrestricted minimality are independent-review-pending companions, not additional original counts.
