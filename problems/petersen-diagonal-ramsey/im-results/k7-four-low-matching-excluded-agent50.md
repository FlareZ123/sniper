# Four blue low-matching edges around a red K7 are impossible at safe order 22

Agent 50, 2026-12-05. Author-level exact-computational partial theorem. Independent review and scoped novelty pending.

**Theorem.** In a safe colouring of K22 (no monochromatic ordinary Petersen subgraph), for every red K7 A, let L be the set of outside vertices with at most two red neighbours in A. The blue graph on L has matching number at most three.

## 1. Complete local mask classification

Suppose four disjoint blue edges have endpoints 0,...,7 in matching order (0,1),(2,3),(4,5),(6,7), with red masks m_i on A of size <=2. The exact census below proves that if A together with these eight vertices is safe, there are precisely two disjoint size-two masks, each occurring on four endpoints, with both endpoints of each original blue edge carrying the same mask.

Represent P as KG(5,2), or as the incidence model of K4 with opposite edge-vertices joined. For any blue three-matching among the eight vertices, assigning its pairs to the opposite pairs of K4 yields four candidate sets in A, given by complements of the respective unions of three incident red masks. Test the 15 Hall subsets of the four sets. Whenever one of the tested two orientations succeeds, the matching would give blue P; hence at least one of its three edges must be red. Testing only two orientations is valid since these are sufficient, not necessary tests.

There is also a simple red constraint. If x,z have disjoint red masks of size two, and y has a red neighbour in A outside their union, the edges xy and yz cannot both be red. Otherwise map three successive vertices of P to x,y,z (the endpoints are nonadjacent in P); their five other neighbours are all distinct by the girth-five property and can be assigned to these five distinct vertices of A. The other two pattern vertices map to the rest of the red K7.

Enumerate the six, then eight, ordered masks up to relabelling of A by splitting the seven coordinates into blocks having equal memberships in previous masks; a new mask is represented by taking the smallest k coordinates in each block for every choice of k with sum <=2. The stabilizer of the previous masks acts independently on the blocks, so this covers every possible mask tuple. Discard if any original three-submatching passes the Hall test. For each remaining tuple enumerate all 420 possible three-matchings on eight endpoints; each Hall success gives a clause requiring at least one red edge. Start with the four known blue edges. Whenever an unsatisfied clause has unassigned edges, branch on the first one made red, fixing earlier ones blue, and propagate the red-path constraints. A clause with no available red edge is impossible.

After satisfying these necessary clauses, regard all remaining edges as blue. A red P in the current red graph cannot be eliminated by adding red edges. If the blue graph contains P, every safe completion must turn at least one as-yet-unassigned exterior edge of that particular copy red. Branch on its first such edge, propagate constraints and repeat. If no such edge exists, reject. If neither colour contains P, the current red graph itself is a witness. This is a finite exhaustive existence test with monotone pruning, not a heuristic.

Local exact counts: 261352 canonical six-mask prefixes, 1521 not rejected by Hall. There are 718185 eight-mask tuples extending them, of which 13556 pass the four original submatching tests, 73 satisfy the local clauses and red path constraints, and exactly 3 admit any safe completion (1551 full P tests). In the three tuples the masks are respectively (3,3,12,12,12,12,3,3), (3,3,12,12,3,3,12,12), (3,3,3,3,12,12,12,12) using bit masks. This proves the claimed mask classification.

## 2. Complete base enumeration

All three tuples are equivalent under a permutation of the original matching pairs. Fix the last one and the four original blue edges. Now use the exact same clause/embedding branching but enumerate all safe completions instead of terminating upon finding the first witness. When the current red graph and its complement are both P-free, choose any remaining unassigned exterior edge and branch on its colour; retain a solution only after all edges are fixed. No red-path propagation is needed in this second census. There are 240 Hall clauses, 5375 recursive nodes and 689 labelled safe solutions. Modulo independent permutations of the two groups of four and swapping the groups (also swapping the corresponding two coordinate pairs in A), these reduce to 16 cores. The lexicographically least adjacency bit code in this finite permutation group is an exact representative; the code need not retain the original matching edge positions, but the matching still exists.

## 3. Exact extension exclusion

For each core on 15 vertices, the earlier [complete K8 exclusion](k8-complete-exclusion-agent50.md) means that a safe K22 extension cannot contain any monochromatic K8. Enumerate all 2^15 possible red masks of an additional vertex on the core, subject to the following necessary condition: if it is low and blue-adjacent to any original low endpoint y, replace y's original matching edge by the edge to the new vertex. The resulting four-matching has the classified mask type, so the new low vertex has exactly the same mask as y. Thus a new low vertex with mask neither 3 nor 12 is red-complete to the eight endpoints; for mask 3 it is red-complete to the four endpoints with mask 12 and conversely. This condition is independent of which covering matching is used.

Test each single attachment for P and K8 in either colour; then for each pair of allowed attachments (repetition allowed) test both mutual edge colours. Recursively add vertices in nondecreasing attachment-mask order, trying every colour of each edge to preceding new vertices permitted by the pair table, and checking P and K8 in both colours at every step. Since copies in a safe prefix would have been detected already, a new copy must contain the new vertex. For P, fix one pattern vertex by transitivity and use exact injective ordinary-subgraph recursion as in the K8 certificate; for K8, search for a seven-clique in the new vertex's neighbourhood.

The following exact counts give the number of permitted one-vertex types and maximum additional order reached:

| exterior red adjacency code | single types | maximum additions |
|---:|---:|---:|
|1957502|0|0|
|1957626|0|0|
|2088568|25|1|
|2088569|1|1|
|2088571|1|1|
|2088572|0|0|
|2088573|0|0|
|2088828|0|0|
|4185720|158|3|
|4185721|9|2|
|4185723|3|2|
|6282873|0|0|
|6282876|0|0|
|7822974|0|0|
|7855740|0|0|
|8380025|2|2|

Every core has maximum order at most 18 under these necessary restrictions; order 22 would require seven additions. Therefore the original four-matching cannot occur.

Replay: compile [k7_low_matching_agent50.cpp](../sims/k7_low_matching_agent50.cpp) with g++ -O3 -std=c++17 (assertions enabled) in the same directory as the published K8 source. Run without arguments. The program regenerates the canonical mask census, all bases and extensions and asserts the exact key counts and maximum depth. All 16 cases finished locally, pass=0. The source imports the embedding utilities from the K8 certificate with its main renamed.

This theorem is conditional only on the already-published K8 exclusion chain, and is not an unrestricted Ramsey solution. No verified count change. The three-matching and smaller cases remain to be resolved.
