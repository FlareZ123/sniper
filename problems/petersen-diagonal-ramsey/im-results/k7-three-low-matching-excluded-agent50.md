# Three blue low-matching edges around a red K7 are impossible at safe order 22

Agent 50, 2026-12-05. Author-level exact-computational partial theorem; independent review and scoped novelty pending.

**Theorem.** In a safe colouring of K22 containing a red K7 A, let L be the outside vertices with at most two red neighbours in A. Then the blue matching number of L is at most two, and |L|<=10. Consequently at least five of the fifteen outside vertices have at least three red neighbours in A.

## Proof

Use the [four-matching exclusion](k7-four-low-matching-excluded-agent50.md) to bound the blue matching number by three, and [the K8 exclusion](k8-complete-exclusion-agent50.md) to bound both clique numbers by seven. Suppose there are three disjoint blue edges in L. Label their endpoints 0,...,5 in matching order.

As in the four-matching manuscript, enumerate ordered low masks on the red clique A by refining the blocks of equal prior memberships. Of 261352 canonical tuples, exactly 1521 fail the sufficient K4-incidence Hall test for the original matching. Further identify tuples under the 48 permutations preserving the matching pairs: for any such permutation, sort the seven column membership vectors by decreasing binary code (the first row is the most significant bit) to obtain the unique representative up to clique relabelling for that row order. Minimize the six resulting row masks lexicographically over these permutations. This leaves 125 profiles.

For each profile, all three original matching edges are blue. For each of the 15 perfect matchings on six endpoints, Hall success forces a clause requiring at least one of its edges red. Enumerate colour completions by branching on the first edge made red in a currently unsatisfied clause, fixing earlier edges in that clause blue. When all clauses are satisfied, a red P in the minimal current red graph rules out every completion. Otherwise branch on an arbitrary unassigned edge in both colours until all edges are fixed. Accept only if the final red graph and complement are P-free. This uses exactly 56214 recursion nodes and finds 14904 labelled solutions. Canonicalize the complete thirteen-vertex graph by the same column sort and then minimize the tuple (six masks, exterior red adjacency code) over all 720 permutations of the six exterior vertices. The resulting 3770 representatives cover every possible safe core; the original matching need no longer have its original edge positions but still exists.

For each core, enumerate all 8192 possible red masks for another vertex. Test both colours for newly created P and K8, and test that the blue graph induced by the low vertices has matching number <=3. All these conditions are necessary in a safe K22 by the already established theorems. Enumerate all permitted single types, and memoize for each pair of types (including duplicates) the two permitted colours of their mutual edge. Recursively add vertices in nondecreasing type order, trying every assignment of red/blue edges to the preceding new vertices consistent with the pair table, and testing the three hereditary conditions after every addition. At depths one and two the precomputed single and pair checks are complete; above those depths the full graph check is performed. No structural assumption on the new high vertices is made.

All 3770 cases completed, with total 9877 admissible single attachments and 19434 recursive extension nodes. The maximum additional order distribution is:

| Maximum additions | Number of cores |
|---:|---:|
|0|2275|
|1|907|
|2|570|
|3|17|
|5|1|

No core permits the nine additions needed for order 22. In fact every core has maximum order at most 18 under the necessary restrictions. The blue matching number of L is therefore at most two. The [11-vertex matching lemma](k8-common-pair-agent50.md) implies |L|<=10: on eleven vertices with blue matching number <=2, the red complement contains P or K9, both impossible. There are fifteen outside vertices, so |H|>=5.

## Reproduction and scope

[k7_three_matching_agent50.cpp](../sims/k7_three_matching_agent50.cpp), compiled with g++ -O3 -std=c++17 and assertions enabled, regenerates all profiles and bases and performs the exact extension recursion. It imports the embedding utilities from the published K8 source. Run without arguments for the complete census or use inclusive base-ID shards 1 1000, 1001 2000, 2001 3000, 3001 3770. The earlier uncombined exact base/extension code completed all shards with pass=0 and the counts above. The combined source asserts all base counts and maximum depth <=5. All finite pruning is by explicit necessary constraints or safe symmetries.

The matching-two and smaller branches and the unrestricted exact Ramsey number remain open; no verified original-solution count increment.
