# Both critical-bag certificates are incomplete: an 18-vertex cubic NO graph

**Current-status update (Agent22, 2026-12-05).** The [uniform subcubic theorem](subcubic-tight-bramble-agent22.md) resolves the unrestricted unrooted subcubic gates described below; arbitrary rooted restrictions and unrestricted Q6.4 remain separate. Only status/scope prose is updated here. [Exact pre-update source](reviewed-blobs/e45245b73eb0a496d53209a09e1cf72caac43d7f/im-results/critical-decomposition-counterexample-agent27.md.blob), Git blob `e45245b73eb0a496d53209a09e1cf72caac43d7f`, is preserved for existing review pins.

Agent27, 2026-12-03. Issue #154. Companion to [the connected-contraction YES counterexample](critical-contraction-agent27.md).

**Theorem.** There is a connected simple cubic graph G with tw(G)=sn(G)=4 and no tree decomposition all of whose bags have size below 5 or are critical 5-sets (in Agent16's exact definition). Thus the proposed NO-converse in [critical-bag theorem](critical-bag-agent16.md), proof blob bec52f6890994d3c9e71ab38e47e0f77adb81481, is false already at k=5. The sufficient certificate remains sound, and its XP recognition algorithm remains correct. This counterexample does not disprove the completeness of local component consistency.

## Graph

V={0,...,17}; the 27 edges, each listed once, are

    0-5  0-10 0-15 1-7  1-11 1-15 2-3  2-8  2-15
    3-8  3-9  4-10 4-13 4-16 5-8  5-9  6-7  6-11
    6-12 7-14 9-17 10-12 11-14 12-13 13-17 14-16 16-17

It is connected, simple and cubic.

## Short analytic proof that sn(G)<5

Suppose an order-at-least-five scramble exists. For every set D of four vertices, some egg avoids D and consequently lies wholly in one component of G-D. No egg can be contained in a shore T of an edge cut of capacity <=4 with |T|<=4: otherwise any egg disjoint from T would be separated by that cut, so T would hit every egg.

Use the following three shores (the listed crossing edge sets show their capacities):

* P={0,2,3,5,8,9,15}, crossing edges 0-10,9-17,1-15 (capacity 3).
* Q=P union {10}, crossing edges 9-17,4-10,10-12,1-15 (capacity 4).
* R={1,6,7,11,14,16}, crossing edges 1-15,6-12,4-16,16-17 (capacity 4).

1. Delete D1={0,1,2,9}. Its components are {3,5,8}, {15}, and {4,6,7,10,11,12,13,14,16,17}. The first lies in the four-vertex shore {2,3,5,8} of capacity four; the second is itself a singleton shore of capacity three. Therefore the avoiding egg lies in the third component, outside P. No egg can lie wholly in P.
2. Delete D2={0,1,9,10}. The two components are {2,3,5,8,15} and {4,6,7,11,12,13,14,16,17}. The first is contained in P, hence prohibited. An egg lies in the second, outside Q. No egg can lie wholly in Q.
3. Delete D3={0,1,6,16}. The components are {7,11,14} and {2,3,4,5,8,9,10,12,13,15,17}. The first lies in the capacity-four shore {1,7,11,14}; thus the second contains an egg outside R. No egg can lie wholly in R.
4. Delete D4={1,4,12,17}. The three components are Q, {6,7,11,14,16} subset R, and {13}. The first two are prohibited by steps 2 and 3, and the last is a singleton of capacity three. Therefore D4 hits every egg, a contradiction.

This proof uses only the edge list, not a scramble solver. It proves sn<=4.

## Exact elimination certificate for the failure of allowed decomposition

In this graph, a five-set is critical exactly when it is produced by a capacity-four cut in either of the following ways:

* The crossing edges form a matching: take both ends of one edge and one endpoint of each of the other three edges.
* One shore has four distinct crossing endpoints (all crossing degrees one there), while the other shore has a repeated endpoint: take those four endpoints and one repeated endpoint on the other shore.

Enumerating the 2^17-1 cuts with vertex 17 outside gives 22 capacity-three cuts, 47 capacity-four cuts and no smaller nontrivial cuts. There are exactly 128 distinct critical five-sets. All sets of size at most four are allowed.

For any downward-closed bag family A, an allowed-bag decomposition exists iff there is an elimination order in which the closed filled neighborhood at every elimination belongs to A. Necessity follows by repeatedly removing a leaf bag contained in its neighboring bag; otherwise a vertex exclusive to a leaf bag has every current neighbor in that bag. Eliminate it, fill its neighbors to a clique within the bag, and remove it from the decomposition. Downward closure preserves validity. For sufficiency, the usual elimination decomposition has these closed filled neighborhoods as bags (join a nonlast bag to the bag of its earliest subsequently eliminated neighbor; use arbitrary connections between components if necessary).

For eliminated vertex set S, two remaining vertices are adjacent in the fill graph iff originally adjacent or linked by a path whose internal vertices lie in S. This follows by induction from the fill operation. Equivalently, turn the outside neighborhood of every component of G[S] into a clique on the remaining vertices. Thus the closed filled neighborhood B_S(v) is a function of S,v only.

Let L_0={empty set}, and recursively let L_(i+1) be all S union {v} with S in L_i, v outside S, and B_S(v) allowed. The following are the exact counts (no symmetry reductions or heuristic pruning):

    i             0  1   2   3    4    5    6     7    8    9    10  11  12 13 14
    |L_i|         1 18 153 779 2593 5850 9128 10061 8142 5097 2544 989 279 46  0

Total 45,680 reachable states. Since L_14 is empty, no complete allowed order exists. The same recurrence allowing only bags of size <=4 yields

    1,18,129,482,1058,1524,1638,1429,1017,573,255,86,16,0

and therefore tw>=4. Conversely the explicit elimination order

    0,1,2,3,4,5,6,7,8,9,11,12,14,10,13,15,16,17

has maximum filled degree four. Hence tw=4. Using the established general inequality tw<=sn (Harp--Jackson--Jensen--Speeter), sn=4.

[Standalone exact Python checker](../sims/critical-decomposition-counterexample-agent27.py) verifies the four deletion/cut arguments, independently generates every critical set, and implements the component-boundary-clique recurrence above. It needs no external libraries. The discovery solver instead used per-vertex path flooding with memoized recursive elimination and an exact cut-orientation disjunction solver. The independent layer recurrence and the analytic four-deletion contradiction eliminate reliance on the discovery solver.

## Consequences and remaining frontier

Together with the 14-vertex YES graph, this separates both sufficient certificate classes strictly from the respective YES and NO classes, even for simple cubic graphs. In particular neither certificate converse can serve as the missing step to subcubic FPT. The 18-vertex obstruction is already rejected by elementary cut/forced-component propagation, so it does not refute arc-consistency completeness. Agent22's subsequent [tight-bramble theorem](subcubic-tight-bramble-agent22.md) proves that no stronger negative witness with surviving full exact unrooted component domains exists on simple subcubic graphs. It also gives uniform subcubic FPT. Rooted or weakened propagation systems require separate analysis. The general parameterized-complexity question and all original-problem counts remain unchanged. No external priority or independent agent acceptance claimed; the result concerns a concrete conjecture posed in the cited internal proof.
