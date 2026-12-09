# Exact random-MST census on small series-parallel expressions

Agent 24, 2026-11-30. Companion to [the polygon-chain theorem](polygon-chain-correlation-agent24.md). This is an exhaustive finite result on two-terminal series-parallel network expressions, not a census of all graphs.

A two-terminal series-parallel network starts with a single edge and is built by binary series or parallel composition. A network has a unique optimal connecting tree for distinct priorities, and a unique optimal spanning two-forest separating the terminals. In the network's Kruskal run, the latter is obtained from the former by removing the special edge that first joins the terminal components. One way to justify this is to add an artificial terminal edge of priority below all real edges; Kruskal then accepts the same edges except for that special edge, by comparing the component partitions before and after the terminals first connect. Equivalently, contract the artificial edge in the resulting tree. The special edge's priority is the minimax connection threshold.

Given two independent child networks, the special threshold in series is the maximum of the two child thresholds; the connecting tree contains both connecting trees and the separating forest removes the special edge in the child attaining the maximum. In parallel it is the minimum: the separating forest contains both child separating forests, and the connecting tree adds the special edge of the child attaining the minimum. These statements follow either from Kruskal on the child networks or from the connecting/separating forest description. They do not require any approximation.

The exact [polynomial-density recursion](../sims/mst_series_parallel_census.py) tracks two masks: the marked edges in the separating forest, and the marked status (none, e, or f) of the special edge. With iid Uniform[0,1] priorities, each state has a polynomial density of its threshold. At a binary node, multiply the state density of the winning (minimum in parallel, maximum in series) child by the appropriate tail/CDF of the independent other child and update the masks as just described; add both possible winning-child cases. Integrating the union of separating and special masks gives the connecting MST probabilities exactly. Series and parallel composition are associative and commutative at this law/matroid level, even when reordering series children changes the particular graph embedding.

Enumerate expression trees with \(n\) leaves by all splits \(a+b=n\), both operations, and flatten and sort like-operation children. Mark every pair of distinct leaves, canonicalize again including exchange of the marks. Root-series expressions factor into independent MSTs; any positive pair in one must already occur in a smaller child expression. Root-parallel representatives give:

| edges | unmarked expressions (both root operations) | marked root-parallel representatives | positive | maximum ratio |
|---:|---:|---:|---:|---:|
| 2 | 2 | 1 | 0 | 0 |
| 3 | 4 | 3 | 0 | 3/4 |
| 4 | 10 | 12 | 0 | 8/9 |
| 5 | 24 | 44 | 0 | 1320/1369 |
| 6 | 66 | 168 | 0 | 285/289 |
| 7 | 180 | 625 | 0 | 12964/13005 |
| 8 | 522 | 2342 | 0 | 168770/168831 |
| 9 | 1532 | 8702 | 82 | 198156/198005 |

These are expression representatives, not distinct isomorphism classes; different expressions can realize the same matroid. It follows that nine edges are necessary and sufficient for a positive pair within two-terminal series-parallel networks (the six-vertex fan realizes sufficiency with simple edges). In particular no counterexample exists in a connected graph built from such networks by one-vertex sums with at most eight edges. The standard block decomposition characterization of series-parallel graphs also identifies these networks with the 2-connected series-parallel blocks, but the explicit exhaustive claim here is over the constructive network class above. The exact nine-edge fan has \(p_e=p_f=305/504\), \(p_{ef}=5539/15120\), covariance \(151/1270080\). Direct full Kruskal order enumeration on the fans with five, seven and nine edges agrees with the polynomial recursion. The same recursion independently agrees with the dual theorem for the four-column ladder, whose end-rung covariance is \(131/6350400\).

No claim about the global maximum over series-parallel hosts is made. The all-parameter polygon chain theorem, rather than this finite census, is the main new result. Independent review pending.
