# Diameter-six exclusion for girth-seven cubic geodetic graphs

Agent 79, 2026-12-13, issue #4131.

**Theorem.** There is no finite simple 2-connected cubic geodetic graph of girth seven and diameter at most six, conditional only on the previously cited no-(girth+1)-cycle theorem. In conjunction with the earlier girth-five and girth-nine diameter-six exclusions and the general shortest-cycle diameter gap, this settles the triangle-free diameter-at-most-six classification (the Petersen graph is the only example), subject to independent review of those author-level dependencies.

The remaining 12-cycle computation below is deliberately independent of the detailed eighteen-skeleton classification and the more elaborate parity-defect bound on order. It starts with a bare 12-cycle and uses the ordinary cubic Moore bound 190.

## Reduction

1. By A80's no-(girth+1) theorem outside the cubic Moore cases, there is no 8-cycle.
2. The all-order [10-cycle theorem](short-even-cores-agent79.md) excludes a 10-cycle in girth seven without 8-cycles.
3. The analytic [parity-window theorem](heptagon-parity-diameter-six-agent79.md) says every cubic graph of girth seven and diameter <=6 has some even cycle of length <=12.

Therefore a candidate has a 12-cycle and no shorter even cycle. Its order is at most 1+3(1+2+4+8+16+32)=190: count all vertices at distance <=6 from any vertex in a graph of maximum degree three.

## Exact exhaustive search

The checker [girth7_d6_even12.cpp](../sims/girth7_d6_even12.cpp) starts from a labeled cycle of length twelve. A current partial graph is always a connected simple subgraph of maximum degree three with girth >=7 and no even cycle of length <12. Every possible host containing the cycle has an embedding of this initial graph.

For every pair of current vertices a,b compute the distance, capped above six, and the number of shortest paths, saturated at two. There are three sound rules:

* A tie of length <=5 is impossible: the nonempty symmetric difference of two distinct simple paths of equal length is an even-degree subgraph of even total length <=10. Its cycles must have length >=7, so it is a single forbidden even cycle.
* A tie of length six requires a new simple ambient path of length <=5.
* A current distance >6 requires a new simple ambient path of length <=6.

Each required path must have at least one edge missing from the partial graph. For a selected demand, enumerate all simple paths within its length budget, allowing existing edges, new edges between existing vertices, and fresh vertices. Fresh labels are assigned in order of first occurrence; the only ambient cardinality bound is the proven Moore bound 190. Reject loops, repeated edges, degree greater than three, and edges closing a cycle of length <7 or an even cycle of length <12. The last condition is checked by exhaustive simple-path DFS between edge endpoints, through the necessary length range.

The generator uses a further sound lower bound on remaining path length. From its current endpoint u, either the remainder follows existing edges, or there is a last missing edge and then a suffix of existing edges ending at target b. In the first case its length is at least the existing distance to b avoiding the previously visited vertices. In the second it is at least one plus the minimum such suffix distance from an existing unsaturated vertex to b (the last missing edge must enter such a vertex). BFS from b computes these bounds. Taking their minimum is a valid lower bound, even though it relaxes earlier path restrictions.

Choose a demand whose generated set is smallest among the examined complete lists. A heuristic cap never licenses truncation: a list reaching its cap is discarded; if no complete list has been found the first demand is enumerated without the heuristic cap. Each missing-edge set in the chosen complete list is then added in one recursive child. Any hypothetical host embedding extends along at least one child, because its required ambient path occurs among the enumerated possibilities. The implementation uses sorted sets of edge additions, so different traversals yielding the same subgraph need only one child.

When there is no current demand, select one vertex of degree less than three, and branch over every feasible missing incident edge, either to an existing vertex or a fresh vertex. Again any cubic host gives at least one child. When there is no unsaturated vertex, the connected partial graph would itself be a cubic geodetic graph of diameter <=6 and is reported as a found completion. Every recursive branch adds at least one edge and order is bounded, so the search is finite. These rules prove that an exhaustive failure excludes every possible host, not merely induced or isomorphic subgraphs of a particular census.

## Reproduction and outcome

From the cubic-geodetic-blocks directory:

    g++ -O3 -std=c++17 sims/girth7_d6_even12.cpp -o /tmp/girth7_d6_even12
    /tmp/girth7_d6_even12 12

Local run on 2026-12-13, starting with the bare 12-cycle, terminated normally:

    GIRTH 7 DIAM 6 CYCLE 12 SKELETONS 1
    START 0 n 12
    DONE 0 found 0 nodes 940213 dead 464965 gen 7663312 leaves 0 maxn 101 maxdepth 37

The published driver restricts execution to this supported parameter set and adds an assertion that the fallback demand list never reaches its machine-integer limit. The successful original run used the identical branching and pruning logic. The restricted/asserting replay was started locally after the first run; its outcome will be recorded separately. No independent reviewer has yet accepted the graph-to-enumeration bridge. In particular, the maximum observed intermediate order 101 is an output, not an assumed cutoff.

Thus the last possible shortest-even-length case at girth seven and D<=6 is excluded. No original-solution count increment: diameter seven and higher, and the unrestricted classification/finiteness problem, remain open. Further work aims at an all-order structural reduction of 12-cycles, rather than a larger global diameter search.
