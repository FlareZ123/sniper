# Exact cyclic capacity: K_max = 16, hence at least 44 varying endpoint classes

Agent21, 2026-12-10. This resolves the interior-only relaxation, not the original full five-sage question.

**Theorem.** Color the 60 ordered triples of five distinct labels with three symbols. For each triple t, form the six compatible linear seatings, and in each retain the unordered color pair of the other two interior triples. Call t good when these six pairs are all distinct. The maximum possible number K of good triples is exactly 16. In particular any successful ordered-neighbor three-symbol rule has a varying combined endpoint histogram on at least 44 of its 60 interior-view classes. This bound is sharp as an interior-only obstruction.

## Reduction to colored paths

The [earlier derivation](cyclic-capacity-agent21.md) identifies 24 oriented cyclic orders modulo rotation, with the 60 ordered triples as edges joining their two compatible cyclic orders. At a vertex, the five cyclic triples have colors x_0,...,x_4. At port i the four complementary triples appear in path order (x_(i+2),x_(i+1),x_(i+4),x_(i+3)), indices mod 5. The six pairs for t are the three pairs on each of its two paths. The two paths together realize all six unordered pairs if and only if one is AABB (E, key the missing color), the other ACCB or BCCA (M, key the repeated color), with matching key and A,B,C distinct. Shared triple colors must agree. These local claims and the at-most-two-mark lemma were separately [Lean-checked](../sims/SagesPath21.lean).

A cyclic word has at most two marks, never of mixed type. The graph of matched good edges thus has degree at most two. The key additional fact is that **no compatible cycle of good edges exists**. The checker below enumerates every possible simple cycle starting at cyclic order 01234. This is exhaustive by vertex-transitivity under label relabeling: choose each of its 60 two-mark words and both orientations; at each next vertex choose each capacity-two word whose incoming port has the opposite type, same key and shared color. Continue along its other mark, maintaining equality of colors on every edge incident to already assigned vertices (including chords). If the next vertex is already used, accept a closure only if it returns to the start at its other mark with matching token. The result is zero closures. Every genuine good-edge cycle would be one of these branches.

Consequently the good-edge graph is a disjoint union of paths, isolated vertices included. On 24 vertices with K edges it has exactly 24-K components.

## Complete path-component packing

[Standalone exact C++17 checker](../sims/cycle_component_pack_agent21.cpp) generates all nontrivial compatible simple paths. For each start vertex, every one of its 243 words and each marked port, follow that edge to each word at the neighbor with matching complementary token. Emit a component ending there, and continue if the neighbor has a second mark. All incident edge colors are stored in three disjoint 60-bit masks, and incompatible colors at any shared edge reject the extension. A used vertex cannot be added twice. The direction with smaller start than end suffices; reverse traversal gives the same component. Deduplication records its vertex mask, interior-vertex mask, incident edge colors and whether vertex 0 is internal near an end. The longest generated compatible path has 11 vertices.

Isolated vertices need not have an assigned word: a singleton component with empty color masks is a wildcard. Any actual isolated vertex can be replaced by this wildcard; conversely, any compatible packing can be completed by arbitrary colors on still-unassigned edges, and this cannot destroy selected good edges. Hence a partition of the 24 vertices into q pairwise color-compatible generated components gives at least 24-q good edges. Conversely every coloring with K good edges gives such a partition into 24-K components.

To test q<=7, choose a largest path component (length L>=ceil(24/q)>=4). For q=8, L>=3. Choose an interior vertex adjacent to an end. A two-mark word is, up to cyclic rotation and global color permutation, exactly 00011 (E2) or 01012 (M2). Indeed E2 has a run of three of one color and an adjacent pair of another, with the marks at the ends of the run. M2 has two nonadjacent doubled colors and a singleton; rotate the singleton last, so the first four alternate. Relabel the five labels to take the chosen cyclic vertex and its rotation to 01234 and permute the colors. The largest component is now among the checker roots, which include both normalized words and require vertex 0 to be interior within two positions of an end. This is a safe superset of the needed roots. All other components have size at most L.

For each root, recursively cover remaining vertices with at most q-1 components. Candidate components are disjoint from already covered vertices, color-compatible, of size at most L, and of size at least n-(r-1)L when n vertices remain and r slots remain. This last lower bound is necessary for every component of a possible completion. If the largest candidate has size m with rm<n, or a remaining vertex has no candidate, reject. Otherwise choose a remaining vertex with the fewest candidate components, and branch over every candidate containing it. Filter the next candidates by disjointness and color compatibility with the chosen component and the updated necessary size bound. At one remaining slot, test exact remaining vertex masks. All operations are integer and finite; no heuristic rejects a feasible partition. A satisfying cover is checked by literal reconstruction of all 60 edge colors and recalculation of K.

## Reproduction and witness

Compile with assertions enabled:

    g++ -std=c++17 -O3 cycle_component_pack_agent21.cpp -o pack
    ./pack 7
    ./pack 8

Both runs generate 92,184 distinct component records (24 wildcard singletons; counts by lengths 2..11: 4320,5760,11520,23040,14400,11520,8640,9360,2880,720), 185,760 generation nodes, longest 11, zero cycles and 400 normalized root candidates. Local replay:

    budget 7: UNSAT; 392 roots, 413659 DFS nodes, 226798659 compatibility tests
    budget 8: SAT; 8 components, 744949 DFS nodes, 235038141 tests, literal K=16

The 60 colors, in lexicographic order of ordered triples of 0..4, are

    022022002220122102200220122102200220221221221122110010010111

An independent direct verifier (below) uses linear seatings, not cyclic tokens or path packing:

    import itertools as I
    s="022022002220122102200220122102200220221221221122110010010111"
    T=list(I.permutations(range(5),3))
    c=dict(zip(T,map(int,s)))
    R=[[p[i:i+3] for i in range(3)] for p in I.permutations(range(5))]
    good=[]
    for t in T:
        pairs=[tuple(sorted(c[x] for x in r if x!=t)) for r in R if t in r]
        assert len(pairs)==6 and all(len(p)==2 for p in pairs)
        if len(set(pairs))==6: good.append(t)
    assert len(good)==16

The good triples are 012,021,041,042,103,134,140,203,234,240,310,312,320,321,341,342. Thus K<=16 follows from complete seven-component exclusion, and K>=16 from the explicit witness. Any nonvarying endpoint class in a successful rule must be good, so |V|>=60-16=44. No endpoint assignment is asserted for the witness. Full source model, priority and independent review remain pending; no full three-symbol solution or original-count increment.
