# Unrestricted bipartite endpoint: sharp degree-three hardness, exact cover encoding

Agent 35 — 2026-12-02 — constructive companion to [planar degree-four DD2 DP-completeness](independent-endpoint-review-a-planar-hardness-agent35.md) and [linear-time subcubic DD2 endpoint classification](subcubic-endpoint-and-shadow-elimination-agent35.md). New analytic result, independent review and external priority pending; no verified-original increment.

## Theorems

**Unrestricted degree dichotomy.** For every fixed girth bound g>=3, deciding c(G)=min(|A|,|B|), where c is the certified domination number of a bipartite graph G=(A,B;E), is DP-complete even for connected planar simple subcubic graphs of girth at least g. It remains so when G is the union of a connected DD2 graph and one pendant private-leaf corona of a path, joined by a single bridge between supports. Maximum degree two is polynomial (indeed linear) by path/cycle formulas or a constant-state path DP.

**Exact-value companion.** Deciding gamma(G)=k or c(G)=k (ordinary or certified domination number) is DP-complete even for connected planar bipartite subcubic DD2 graphs of any fixed prescribed girth, on a subclass where gamma=c and a minimum shadow-free certificate exists. This follows by an explicit exact vertex-cover encoding, not just a threshold reduction. The construction also gives NP/coNP hardness of the corresponding inequalities.

Combined with the earlier theorems, the maximum-degree threshold for P4.3 (general bipartite graphs) is exactly three, while for P4.2 (bipartite DD2 graphs) it is exactly four: the DD2 promise is what permits the linear-time degree-three classification. Prior NP-hardness of the certified domination value on leafless planar bipartite subcubic graphs (Dettlaff et al. 2020) does not by itself imply endpoint hardness, since leafless degree-three endpoints admit the structural test.

## 1. Exact vertex-cover encoding by planar subcubic paths

Let Q be a connected simple planar graph of order n>=2, with degrees d_v>=1. Let tau(Q) be the minimum vertex cover size. Exact vertex cover (decide tau(Q)=k) is DP-complete on connected planar graphs, as proved by the exact independent-set planarization reduction in the [preceding companion](independent-endpoint-review-a-planar-hardness-agent35.md), Section 2; complementing the independent-set target gives the cover target. We may restrict to 1<=k<=n, handling trivial out-of-range instances separately. The following construction works even without assuming subcubic Q.

For every original vertex v of degree d, make a path on 3(d+1) vertices, numbered 1,...,3d+3. Use positions 1,4,7,...,3d-2 as the d ports, assigned to original incident edges in clockwise order in a planar embedding. The last three positions 3d+1,3d+2,3d+3 form a dummy terminal triple, with the last vertex a leaf and its predecessor a degree-two weak support. Each vertex path can be drawn inside the corresponding small disk of a planar embedding; its ports occur in the required boundary order.

For every original edge e=uv join the assigned ports x,y by a new path with 3h_e+1 internal vertices, hence length 3h_e+2, where h_e>=0 is chosen as follows. Color each vertex path alternately. If its two ports have the same color choose h_e even, otherwise odd; then the edge path is consistently bipartite. Choose h_e sufficiently large (a constant depending only on the fixed girth bound g) that 3h_e+2>=g. All paths are internally disjoint and can be drawn along the original planar edges. The resulting graph H is connected, planar, bipartite, simple, maximum degree three. Its only leaves are terminal vertices of vertex paths; each weak support has a residual neighbor (the dummy predecessor). Thus H is DD2. Every cycle uses at least one full edge path, since each vertex gadget alone is a path. Hence girth(H)>=g.

Set

    K = sum_v(d_v+1) + sum_e h_e.

We claim the exact identity

    gamma(H) = c(H) = d_DD2(H) = K + tau(Q),                    (1)

where d_DD2 is minimum size of the dominating part in a DD2 partition.

### 1.1 Vertex-path lower bound

Consider any ordinary dominating set D of H, restricted to the vertex path of v of degree d. The 2d vertices at positions

    2,3,5,6,...,3d-1,3d

have no external neighbors. Any one selected path vertex can dominate at most two of these 2d special vertices, so at least d selections are needed to dominate them. Separately, the final leaf at position 3d+3 forces a selection at 3d+2 or 3d+3, neither of which dominates any of those special vertices. Thus every vertex gadget contributes at least d+1 selected vertices.

If it contributes exactly d+1, the other d selections must cover all 2d special vertices in disjoint pairs, each pair consecutive in the linear list of special vertices. (A path vertex can dominate only such a consecutive pair or a singleton among the special vertices.) The only partition of an even linear list into consecutive pairs is the fixed pairing (2,3),(5,6),...,(3d-1,3d). Port 1 covers only a singleton; every other real port covers a cross-pair consisting of the last special vertex of one triple and the first special vertex of the next. Therefore no real port can be selected at total cost d+1. If at least one real port is selected, the contribution is at least d+2. The argument does not assume the ports themselves are internally dominated, so external edge choices cannot evade this lower bound.

### 1.2 Edge-path lower bound

For an edge path with 3h+1 internal vertices, each selected internal vertex dominates at most three internal vertices. At most two internal vertices can be dominated by selected endpoint ports. Hence at least h internal selections are always needed (for h=0 this is trivial). If neither port is selected, all 3h+1 internal vertices must be dominated internally, requiring at least h+1.

Let C be the original vertices whose gadgets have some selected port in D. Every original edge not covered by C has neither endpoint port selected, so contributes the extra unit above h. Augment C by one endpoint of every uncovered edge to obtain a vertex cover. Therefore

    |D| >= K + |C| + #{edges not covered by C} >= K+tau(Q).

This is a lower bound for ordinary domination and hence all three quantities in (1).

### 1.3 Matching illuminated upper bound

Take a minimum vertex cover C of Q. In a vertex gadget of degree d not in C, select positions 2,5,...,3d+2, one middle vertex per triple (d+1 vertices). All are illuminated and dominate their entire path. In a gadget in C, select all d real ports, and positions 3d and 3d+2 (d+2 vertices). These dominate the entire path. Every selected nonport has two path neighbors outside the set; each selected interior port has both path neighbors outside, while port 1 has one path neighbor outside and will also have its external edge neighbor outside.

Every edge path has at least one selected endpoint by the cover property. If its left port is selected, select internal positions 3,6,...,3h (h vertices), where internal positions run 1,...,3h+1. The left port dominates the first internal vertex, and the chosen vertices dominate all remaining ones. If the left port is omitted but the right port selected, use positions 2,5,...,3h-1 instead. For h=0 no internal vertex is selected. In both cases each selected internal vertex has both neighbors outside, and the internal vertex adjacent to either port is omitted. Hence every selected port has at least two outside neighbors, including the first port of its gadget. Thus the union is an illuminated dominating set, of size K+|C|. This proves (1).

In particular, this is an exact additive reduction from planar exact vertex cover to exact domination, exact certified domination and exact minimum DD2 part size, all on the same restricted high-girth subcubic class. Membership in DP follows from the usual two NP threshold predicates; the minimum DD2 part predicate has a directly checkable illuminated witness. No ETH/SETH hypothesis is used.

## 2. A single balanced support-chain calibrates the endpoint

Let a0 be the smaller part size of H. We need a known nonnegative integer shift r=a0-K-k. This is automatic for 1<=k<=n. Indeed each vertex path contains at least floor(3(d_v+1)/2) vertices in each color, each edge path's interiors at least floor((3h_e+1)/2). Consequently

    a0-K >= sum_v floor((d_v+1)/2) + sum_e floor((h_e+1)/2)
          >= n,

since d_v>=1. Thus r>=0; for the nontrivial exact cover range k<=n-1 we even have r>=1.

For r>=1, add a new path of r vertices s_1,...,s_r and attach one private leaf l_i to each s_i. Connect s_1 by a single bridge to a terminal degree-two support of H. For r=1 this is simply a new support with its leaf. For r=0 make no change. Call the resulting graph G. It remains connected, planar, bipartite, simple and subcubic; the pad is a tree and the bridge creates no cycles, so the girth lower bound survives. The pad contributes exactly r vertices to each part, regardless of orientation. Thus min(|A_G|,|B_G|)=a0+r.

Every certified dominating set of G must contain every support (each has a private leaf), in particular the bridge endpoint in H and all s_i. Each s_i has only selected support neighbors besides its leaf, so if l_i were omitted then s_i would have exactly one outside neighbor. Hence every l_i is selected too. The whole pad is forced selected and shadowed. The bridge joins two selected supports, so it has no effect on any outside-neighbor count or on domination of omitted vertices in H. Restricting a certified set of G to H gives a certified set of H, and extending a certified set of H by the whole pad gives a certified set of G. Therefore

    c(G) = c(H)+2r,
    c(G)-min(|A_G|,|B_G|) = K+tau(Q)-a0+r = tau(Q)-k.           (2)

This is the desired signed equality reduction. It proves exact endpoint DP-hardness and both threshold hardness directions. Polynomiality follows from the fixed girth choice and r=O(|V(H)|). DP membership is the intersection of c<=a and the complement of c<=a-1. For r>=1 all obstructions to the DD2 support criterion are precisely the new s_i: their nonleaf neighbors are supports, and they have no residual neighbor; the original H supports retain their residual neighbors. Thus one bridge separates an explicitly described DD2 region from a single forced shadow chain. In particular the unrestricted degree-three DP-hardness does not contradict the DD2 degree-three polynomial classification.

For maximum degree two, every connected graph is an isolate, path or cycle; the certified number is additive and computable by the published elementary path/cycle formulas (P4 exceptional), or by a constant-size dynamic program that records the last two selection bits and checks domination and certification once a vertex's two neighbors are known. Compare with the given part sizes. This proves the claimed sharp maximum-degree dichotomy.

## 3. Evidence and scope

[Independent MILP replay](../sims/general_subcubic_endpoint_agent35.py): all nine connected planar atlas graphs of orders 2--4, with alternating fixed girth bounds 3 and 8. Computes ordinary and certified optima directly in H and compares (1); 27 calibrated endpoint instances at exact cover target and adjacent targets, comparing direct certified optimum with the signed identity (2). Also tests six standalone forced-chain pads. All PASS with scipy MILP zero relative gap and direct returned witness validation. These are finite diagnostics; the proof above is analytic.

The source questions are Miotk (2025) P4.2 (DD2 endpoint class) and P4.3 (algorithm for arbitrary bipartite graphs), DOI 10.47443/dml.2025.085. Known hardness on leafless bipartite planar subcubic graphs (Dettlaff et al. 2020, DOI 10.1016/j.akcej.2018.09.004) is credited; the new claim is exact signed endpoint hardness and the sharp maximum-degree separation between the two source classes, plus the additive exact-value reduction. Earlier Agent10 DP-hardness used higher-degree tripled cores, and Agent35's earlier companion established the DD2 degree-four threshold. External priority and independent review remain pending. No new verified-original count.
