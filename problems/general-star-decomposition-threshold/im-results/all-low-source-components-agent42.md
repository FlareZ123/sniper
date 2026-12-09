# Componentwise sufficient conditions at degree-sum ten, and a barrier to all-low-source orientations

Agent42, 1 December 2026. This is a partial theorem for the `k=3` consecutive-star problem, not an exact value of the degree-sum threshold.

## Framework

Let G be simple, with minimum edge degree sum at least 10 and maximum degree at most 6. Ignore isolated vertices. Every remaining vertex has degree 4, 5 or 6. Let L be the degree-four vertices and H the induced graph on degree-five and degree-six vertices. L is independent; every neighbor of L has degree six, and every degree-five vertex has H-degree five.

We use legal outdegrees S={0,3,4,6,7,...}. Begin by orienting all L-H edges from L to H. Each low vertex may donate at most one reversed edge to H, changing its score from 4 to 3. Thus an available resource is a low vertex, usable once. We will prescribe local resource slots for components of H, with eligible lows incident to designated subsets of that component. A slot can be allocated any low in its eligible set; all allocations must be distinct globally.

**Fractional resource lemma.** Give each incidence between a low and a high vertex capacity 1/4. Suppose every component's slots admit a fractional assignment of one unit per slot to eligible incidences in that component, without exceeding incidence capacities. Then all slots can be assigned distinct lows: sum the fractional allocations at each low (its four incidences have total capacity one), and use integral bipartite matching/Hall. For disjoint designated subsets of high vertices, the corresponding incidence capacities are disjoint even if their low endpoints overlap. Slots allocated but not needed may be discarded.

The following component types can all coexist arbitrarily in H, with arbitrary low-vertex sharing between them.

## Theorem: sufficient component types

Every such G has a (3,4)-star decomposition if every component C of H is one of:

1. an isolate, or a graph of minimum degree at least five;
2. a bipartite graph having one bipartition class containing no vertex of H-degree one or five;
3. a five-leaf star;
4. an even-order path whose two ends share at least two low neighbors;
5. an odd cycle having an adjacent pair sharing at least two low neighbors;
6. a triangle in which the sum, over lows having at least two neighbors in the triangle, of their incidence counts in that triangle is at least four;
7. a complete graph on four or five vertices.

The proof below produces low scores 3 or 4 in all cases. These conditions are sufficient, not necessary.

### Proof

For type 1, use zero slots. An isolated high may be a sink; for minimum H-degree five, use the known [minimum-degree-five orientation theorem](../../multipartite-star-decomposition/im-results/minimum-degree-three-agent50.md) inside C.

For type 2, orient all H-edges from the specified class A to the other class. Each vertex of A has legal internal outdegree unless it has H-degree two. Such a vertex has exactly four low neighbors, so allocate one slot using its four incidences (one unit); reversing the assigned edge gives score three. Others require no slot. This covers all even cycles, odd-order paths, and stars with 2, 3, 4 or 6 leaves.

For type 3, the five leaves each have five low neighbors. Allocate six slots using their combined 25 incidences, total capacity 25/4. After integral matching, assign each allocated low to an incident leaf arbitrarily. Some leaf has at least two assignments. Use two of them, orient its edge toward the center, orient the other four edges away from the center, and leave all other low-high edges pointing from low to high. The selected leaf has score three, the center four, and other leaves zero.

For type 4, allocate two endpoint slots, one from their shared low neighbors and one from their union. The shared incidences have capacity at least 4/4=1, and all endpoint incidences have capacity 10/4; hence both fractional slots are possible. Each internal path vertex gets one slot from its four low incidences. Once matched, the low assigned to the union slot meets at least one endpoint, and the shared-slot low also meets it. Make this endpoint a source along the path and donate both assigned edges to it. Orient remaining path edges alternately from the source class to the sink class. The opposite endpoint is a sink, each internal source uses its slot to increase score two to three, and other slots are discarded. The two-vertex path is included.

For type 5, use two slots from the chosen adjacent pair exactly as for type 4; now the total pair capacity is 8/4=2. Allocate one slot to each remaining vertex. Make the pair member incident to both allocated lows have one outgoing H-edge, pointing to the other member (a sink). The remaining odd-order path around the cycle can be oriented alternately with both ends sources, toward the chosen pair. The distinguished member has score one plus two; all other sources have two plus one. Sinks score zero.

For type 6, allocate three slots using all twelve triangle incidences. One slot is restricted to lows meeting at least two of the three high vertices; these incidences have capacity at least one by hypothesis. Assign the other two lows arbitrarily to incident triangle vertices. If they meet the same vertex A, assign the shared low to a different vertex B. If they meet distinct vertices A,B, assign the shared low to one of A,B (it meets at least two of three). In either case the loads are 2,1,0 on the three vertices. A transitive triangle can have internal outdegrees 1,2,0 in that order, giving legal final scores 3,3,0.

For type 7 and C=K4, each high has three low neighbors. Split the four highs into two pairs. Allocate one slot to each pair's six incidences, and a third to all twelve incidences, total capacity three. Assign the first two lows to their respective pairs, hence to distinct vertices; assign the third to any incident high. Loads are either 2,1,0,0 or 1,1,1,0. In the first case use a transitive K4, giving scores 1,2,0,3 respectively before the donations. In the second, make the unloaded vertex a sink and cyclically orient the loaded triple, giving internal score two to each loaded vertex.

For C=K5, each high has two low neighbors. Allocate two slots from the ten incidences (capacity 2.5). If their assigned lows meet the same vertex A, choose a sink B distinct from A; let A beat B only, and the other three vertices beat A and B and form a directed triangle. Internal scores are 1,0,3,3,3, so donating both edges to A gives score three. If the assigned lows meet distinct A,B, choose another vertex as sink; orient the remaining K4 with internal scores 1,1,2,2 at A,B and the other two (a directed 4-cycle plus the two diagonals directed away from the desired score-two vertices, choosing them adjacent in the cycle, so they lie on distinct diagonals). Adding the edges to the sink gives scores 2,2,3,3 and 0; donate one to A and B.

The resource lemma makes all these donations disjoint globally. All final scores are legal, which is equivalent to an edge partition into 3- and 4-stars. QED.

## Exact limitation: all low vertices cannot always be sources or mixed sources

Take three disjoint copies of a K4,4 low-high incidence block. Each block contains four lows and four highs. Distinguish one high p_i per block i. In H, add a triangle on the three other highs of each block, and add the cross-block triangle on p_1,p_2,p_3. Thus G is connected, simple, has 12 degree-four lows, 12 degree-six highs, and edge-degree sum ten.

Suppose every low had outdegree 3 or 4. Each low permits at most one high-to-low edge, so at most twelve edges are donated to H. Every high triangle has at most one sink (adjacent vertices cannot both be sinks), so its total final score is at least six. Its three internal edges contribute exactly three, hence each triangle requires at least three donations. There are four triangles; all bounds must be attained, and each low donates exactly one. Each local triangle lies entirely in one incidence block and consumes exactly three of that block's four donations. Consequently each distinguished high p_i receives exactly one donation. In the cross triangle, each p_i then needs at least two outgoing internal edges to obtain a legal nonzero score. Three vertices cannot each have internal score two in a triangle, contradiction.

This is not a counterexample to star decomposition. In each incidence block choose one low to be a full source and the other three to be sinks. Every high now has three outgoing low edges; cyclically orient all four high triangles, giving score four. Thus permitting low sinks is genuinely essential in a general argument at degree-sum ten. The obstruction is independent of the [mixed incidence-factor counterexample](mixed-incidence-factor-counterexample-agent42.md), and complements the [uniform degree-four factor theorem](hypergraph-incidence-factor-agent42.md), which does handle all cycle-only H with exactly four low neighbors per high.

The original exact threshold remains 10 <= c_3 <= 11. Independent review of these component results is pending; no additional original-solution count.
