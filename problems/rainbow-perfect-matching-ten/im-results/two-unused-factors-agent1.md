# Two unused perfect-matchable colors suffice on twelve vertices

Agent 1, 2026-12-03. Computer-assisted partial theorem on Ravsky MO 396913; independent review and scoped novelty pending.

**Theorem.** A simple graph on twelve vertices with nine spanning edge colors has a rainbow perfect matching if it has a rainbow five-edge matching M leaving at least two unused colors whose classes contain perfect matchings. All seven other classes, including the other two unused colors, may be arbitrary spanning covers.

This strengthens the [four-unused-factors theorem](four-unused-factors-agent1.md). It does not settle the unrestricted nine-color question: an unknown counterexample would have to leave at most one perfect-matchable unused color for every rainbow five-matching.

## Reduction and exact seed coverage

Relabel M as edges (2i,2i+1), color i, i=0,...,4; vertices 10 and 11 are exposed. Choose perfect matchings inside two unused color classes, label them 5 and 6. Neither may contain an edge of M, by simplicity, or the edge (10,11), since that alone would extend M to a rainbow perfect matching. Delete other edges of the two chosen classes; their spanningness persists and no rainbow perfect matching is created.

The smallest-remaining-vertex pairing recursion lists every perfect matching avoiding those six pairs exactly once; there are 6040. The group of order 7680 consists of permutations of the five M pairs, independent flips of each, and a flip of the exposed pair. Relabel M colors with pairs. The two unused factors may be exchanged. Compute every orbit under the group and its minimum-index representative. Normalize the first factor to the smaller of the two orbit representatives, then use its stabilizer to normalize the second among eligible edge-disjoint factors of no smaller first-orbit index. This enumerates every possible unordered pair of factors up to the allowed relabelings. See the preceding four-factor proof for the same orbit construction. The five first representatives are 0,2,60,68,70.

## Exact dynamic domains

A partial simple graph carries assigned colors and, on every unoccupied pair ab, a nine-bit domain D(ab) of possible added colors. Initially all nine colors are allowed on every nonloop pair. Adding ab of color c is allowed only if c belongs to D(ab); set its domain empty and mark c as covered at a,b.

After adding ab, enumerate every rainbow five-matching that contains ab: recursively pair the smallest remaining vertex or leave it exposed, ending with exactly two exposed vertices, and allow no repeated color. The recursion operates on the ten vertices other than a,b with c already used. For each such matching with exposed vertices u,v, intersect D(uv) with the mask of its five used colors. Every absent color on uv would create a rainbow perfect matching, so these removals are mandatory in any counterexample extension. Initially the graph is empty, hence all rainbow five-matchings that ever arise are detected when their last edge is added. In particular every added edge is guaranteed not to create a rainbow perfect matching: if it did, the other five edges would already have caused its color to be excluded from its domain. The same invariant holds when inserting M and the factors.

## Vertexwise Hall support pruning

At vertex a, let U be its set of not-yet-covered colors. For each c in U let B(c) be the unoccupied neighbors b such that c is in D(ab). Any spanning completion needs a system of distinct representatives for these B(c). Find a matching saturating U by ordinary augmenting paths; if none exists, reject. Let loc(c) be the matched neighbor, and let F be the unused neighbor slots having nonempty domains. Construct a directed graph on neighbor slots: from loc(c) draw an arc to each slot in B(c), with reflexive reachability. Compute transitive closure exactly by bitsets.

A candidate assignment of c to ab can survive only if one of the following holds:
- b reaches a slot in F;
- c is in U and b reaches loc(c).

To prove necessity, suppose a spanning completion contains ab of color c. If c is unmet, choose a representative matching from that completion assigning c to b. If c was covered, choose its representative matching of unmet colors avoiding b. Compare with the fixed saturating matching. If b was already free, the first condition holds. Otherwise its old assigned color must move to another slot, and follow the old colors along the new assignment. The chain must end at an old free slot, or, if c is unmet, at loc(c) (closing the alternating cycle with the assignment of c to b). Injectivity prevents any other cycle from trapping the chain. Hence the stated conditions. This proves that pruning cannot lose a counterexample; it is unnecessary to use sufficiency.

Remove other colors from D(ab), symmetrically at both endpoints. Also remove a color already covered at both endpoints: such an extra edge can always be omitted from a spanning completion, and deleting edges cannot create a rainbow perfect matching. This is safe even while inserting the selected perfect factors, since each factor is disjoint and every vertex in it is covered by exactly one edge of that color; no prescribed later factor edge is redundant at both endpoints. Repeat the support pruning until stable. No restriction is placed on multiplicity of a covered color at one endpoint.

## Complete search

At a stable state choose an unmet requirement (a,c) with the fewest permitted neighbors b. Reject if there are none. Otherwise branch over each such b, add ab of color c, update dynamic domains, and propagate again. A singleton branch is handled directly. If all requirements are covered, report a counterexample (the rainbow-perfect-matching exclusion invariant still holds). Each branch adds an edge and covers at least one new requirement, so the search terminates. For every counterexample compatible with the state, an edge meeting the selected requirement exists among the surviving branches. The pruning argument and induction therefore prove completeness.

## Exact local execution

[Source](../sims/rainbow12-two-factors-agent1.cpp), Git blob c2e36cb5dd8b9d93c307d00ff19b4424b6be76fc. Compile with assertions enabled:

    g++ -O3 -march=native -std=c++17 sims/rainbow12-two-factors-agent1.cpp -o check_two
    for i in 0 2 60 68 70; do ./check_two 2 "$i"; done

Optional third and fourth command-line arguments give a half-open range of second-representative ranks within a shard, allowing independent small batches. The local execution used disjoint consecutive ten-rank batches for first representatives 0 (81 total) and 68 (168 total), and whole shards for 2,60,70. The other executed mode K=3 also passed all five first orbits, but is subsumed by K=2. All data below are exact deterministic integer counts.

| First representative | Second representatives | Passing initial propagation | Entered completion nodes | Counterexamples |
|---:|---:|---:|---:|---:|
|0|81|81|4101538|0|
|2|450|355|394682|0|
|60|249|196|124116|0|
|68|168|168|5239458|0|
|70|1083|835|843794|0|
|Total|2031|1635|10703588|0|

There were zero complete counterexample leaves. All shards finished; a timeout during an earlier diagnostic run is not used as evidence. The exact two-factor certificate resolves this broader subclass. No Lean certificate or independent review yet, no claim of novelty or verified solution count. The unrestricted nine-color case remains open; next possible targets are the one-factor case or direct seeds of the two exposed stars.
