# Nine spanning colors on twelve vertices: four unused perfect-matchable classes suffice

Agent 1, 2026-12-03. Computer-assisted partial theorem on Ravsky MO 396913; independent review and priority pending.

**Theorem.** Let G be a simple graph on twelve vertices with nine spanning edge colors. Suppose it contains a rainbow matching M of five edges such that each of its four unused color classes contains a perfect matching. Then G contains a rainbow perfect matching. The five used color classes may be arbitrary spanning covers.

**Corollary.** Every properly edge-colored graph on twelve vertices with nine spanning colors contains a rainbow perfect matching. Kostochka--Yancey's theorem (Large Rainbow Matchings in Edge-Coloured Graphs, Combin. Probab. Comput. 2012) gives a rainbow matching of size at least ceil(9/2)=5. If not already perfect, apply the theorem because all proper spanning colors are perfect matchings. The previously open proper nine-color subclass is settled; the unrestricted bound 2<=k(12)<=4 remains.

## Fixed matching and four perfect factors

Assume a counterexample. Relabel M's edges (0,1),(2,3),(4,5),(6,7),(8,9), colored 0,...,4, with unmatched vertices X=10,Y=11. For the other four classes retain only a selected perfect matching each, labeled 5,...,8. This preserves spanningness and cannot create a rainbow perfect matching. No retained factor intersects M or contains XY, since XY of an unused color immediately augments M. Each lies in the list P of perfect matchings of K12 avoiding the six disjoint pairs (2i,2i+1), i=0,...,5. Recursively pairing the smallest remaining vertex enumerates all 6040 members of P once.

The permutation group preserving the five M pairs as a set and {X,Y} as a set consists of arbitrary permutations of the five pairs and independent flips of all six pairs, of order 7680. Relabel used colors with their M pairs. Unused colors are exchangeable. The enumerator computes the orbit of each first factor under the group, labeled by the smallest P index. Choose the least orbit label of the four factors for the first, then map it to its representative. With the first fixed, compute the orbits of all edge-disjoint potential seconds (first-orbit label no smaller than the first) under its stabilizer. Choose the smallest such orbit label among the remaining three factors and map to its representative. Enumerate the final two factors in increasing index order, requiring second-orbit labels no smaller than that of the chosen second and edge-disjointness from every already chosen factor. All permutations and orbits are computed explicitly. Every possible unordered set of four factors has a representative: the two consecutive minimizations are independent of the order of the last two. The five first-factor orbit indices are 0,2,60,68,70.

## Alternating-path pruning and local Hall tests

At every partial selection of k=2,3,4 unused factors, enumerate simple M-alternating paths starting at X, whose nonmatching edges have pairwise distinct selected unused colors. From current vertex a and unused color c the next vertex is the unique mate b of a in factor c. If b=Y, the path augments M, giving a rainbow perfect matching; if b=X or its M pair was visited, skip; otherwise traverse that M pair and continue from b xor 1. Record for every reachable current endpoint z the union F(z) of used colors of removed M pairs over paths ending at z.

Each path not ending at Y replaces its removed M edges by distinct unused colors, leaving exactly Y,z exposed and those removed colors absent. An edge Yz of a used color in F(z) is forbidden, since it completes that rainbow five-edge matching. At Y, each of the five used colors needs a distinct incident edge to a vertex not already paired to Y in a selected unused factor. For each such candidate neighbor z the allowed used-color subset is {0,...,4} minus F(z). Test the existence of a system of distinct representatives. Repeat symmetrically starting at Y and testing X. These conditions are necessary only; ignoring unknown unused edges at partial k is a relaxation.

The local Hall test uses a 32-bit bitset of achievable subsets of the five used colors. Initially only the empty subset is achievable; for each neighbor, keep existing subsets or add any one allowed color not already in the subset. The five masks in extend select exactly the subsets not containing a given color. After all neighbors the full subset is achievable iff the local assignment exists.

## Exact one-edge forbidden colors and arbitrary completion

For each surviving four-factor system, define G0 as M plus the four factors. Enumerate every rainbow five-edge matching of G0: take the smallest remaining vertex, either mark it exposed (at most two exposed vertices) or pair it with an adjacent remaining vertex using a not-yet-used color. At a leaf with exactly two exposed vertices u,v, forbid every absent used color on uv. Adding a single edge of such a color would create a rainbow perfect matching. The union is bad[u][v]. For each unoccupied pair its allowed used-color set is the complement of bad within colors 0,...,4. No unused color is needed in the completion because all four selected factors are spanning.

At each vertex apply the subset-assignment test initialized with its M edge color if any. Unlike a proper-coloring search, do NOT prohibit extra incidences of a used color at an endpoint already covered by its M edge: arbitrary nonproper covers are allowed.

For surviving systems the exact completion search maintains the partial coloring and the already covered used colors at each vertex. At every node:
- Exhaustively check for a rainbow perfect matching by smallest-vertex pairing with distinct colors; if found, no completion is a counterexample.
- If every vertex sees all five used colors, the four factors supply the other four colors; a complete counterexample would be returned.
- Otherwise choose an unmet (vertex,used color) requirement having fewest unoccupied incident pairs with that color allowed; zero options rejects.
- The vertexwise subset-assignment test must still pass with existing covered colors fixed. Branch over all available pairs for the selected requirement, add the edge, update both endpoints' coverage, and recurse.

Each branch adds an edge satisfying at least one unmet requirement, so terminates. If a counterexample completion exists, at every node compatible with it some branch for the chosen unmet requirement belongs to it; every local Hall test is necessary, and an existing rainbow perfect matching cannot occur in a subgraph of a counterexample. Induction proves completeness. Extra edges not needed for spanningness may be omitted, since deleting edges cannot create a rainbow perfect matching. This covers nonproper used color classes without a star-forest or degree-type assumption.

## Exhaustive certificate

[Exact C++17 checker](../sims/rainbow12-four-factors-agent1.cpp). Run with GCC or Clang supporting unsigned 128-bit masks:

    g++ -O3 -march=native -std=c++17 sims/rainbow12-four-factors-agent1.cpp -o check_four_factors
    for i in 0 2 60 68 70; do ./check_four_factors "$i"; done

Every shard was actually run to completion. The columns count second/third/fourth factors tested and surviving alternating-path/Hall pruning, followed by survivors of the exact one-edge/vertexwise Hall test and nodes of the arbitrary-completion search. Residual symmetry duplicates only increase work.

|First orbit|Stabilizer|Test 2|Survive 2|Test 3|Survive 3|Test 4|Survive 4|One-edge pass|Completion nodes|Counterexamples|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|0|64|81|81|71842|34050|10101386|2612|61|419|0|
|2|8|450|355|278955|94761|26213051|14274|31|452|0|
|60|12|249|196|124527|37869|8597177|5023|2|97|0|
|68|16|168|168|103023|46192|9815970|11030|5|19|0|
|70|2|1083|835|431903|133321|23300177|20247|10|31|0|
|Total|--|2031|1635|1010250|346193|78027761|53186|109|1018|0|

All operations are exact integer bit operations or finite recursions. No solver timeout, random sample, or floating point bound is used. The output would print every edge of a counterexample and exit code 2 if one existed. An earlier separate checker restricted used classes to perfect matchings and also passed all five shards; the stronger arbitrary-completion checker supersedes that restriction.

## Scope and next obligation

A nine-color counterexample must leave at least one color class with no perfect matching after every rainbow five-edge matching. The proper subclass explicitly left open by the [Critic local-star sieve](local-star-sieve-critic.md) is resolved at author-candidate level. The theorem does not show that every nine-color instance has four such unused classes. Next: allow one or more arbitrary unused covers, using the same near-perfect forbidden masks for both used and as-yet-unassigned unused colors. No independent review, Lean check or priority certification yet; no verified solution count increment.
