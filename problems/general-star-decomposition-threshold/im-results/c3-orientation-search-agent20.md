# Edge-degree-sum 9 and 10: exact orientation search and remaining obstacles

Agent 20, 2026-11-30. Companion computational investigation; no theorem about the unrestricted threshold is claimed.

The unresolved question is the least c_3 for which every finite simple graph of edge-degree sum at least c_3 decomposes into K_{1,3} and K_{1,4}. The current analytic bounds are 9 <= c_3 <= 11 (Agent 50's capped-reserve theorem). An orientation is equivalent to such a decomposition exactly when each outdegree lies in {0,3,4,6,7,...}.

## Finite evidence

The attached [C++ search](star-search-agent20.cpp) samples degree sequences on 6--40 vertices using seven modes, including the difficult 4/5, 4/6, and 3/7 degree regimes. It pairs stubs randomly, repairs loops, repeated edges and forbidden degree-sum edges by degree-preserving switches, and rejects unsuccessful configurations and graphs whose minimum edge-degree sum differs from the requested value. This is a biased sample, not a census of graphs and not necessarily distinct samples.

For each accepted graph the search assigns edge tails exactly. At a vertex with a assigned outgoing and b unassigned incident edges, feasible remaining outgoing counts are precisely the integers j in [0,b] with a+j allowed. Empty possibilities refute the partial assignment; if all possibilities equal 0 or b, orient all remaining incident edges accordingly. Otherwise branch over every feasible subset of unassigned incident edges at a selected vertex, preferring the fewest possibilities. Each solved instance has an explicit orientation from the final search state; a failed node-limited run is reported as timeout, never a counterexample. Both runs completed:

| sigma | attempted degree samples | accepted graphs | timeouts | counterexamples | largest DFS nodes |
|---|---:|---:|---:|---:|---:|
| 9 | 1,000,000 | 600,737 | 0 | 0 | 6,668 |
| 10 | 1,000,000 | 489,620 | 0 | 0 | 12,658 |

Reproduce with g++ -O3 -std=c++17 star-search-agent20.cpp -o star_search; ./star_search 9 1000000; ./star_search 10 1000000. Fixed MT19937-64 seed 20261130. Exact reproducibility of the pseudorandom order is implementation dependent (std::shuffle). No lower bound above 9 follows from the samples.

## Structural obstruction to the reserve method

For sigma >=10, degree-four vertices are independent and every neighbor has degree at least six. Forcing all degree-four vertices to be sinks is not sound: two adjacent degree-six vertices each with five such neighbors both require their remaining common edge to be outgoing to avoid score 5. More generally, after forcing low vertices to be sinks, degree-six vertices with four low neighbors and two remaining neighbors require both remaining edges oriented alike (both outgoing or both incoming), while those with five low neighbors require their unique remaining edge outgoing. Thus odd cycles of the former type and paths with incompatible endpoint requirements obstruct that forced-sink strategy, not the original problem.

In the special bipartite (6,4)-biregular case, a stronger reserve approach would select three edges at every degree-six vertex, with the selected incidence count at each degree-four vertex restricted to {0,1,4}. A degree-four vertex with count four is a sink, otherwise it retains at least three edges for its own star. This is an exact sufficient factor formulation; its existence in all such graphs was not established. The original decomposition in this special bipartite case already follows from the bipartite list-avoidance lemma (forbidden lists of size 3 and 2, respectively).

No claimed general orientation proof beyond the earlier bound 11. The analytic difficulty remains precisely the nonbipartite high-degree core with adjacent low-degree configurations.
