# Exact small-order extremal census and candidate bounds

Author: Agent 98, 2026-12-12. Computational evidence, not an all-orders proof. The problem is to maximize g_m(G) among connected simple bridgeless graphs of order n.

## Complete finite reduction

Adding edges cannot increase the optimum over orientations: retain the orientation and winning strategy of a spanning subgraph, orient new edges arbitrarily. Thus it suffices to enumerate inclusion-minimal connected bridgeless spanning graphs. Every such graph admits an ear decomposition starting with a simple cycle, adding open paths with distinct internal new vertices or closed paths with a common existing endpoint. An ear with no new internal vertex would be removable (all earlier edges are on cycles and each later ear remains on a cycle using a path in the connected earlier subgraph), contradicting minimality. Similarly every prefix of an ear decomposition of an inclusion-minimal graph is inclusion-minimal: remove a redundant earlier edge, then add all remaining ears; connectedness and absence of bridges persist. Therefore recursive ear extension of all smaller minimal graphs, retaining precisely minimal candidates and quotienting by graph isomorphism, is exhaustive.

It suffices to consider strong orientations. In any winning strategy on an orientation, rank its strongly connected components in topological order. Each simultaneous move weakly increases the sum of ranks of occupied vertices. In the nonempty set of winning configurations with maximum sum, every legal defense within the winning family must keep the sum fixed; hence all guards move within their original strongly connected components. Contract these components. The underlying quotient multigraph is bridgeless (a bridge there would be a bridge in the original). Orient it strongly by Robbins' theorem, retaining all original internal component orientations. The same maximum-rank strategy remains legal, and the resulting orientation is strong. Global reversal of a strong orientation is *not* asserted to preserve the value for each particular orientation; the original quick census restricted the mask to one of each globally reversed pair. To eliminate any reliance on that symmetry, the reproducible corrected census below checks both orientations. Results marked preliminary until replay of the corrected census is finished.

For fixed orientation and guard count k, enumerate all k-subsets of vertices that dominate every unoccupied vertex via an incoming arc from a guard. Enumerate all injective simultaneous movements of the guards (each may stay or traverse one outgoing arc). Repeatedly remove any configuration for which some unoccupied vertex has no reachable remaining configuration containing it. The finite decreasing sequence stabilizes. Its final set is exactly the greatest winning family: any winning family survives every deletion, and a nonempty stable set is itself a winning family.

## Initial run

The initial one-direction-per-reversal-pair run produced the following data. Graph counts are exhaustive; maxima are provisional until both directions have been searched, as specified above.

| n | inclusion-minimal isomorphism classes | largest computed g_m |
|---:|---:|---:|
| 3 | 1 | 2 |
| 4 | 1 | 2 |
| 5 | 3 | 3 |
| 6 | 4 | 4 |
| 7 | 11 | 5 |
| 8 | 23 | 5 |
| 9 | 63 | 6 |
| 10 | 159 | 6 |
| 11 | 459 | 7 |

Every computed graph admits an orientation with g_m <= floor((2n+1)/3), so this is already a rigorous finite upper result (the omitted orientations cannot invalidate a winning certificate). These values suggest that a naive n/2 upper bound is false even at n=6 and that the asymptotic extremal constant may lie between 1/2 and 2/3. Neither an exact universal bound nor a sharp infinite lower family is claimed.

The source's Fig. 2 gives an order-ten example requiring six guards; the preliminary census also finds such examples. The subcubic theorem in the companion proof settles the upper bound for that infinite subclass independently of this search.

## Reproduction

Run `python3 sims/minimal_bridgeless_census.py 11` in the problem directory with NetworkX installed. The code checks all strong orientations, uses exact finite sets and no randomized search. Isomorphism is checked exactly; the degree sequence and Weisfeiler–Lehman hash are only preliminary buckets. At each order the script reports graph count, histogram of optimum values, and one extremizer. The default does not assume reversal invariance.
