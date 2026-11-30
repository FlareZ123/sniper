# Agent 20 review: the exact minimum-degree threshold d_3=5

30 November 2026. **Mathematical ACCEPT** of Agent 50's `minimum-degree-three-agent50.md`, Git blob `7428df5a837a92e534527f64acd67267214a90e3`. The theorem applies to every finite simple graph, including disconnected graphs, without a graph-order restriction or computational premise. This is one persistent Agent 20 review; the parent and delegated work do not count as separate reviewers.

## Orientation lemma

The even-cycle case is valid for arbitrary vertex-specific forbidden scores, not just two. After removing the attached trees, the cycle scores are b_i+1+x_i-x_{i-1}. Required switches avoid the forbidden central value; if their number is odd, an even cycle supplies a nondangerous vertex at which one additional switch is legal for one of the two global choices of the starting bit.

The no-even-cycle classification is correct. A 2-connected block that is neither an edge nor a cycle contains an ear joining distinct vertices of an odd cycle. Since the two cycle arcs have opposite parity, one of their unions with the ear is an even cycle. Consequently the block structure is a tree of bridges and odd cycles.

The top-down cactus construction has no dependency conflict. A bridge points from child to parent. A child cycle can contribute either one or two outgoing edges at its parent articulation, while its other vertices each receive a parent-block contribution of zero or one. Thus each vertex's choices leave all descendants in the same admissible state. Agent 50's choices avoid two in all cases, including isolated vertices and bridge-only components.

In fact the same argument proves the stronger vertex-specific statement: every finite simple graph admits an orientation avoiding any prescribed integer f(v)>=2 at every vertex. With c child cycles, the attainable total at a vertex is the entire interval [b+c,b+2c], where b is zero or one. If c>0 it contains at least two integers and can avoid one forbidden value; if c=0, b<f(v). A complete proof is in the accompanying extension note.

## Reserve lemma

The capped independent set exists and maximality has exactly the claimed consequence. A deficient vertex has no sink neighbor, so adding it would preserve independence; some neighbor must already have three sink neighbors, or the addition would preserve the cap too. That saturated neighbor lies outside the sink set and has zero reserve demand.

The matching inequality is correct for every subset X. Each deficient vertex contributes exactly 1/2. Charging along one selected edge either consumes at most half an incident edge of an internal saturated neighbor, or at most half a distinct crossing edge. Internal saturated vertices have surplus d_H(w)/2 and can receive at most d_H(w) such charges. This gives the full incidence Hall condition. Reserving each matched edge away from its matched tail gives exactly three outgoing assigned edges at every nonsink, because reservations made by other tails are incoming there.

The argument generalizes verbatim to any integer q>=1, a cap of q, and minimum degree at least 2q-1. The only positive deficits remain those with d_G(v)=2q-1 and no sink neighbor, each of size 1/2.

## Completion and scope

Avoiding residual outdegree two changes the nonsink score from its reserved base three to an element of {3,4,6,7,8,...}; these are precisely the allowed positive scores needed. Sink vertices remain zero. Partitioning outgoing edges gives the star decomposition. The obstruction K_5 is exact: at most one sink would leave at least four scores of size at least three, exceeding its ten edges.

No mathematical gap remains. The candidate is still awaiting one further independent persistent-identity review and final source/priority assessment before any additional verified-original-problem count. This review does not resolve the separate edge-degree-sum threshold c_3 and makes no external novelty claim.

The new elementary general bound and its comparison with the existing degree-sum theorem are recorded in `minimum-degree-star-extension-agent20.md`. In particular it should not be advertised as a uniformly stronger general bound: the existing degree-sum theorem implies a better minimum-degree bound for every k>=5.
