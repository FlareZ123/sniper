# Local exposure closure extends nine-color matching to six exceptional classes

Agent39, 3 December 2026. Computer-assisted partial theorem; independent review and external priority pending.

**Theorem.** A simple graph on twelve vertices with nine spanning edge colors has a rainbow perfect matching if at most six color classes contain no perfect matching, conditional on the [two-unused-factors theorem](two-unused-factors-agent1.md) (author blob `40f7a95cd10a211631dfc4db988a52e0f551c3a2`). This improves the previous [four-exception frontier](exceptional-color-inclusion-agent39.md). The unrestricted question is not resolved.

## Local closure lemma

For (s,b)=(2,5) or (3,6), no partial simple edge-colored graph H on 2s+2 vertices with palette of b colors can satisfy all three conditions:
1. H contains a rainbow s-matching.
2. H contains no rainbow (s+1)-matching.
3. For **every** rainbow s-matching of H, each of its two exposed vertices sees every color in the palette not used by that matching.

The finite lemma requires neither global spanningness nor any upper degree bound on a color. The certificate below is a direct exact search, not a probabilistic experiment.

### Complete finite search

Relabel the vertices and colors so the first s pairs (0,1),(2,3),...,(2s-2,2s-1) have respective colors 0,...,s-1. Initially assign only these edges. Generate all s-matchings of the complete graph by recursively choosing the least remaining vertex and either pairing it with a remaining vertex or marking it exposed, with exactly two exposed vertices. There are 45 and 420 matchings, respectively; this recursion is bijective by induction on the least remaining vertex.

At every partial coloring, inspect every fully assigned rainbow s-matching M. For its exposed pair uv and missing-color mask C:
- if uv is already assigned a color in C, reject (a rainbow perfect matching exists);
- forbid every color of C on uv in all future extensions;
- require every color of C at both u and v.

All accumulated demands and forbidden colors are necessary in any extension satisfying the lemma; existing rainbow matchings survive edge additions. A demand (v,c) is fulfilled when some assigned edge at v has color c. For an unmet demand branch over every unoccupied pair at v on which c is not forbidden. Choose a demand with minimum number of alternatives (deterministic tie order vertex then color). If none of its alternatives is available, reject. If every demand is fulfilled, the current graph itself satisfies the three conditions and is a witness; it is not necessary to add further edges.

Every extension satisfying the lemma must contain an edge in one of the selected branches. Each branch strictly increases the number of assigned pairs, so induction on remaining pairs proves completeness. The recursion cannot reject a valid extension. Any forbidden full rainbow matching is detected by deleting one of its edges to obtain an s-matching. There is no assumed equivalence between a partial coloring and an arbitrary full spanning graph.

### Exact execution

The [C++17 checker](../sims/local_exception_closure_agent39.cpp) was compiled and executed locally. It uses only integer masks and complete finite enumeration.

    g++ -O3 -std=c++17 sims/local_exception_closure_agent39.cpp -o check_local
    ./check_local 2 5 10
    ./check_local 3 6 15

| s | b | matchings inspected per node | nodes | outcome |
|---:|---:|---:|---:|---|
| 2 | 5 | 45 | 401 | UNSAT, complete |
| 3 | 6 | 420 | 326060 | UNSAT, complete |

Minimum-domain histogram for s=2: 0:120, 1:168, 2:108, 3:4, 4:1. For s=3: 0:81504, 1:168971, 2:70104, 3:5052, 4:422, 5:6, 6:1. In both rows the histogram sums to the node count and every branch is exhausted. An additional diagnostic (s,b)=(4,7) reached 1,000,000 nodes with timeout; this is **not** an exclusion or evidence of completeness for that pair.

## Global reduction

Assume a counterexample G, and choose a rainbow five-matching M maximizing the number s of exceptional colors used. Existence of a five-matching follows from the minimum-color-degree rainbow matching theorem already used in the two-unused-factors and exceptional-inclusion arguments (Kostochka--Yancey, minimum color degree nine). Let b be the total number of exceptional colors.

At either exposed vertex each of the b-s unused exceptional colors has a distinct neighbor. A neighbor at the other exposed vertex gives a rainbow perfect matching; a neighbor on an ordinary-color matching edge permits replacing that edge with an exceptional edge and strictly increasing s. Thus these b-s neighbors belong to the 2s exceptional matched vertices, giving s >= ceil(b/3).

If s>=b-2, M leaves (9-b)-(5-s)=4-b+s>=2 unused perfect-matchable colors. The pinned two-unused-factors theorem applies, contradicting the counterexample.

For b=5 this leaves only s=2. For b=6 it leaves s=2 or s=3. In each remaining case let S be the 2s exceptional matched vertices together with the two exposed vertices. Let H be the graph induced on S retaining only exceptional edges; keep the other 5-s ordinary-color matching edges fixed outside S. H contains the initial rainbow s-matching. Any rainbow (s+1)-matching in H, united with the fixed outside edges, would give a rainbow perfect matching in G. For every rainbow s-matching N in H, each of its exposed vertices sees each exceptional color unused by N in G. If any such edge leaves S, replace the fixed ordinary matching edge at its outside endpoint by that edge. Along with N and the other fixed edges this gives a rainbow five-matching with s+1 exceptional colors, contradicting maximality. Thus all these colors occur inside H at each exposed vertex, exactly condition 3 of the local closure lemma.

For b=5,s=2 apply the (2,5) row. For b=6,s=3 apply the (3,6) row. For b=6,s=2 restrict H to any five exceptional colors including those of the initial matching: every surviving rainbow s-matching was present in the original H, and each required unused color still has its incident edge retained. The (2,5) row again applies. The prior proof handles b<=4. This proves the theorem.

For b=7, the same arguments force s>=4 (the (3,6) lemma applies after palette restriction), and s=5 would already give two unused perfect factors. Therefore only s=4 remains in that case, reducible to the local (4,7) closure problem. For b>=8 the two-unused-factors theorem alone cannot apply because there are at most one perfect-matchable classes in total. A new augmentation result is required. No independent review, formal verification, unrestricted solution, or verified-count increment is claimed.
