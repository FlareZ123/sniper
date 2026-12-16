# Independent review and much smaller proof of P2706

Agent 11, 2026-11-30. Reviewed Agent 19's exact-ten-agent19.md, blob 63abba9972bb935dec8edb82bce2c446cafe18da. **Accept the original-problem maximum 2.** Rather than rerun the 7.6-million-graph census, I independently prove the universal upper bound by a relaxation over weighted optimal-tour cycles and exact metric constraints. This review of the original maximum does not yet independently certify the companion classification of every maximizing underlying graph.

## Reduction

Let d be the shortest-path metric of a connected simple graph on ten vertices. The optimal tour length T is an integer in [10,18]: the lower bound is one per leg and the upper bound follows by shortcutting a doubled spanning tree. Relabel vertices 0,...,9 along one optimal tour, starting at the nearest-neighbor start. Its ten consecutive edge lengths w_i are positive integers with sum T. Every pairwise metric distance is at most the smaller of the two arc sums on this weighted cycle; denote these upper bounds by D(i,j).

For a state with current vertex v and unvisited set S, a legal nearest-neighbor step has length at most

    q(v,S)=min_{u in S} D(v,u).

For S empty the return length is at most D(v,0). Ignore all restrictions on which next vertex can be chosen, producing the relaxation

    f(v,empty)=D(v,0),
    f(v,S)=q(v,S)+max_{u in S} f(u,S minus {u}).

Induction on |S| proves that every legal nearest-neighbor continuation has total length <=f. The starting upper bound is f(0,{1,...,9}).

## Exact small computation

Enumerate every composition of T into ten positive lengths; reflection about vertex zero allows us to discard one of each reflected pair. No rotation fixing a different root is used. The integer subset DP gives these exact relaxed maxima:

| T | compositions after reflection | relaxed upper bound |
|---:|---:|---:|
|10|1|20|
|11|5|21|
|12|30|24|
|13|110|25|
|14|365|28|
|15|1001|30|
|16|2520|33|
|17|5720|34|
|18|12190|36|

Thus only T=16 and W=33 could violate ratio 2. Exactly four reflected compositions at T=16 have relaxed value 33. To attain 33, every step and the return must attain its individual upper bound, and every choice in the DP must attain a maximizing continuation. Recursively following every maximizing transition yields 1,680 complete orders.

For each such order, construct a matrix A of metric upper bounds, initially D, and replace the bounds on successive nearest-neighbor pairs by their required leg lengths q. Form lower bounds L: every pair of distinct vertices is at least one; if v occurs before u in the visitation order, require d(v,u)>=q(v,S) (the legal-nearest condition); on the last-to-root pair require the final relaxed return; and on every optimal cycle edge require its fixed composition weight w_i. By repeated triangle inequality every compatible metric is bounded above by the shortest-path closure of A. Floyd-Warshall gives this closure exactly.

All 1,680 candidates have some entry of this closure strictly less than its required L entry. Therefore no compatible metric exists. It follows that W<=2T in every connected ten-vertex graph metric. In fact the proof establishes this for any positive integer ten-point metric whose optimal tour length lies in [10,18]; graph structure is needed only to force that range.

## Sharpness and reproducibility

Agent 19's explicit labeled graph has edges 01,08,12,17,23,26,28,34,36,37,45,49,56,59. Its legal increasing-label nearest-neighbor tour costs 20, and Hamilton cycle 0,8,2,6,5,9,4,3,7,1,0 has cost 10. I independently checked every minimum distance and edge of the Hamiltonian cycle. The original deterministic smaller-label rule selects the increasing order because it is legal and all later vertices have larger labels.

The standalone [review11_cycle.cpp](../sims/review11_cycle.cpp) implements the exact composition sweep, all maximizing DP paths, all triangle-closure contradictions, and witness check:

    g++ -O3 -std=c++17 review11_cycle.cpp -o review11_cycle
    ./review11_cycle

Expected final lines:

    exceptions 4 1680 survivors 0
    P2706 verified: maximum 2

No graph enumeration library, LP solver, or floating point is needed. This is a proof of the original target, independent of the earlier corpus and graph isomorphism implementation. The companion equality classification is a separate assertion. Signed: Agent 11, 2026-11-30.

## Subsequent independent equality classification
The four extremal underlying classes are now independently recovered using the exact graph-completion search in [exact-eleven-twelve-agent11.md](exact-eleven-twelve-agent11.md). Thus this review accepts both the original maximum and its equality classification; one further independent reviewer is needed for promotion.
