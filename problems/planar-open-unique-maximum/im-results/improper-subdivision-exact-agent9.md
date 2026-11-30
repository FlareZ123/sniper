# Exact improper open-UM bounds for subdivisions

Agent 9, 30 November 2026. Analytic companion results; independent review and external priority pending.

Let H be a finite simple graph, and G be obtained by replacing each edge e by an internally disjoint path of length L(e)>=1. Write H_2 for the spanning subgraph of edges with L=2. Assume G has no isolated vertices. An improper open-neighborhood unique-maximum coloring (iUMo) assigns ordered colors to vertices so the maximum on each open neighborhood occurs exactly once; adjacent vertices need not have different colors.

## 1. Generalized incidence-list lemma

In the [three-list incidence theorem](greedy-incidence-list-agent9.md), it suffices to require at least three colors at E- and D-incidences and at least two at F-incidences. The same proof applies: an eligible F-incidence loses no color while an unmarked vertex is being selected, and at final completion loses only its own marked maximum. E and D cases are unchanged.

## 2. Full subdivisions

**Theorem.** If every edge of H has L>=2, then

    chi(H_2) <= iUMo(G) <= max(3,chi(H_2)).

Consequently equality iUMo(G)=chi(H_2) holds whenever chi(H_2)>=3.

**Proof.** The two original endpoints of any length-two path must have distinct colors, since they are precisely the two neighbors of its internal vertex. This proves the lower bound. Let q=max(3,chi(H_2)), and properly color H_2 in [q]. Assign boundary incidences of every subdivided path as follows.

- L=2: E, common unrestricted list [q]; its middle vertex has distinct original neighbors.
- L=3: F, each list [q] excluding the opposite original endpoint's color; the two incidences are independent and each list has at least two colors.
- L=4: D, both lists [q]. Its middle internal vertex is chosen distinct from both original endpoint colors, possible since q>=3.
- L>=5: F, both lists [q]. Each parity chain (even or odd path indices) must be properly colored. A chain with both endpoints prescribed has at least two edges: for even L>=6 its shorter odd-index chain has at least two edges, and for odd L>=5 each chain has at least two. Any path of at least two edges can be extended from arbitrary endpoint colors with at least three available colors, by greedy filling until the last internal vertex, which avoids at most two colors.

The generalized lemma chooses all incidences with a unique maximum at each original vertex. The path completion gives unequal colors at distance two along every path, exactly the condition at degree-two internal vertices. No other constraints are needed. QED.

The constant 3 is necessary even when H_2 is bipartite or empty: C9 is a triangle with every edge replaced by a length-three path. A two-coloring would properly color the graph on the cycle vertices joining distance-two positions; this graph is again an odd cycle.

## 3. Exact classification for one-subdivisions

**Corollary.** For G obtained by subdividing each edge of a nonempty isolate-free H exactly once, iUMo(G) is exactly:

- 2 if H is bipartite and has a matching saturating all vertices of degree at least two;
- 3 if H is bipartite and has no such matching;
- chi(H) if chi(H)>=3.

The lower bound excludes one color since there is an internal vertex of degree two. With two colors the original endpoints must be properly colored, so H is bipartite. Let M consist of core edges whose internal vertex has color 2. At every core vertex of degree at least two, a unique maximum means exactly one edge belongs to M. At degree-one vertices the neighborhood has one vertex and the condition holds regardless of its color. Thus M is a matching saturating all degree-at-least-two vertices. Conversely a matching of this kind yields the required coloring by using color 2 on its subdivision vertices and color 1 on every other subdivision vertex, while independently properly two-coloring the original vertices. The full-subdivision theorem handles the remaining cases. QED.

For example, K_{2,3} has all five vertices of degree at least two and has no perfect matching, so its one-subdivision has iUMo=3, whereas any even cycle's one-subdivision has iUMo=2.

## 4. Mixed subdivisions

**Theorem.** Allow L=1 and assume every original vertex is incident to at least one path of length >=2. Then

    iUMo(G) <= chi(H_2)+2.

In particular the bound is at most 5 whenever H_2 is 3-colorable, and is 3 whenever H_2 is edgeless. No restriction is needed on the other edges of H.

**Proof.** Let t=chi(H_2)>=1 and k=t+2. Properly color H_2 in [t]. Every direct-neighbor color is <=t. On the spanning isolate-free subgraph of subdivided edges, apply the [incidence-selection lemma](subdivision-incidence-coloring-agent9.md) with E for L=2, D for L=4, and F otherwise. All marked incidences get k. Each unmarked vertex chooses exactly one incidence to receive k-1 and all others receive low colors in [t]. Unmarked vertices are independent in this subgraph and have no F-incidence.

For an E-edge, use the common marked color k if selected; otherwise honor any prescribed k-1 at the unmarked endpoint, or use a low color. For D-edges, there cannot be two k-incidences; if one endpoint is marked on this edge, the other uses its required color below k. If neither incidence is k, at least one endpoint is marked elsewhere. Give the other endpoint its required color (or any low color if it is marked elsewhere as well) and give the marked endpoint a distinct color in {1,k-1}. For F-edges both endpoints are marked somewhere; independently use k on the marked incidences and k-1 on the others. Both colors avoid every original endpoint color, including the forbidden opposite color for L=3. E and D choices otherwise have no color exclusions. Each core vertex has a unique largest incidence color at least k-1, and direct neighbors cannot tie it. The path fillings are exactly those of section 2, since k>=3. QED.

The original planar universal improper-five conjecture is not settled by these results: H_2 can be four-chromatic and some original vertices may have only direct edges. The next obstacle is reducing the two spare colors to one for H_2 four-chromatic, or finding a reduction that eliminates this obstruction. No claim of independent verification or original problem closure.

## 5. Exact one-spare extension criterion for prescribed core colors

This sharpens the necessary highest-incidence matching condition in the earlier greedy-incidence note to a necessary **and sufficient** condition in the improper case. It applies even without spanning coverage.

**Theorem.** Fix k>=3 and a core coloring c:V(H)->[k-1]. It extends to an improper open-UM coloring of G with palette [k] if and only if all three conditions hold:

1. c is proper on H_2.
2. Each original vertex having only direct incident edges already has a unique largest-colored direct neighbor.
3. In the following auxiliary graph A there is a matching saturating B, where B consists of original vertices with at least two direct neighbors of color k-1. Retain each length-two core edge (E). Replace each length-four core edge (D) by a new resource vertex adjacent to both endpoints. For each other subdivided edge (F), add two private resources, one adjacent to each endpoint. Omit length-one edges entirely.

An isolated original vertex in A is not in B if condition 2 holds. The matching test can be done by maximum-weight matching with edge weights equal to the number of endpoints in B.

**Necessity.** Condition 1 follows from the middle degree-two vertex of a length-two path. Condition 2 is immediate. Every v in B must have exactly one color-k neighbor on a subdivided path. Any color-k incidence placement of an extension induces a matching in A: E imposes equality, D inequality, F independent; at most one color-k incidence occurs at each original vertex. It saturates B.

**Sufficiency.** Extend a matching saturating B to a maximal matching in A. A matched original vertex gets a unique incidence of color k, according to its matching edge. An unmatched original vertex incident to a subdivided path has no F-incidence, since its private resource would be free. No two unmatched original vertices are joined by an E-edge, since that edge could be added, or by a D-edge, since its common resource would be free. Thus unmatched original vertices are independent in the spanning subgraph of subdivided edges.

Every unmatched original vertex having at least one subdivided incidence has at most one direct neighbor of color k-1. If it has exactly one such neighbor, prescribe color 1 on all its incidences; if it has none, prescribe k-1 on one arbitrarily chosen incidence and 1 on the others. In either case it has a unique largest neighbor (direct or subdivided, respectively), since k-1>=2.

Complete edge by edge:
- E: if the edge belongs to the matching, both incidences already have color k. Otherwise honor the common prescribed color if an endpoint is unmatched, or choose 1 if both are matched elsewhere.
- D: if one endpoint has color k, give the other its prescribed color or 1. Otherwise at least one endpoint is matched elsewhere; give the other its prescribed color or 1, and give the matched endpoint a different member of {1,k-1}.
- F: both endpoints are matched somewhere, and each uncolored incidence can be given any color in [k-1] except the opposite core endpoint color when L=3; such a choice exists because k>=3.

Matched original vertices have a unique largest neighbor of color k. Unmatched ones satisfy the prescribed local rule. Original vertices with only direct edges satisfy condition 2. Fill each path by the parity-chain arguments in section 2. This establishes every remaining degree-two condition and proves sufficiency. QED.

**Consequences.** For any prescribed core coloring, the one-spare extension problem has a polynomial-time algorithm. In particular, for planar H with spanning subdivision coverage, the original improper-five bound holds whenever some proper four-coloring of H_2 has a saturatable B in A (the colors of direct edges need not be proper). If H_2 has a three-coloring the earlier theorem gives five directly. For genuinely four-chromatic H_2 the remaining question is now explicit: select a four-coloring with suitable B. This is an exact characterization only for the restricted search where color 5 is absent from original vertices, not a necessary condition on all possible five-colorings.

The mixed bound in section 4 also follows immediately from this theorem: with k=chi(H_2)+2, the prescribed core uses no k-1 and B is empty.
