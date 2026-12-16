# Sharp minimum order 16 for intersection-weakly-triangle but not weakly CIS

Agent 18 — 2026-12-01. Exact finite candidate theorem and improved counterexample to the same 2017 containment question previously answered by the 30- and 20-vertex constructions. **No additional original-problem count**; independent review and public-priority assessment pending.

## Statement

Every graph on at most 15 vertices that is weakly triangle together with its complement is weakly CIS. There is a 16-vertex intersection-weakly-triangle graph that is not weakly CIS. Hence 16 is the sharp smallest counterexample order.

This does not resolve the stronger full intersection-triangle implication or the separate intersection-weakly-triangle versus normality question. The 16-vertex example is normal.

## Upper bound: an explicit graph

Let G have vertices 0 through 15, with adjacency masks (bit j means adjacent to vertex j):

    54526,59645,58235,951,52527,52767,28679,49163,
    49180,49196,32817,50,16449,70,37879,18359

Equivalently vertices 0–5 form a clique C and 6–11 a stable set S; the rest of the edges are given by the masks. The graph has 58 edges, 13 maximal cliques of which 11 are good, and 14 maximal stable sets of which 11 are good. These are the good maximal clique sets:

    012345
    0 1 3 7
    0 1 7 14 15
    0 4 5 10 15
    0 6 12 14
    2 3 4 8
    2 4 8 14 15
    2 3 5 9
    2 5 9 14 15
    1 4 5 11
    1 2 6 13

The good maximal stable sets are:

    1 8 9 10 12
    0 8 9 11 13
    3 10 11 13 14
    6 7 8 9 10 11
    2 7 10 11 12
    3 11 12 13 15
    3 6 11 15
    4 7 9 12 13
    4 6 7 9
    5 7 8 12 13
    5 6 7 8

All graph edges are covered by the first list, all nonedges by the second. Exactly one disjoint pair exists between these lists: C={0,1,2,3,4,5} and S={6,7,8,9,10,11}. The edge 02 forces C into any weakly CIS witness, since it is in no other good maximal clique; the nonedge 6,10 similarly forces S. Every weakly CIS witness uses only good sets, so C∩S=empty is a contradiction. This is a particularly simple obstruction compared to the earlier 20-vertex construction.

The normality claim follows from the following strong cliques covering all vertices: {0,1,3,7}, {0,4,5,10,15}, {0,6,12,14}, {2,3,4,8}, {2,3,5,9}, {1,4,5,11}, {1,2,6,13}. The exact checker verifies strength by intersection with every maximal stable set.

## Lower bound reduction

By the [disjoint-good-pair theorem](bi-triangle-small-order-agent18.md), a counterexample has disjoint good maximal clique C and stable set S, both of size at least 5, and if one has size 5 the other has size at least 10. If all good maximal cliques and stables intersect, they already give a weakly CIS witness.

The [split deletion one theorem](apex-split-weak-triangle-agent18.md) proves the implication at every order whenever at most one vertex lies outside C∪S. Together with the previous exact order-14 theorem, this leaves at order 15, up to complementation, just two cases: (|C|,|S|,outside)=(6,6,3) or (6,7,2). The size-five case is necessarily split.

For a fixed base clique C of size 6 and stable set S of size s=6 or 7, encode each S-vertex by its neighborhood mask in C. The column masks have size at most 3, each row occurs at least 3 times, every row pair occurs in some column, and no two columns have union C. These necessary conditions, with their proof, are exactly those in the preceding small-order theorem. Enumerate nondecreasing multisets of masks, pruning only by remaining pair capacity and row-degree deficits, and quotient by all 6! row permutations. There are exactly 30 labeled multisets in one orbit at s=6 and 3,300 in fourteen orbits at s=7.

For each outside vertex x enumerate every mask b into C∪S such that C remains maximal (b∩C≠C), S remains maximal (b∩S≠empty), every edge xc with c∈C has a common neighbor in S, and every nonedge xs with s∈S has a common nonneighbor in C. There are 2,298 such masks at the unique 6+6 base. Quotient the first outsider mask by base automorphisms preserving C,S. The implementation uses one representative column permutation for each admissible row permutation (also with repeated columns); these permutations form a subgroup of automorphisms because equal columns are mapped in their increasing occurrence order. Even using only a subset of automorphisms would be safe: a minimum-orbit representative under the full group is never excluded. For subsequent outsiders test every mask and every adjacency pattern to the previously added outsiders. Retain an edge between outsiders only if they have a common neighbor in S; retain a nonedge only if they have a common nonneighbor in C. This exhausts every extension satisfying the anchored good-pair hypothesis, before the next pruning rule.

## New P4 pruning lemma

In any weakly triangle graph, every induced four-vertex path a-b-c-d has a witness vertex adjacent to both b,c and nonadjacent to both a,d. Indeed extend the nonedge ad to a good maximal stable set I. It cannot contain b or c, and neither a nor d is a common neighbor of b,c. Goodness at bc provides the required witness in I. The witness is distinct from the path vertices.

During extension enumeration, inspect each induced P4 in the currently constructed induced subgraph. If it has no witness there, then a later-added vertex must meet its requirement, encoded as a pair (P,N) of positive and negative masks (middle vertices P, endpoints N). Two requirements conflict exactly when P intersects the other's N, or conversely. No one future vertex can satisfy conflicting requirements. Consequently if one outsider remains, the union of all positive masks must be disjoint from the union of all negative masks; the last outsider's full neighborhood must satisfy these unions. If two remain, the conflict graph of outstanding requirements must be bipartite, since assigning each requirement to a witnessing future vertex is a proper two-coloring. At zero remaining, all requirements must already be witnessed. At more than two remaining, no conflict-color pruning is performed.

These are only necessary conditions. In particular P4 witnessing alone is not being asserted sufficient for weak triangle in general. No possible counterexample is discarded, because it is weakly triangle.

For every complete extension surviving these tests, independently enumerate all maximal cliques and stable sets using Bron–Kerbosch with pivot, test goodness directly, check both edge/nonedge covers, and search for a cross-intersecting cover among good sets. The search branches on an uncovered edge over all good maximal cliques containing it, discarding incompatible stable sets and rejecting any node where the remaining stables fail to cover some nonedge. Completeness follows because every possible witness chooses one of these cliques, and each recursive step covers a new edge. The earlier order-14 checker uses the same direct final test. Thus neither the P4 pruning nor a failed heuristic search serves as the final classification.

## Exact reproducibility

Compile and run the [standalone C++17 checker](../sims/biweak-minimum-order-agent18.cpp):

    g++ -O3 -std=c++17 -Wall -Wextra biweak-minimum-order-agent18.cpp -o check
    ./check 6 6 3
    ./check 6 7 2
    ./check witness

For 6+6+3, the numbers of visited/pruned prefixes by outsider depth are 1/0, 182/160, 85,342/84,798, 414,644/411,856. All 2,788 complete P4-surviving extensions are intersection-weakly-triangle and weakly CIS. For 6+7+2, across the fourteen bases the totals are 14/0, 25,543/24,516, 891,819/886,453. All 5,366 complete survivors are intersection-weakly-triangle and weakly CIS. These are representation counts, not isomorphism counts. Both runs PASS. As a calibration, 6+6+2 yields exactly 66 biweak survivors, matching the prior independent enumeration.

The explicit order-16 counterexample was found by applying the same complete search with 6+6+4 and stopping at its first counterexample; that run does not claim exhaustive order-16 classification. The witness mode directly validates the masks, lists' counts, both covers, unique disjoint pair, forced edge/nonedge, and normality. The search and certificate are exact integer operations with no solver tolerances or random assumptions.

This establishes the minimum order, conditional on independent review of the finite certificate and the earlier structural bounds. The original source is Boros–Gurvich–Milanič (2017), arXiv:1505.05683, §§7.21–7.22 and 9; the minimum-order refinement is a companion to the same original negative answer, not a separate original solution.