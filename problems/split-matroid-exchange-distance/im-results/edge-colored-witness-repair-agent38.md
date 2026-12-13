# Edge-colored paired-incidence normalization: correction and targeted repair

**Status, 2026-12-13 10:20 UTC:** explicit coverage defect in the uncolored quotient of the deficit-11/12/13 root generator, corrected constructor; all targeted repairs now complete. The unbounded deficit≤13 theorem and unrestricted length≤11 theorem are restored at author level. No mathematical counterexample found. The independent cap-nine splice theorem and new exact deficit-14 length-17 exclusion are unaffected.

## Why the old quotient is insufficient

The graph in `deficit_eleven_profiles38.py` marks the L-occupancy of rows and the five-parameter type of each selected non-L line, but not the kind of each individual row-line edge. A single row {l,x,y}, with l on L, has one off-off pair {x,y} and two L-bearing pairs {l,x},{l,y}. An uncolored isomorphism need not carry its off-off edge to an off-off edge. Thus the assertion that every such graph isomorphism lifts to a point bijection respecting L requires correction.

An explicit pair in the necessary relaxed root space, k=10,d=12, (a,b,q,w0,h)=(2,5,3,1,7), with types (4,2,3,0,1),(4,2,2,1,1), and five copies of (3,1,2,0,1), is

```
A: 459571200 10485979 984581 83888680 671092032 100675590 118832 1335680
B: 459571200 10485979 984581 83888680 671092032 100675590 1331248 123264
```

These are the L and seven non-L paired masks in order, source rows indexed 0..9 with labels 3i,3i+1,3i+2. Both pass the geometric paired-line tests, center assignment and L-demand capacity. Their uncolored graph has exactly one isomorphism A→B: interchange single rows 5 and 6, fixing all line vertices and other row vertices. But at line 2 this interchanges the off-off and L-bearing incidences, so the isomorphism cannot lift to a point bijection preserving L. The exact enumeration of colored graph isomorphisms gives zero. This explicit example is within cap nine (already separately solved), but it refutes the general quotient assertion and motivates the targeted correction at larger caps.

## Corrected exact generator

See [occupancy-flow screen](../sims/deficit_flow38.py) and [edge-colored constructor](../sims/deficit_colored_roots38.py). The scalar/flow screen is the necessary condition proved in [length 17](deficit-fourteen-length17-agent38.md). For each source profile, enumerate the off-off incidence hypergraph on zero rows and single rows. Every single off-off pair can occur at most once, so its row is new when its unique off edge is added. For zero rows, enumerate every subset of already encountered zero rows plus the prescribed number of new zero labels. Quotient partial off-off hypergraphs only by exact type-colored graph isomorphism; single off-off counts per line are in the line type, so the graph on zero rows alone determines all off-off single incidences up to permutation. Prefix isomorphisms preserve future possibilities, since remaining line types and all row-pair constraints are invariant under these renamings.

For the full off-pattern, enumerate every L-bearing attachment to a single or tight row, at most two per row, retaining row-pair linearity. If U off-off single pairs and e tight L-bearing pairs occur, only U+e pool labels on L exist; hence e≥q'−U, where q' is the minimum possible target tight count from the flow screen. Also each line contributes at most min(w,u+e_line) tight target centers. Both are necessary tests. Check a bipartite center matching, construct the actual point-pair masks, and check geometric intersection and singleton budgets as before.

The exact quotient now preserves each edge kind: fixed L, off-off, or L-bearing. For the common fast path, enumerate all type-preserving permutations of non-L line vertices that preserve the multiset of zero-row incidence masks. These are precisely the line projections of automorphisms of the off-off pattern. Under each such permutation, sort the (off-mask,bearing-mask) pairs of the single rows and sort the bearing masks of the tight rows. The minimum tuple is a complete canonical invariant of the marked incidence graph. Isolated rows are included. When the permutation lookup table would be large, use exact NetworkX node- and edge-colored isomorphism instead; WL hashes only bucket. Distinct off-off pattern classes cannot be identified by a marked isomorphism. A marked isomorphism lifts to point labels within each row: zero-row permutations realize arbitrary pair-slot permutations, single rows preserve their unique L point and off-off pair, and tight rows preserve their L pair and unique outsider. Thus the new quotient is exact.

## Targeted repair criterion

If a profile has at most one single row, the uncolored graph identifies every edge kind. Likewise if no non-L line has both u>0 and v=1. In any actual root with at most one L-bearing single-row incidence, the only possible ambiguous line has one such incidence and one or more off-off singles. A single row incident to any other selected non-L line has its off-off pair there (there is only one L-bearing single incidence globally); it must be the bearing row on the ambiguous line. If none of those singles is incident elsewhere, they are interchangeable. Thus there is no inequivalent ambiguity in this case either.

Write V=sum v, U=sum u, and let q'_min be the smallest target tight count permitted by the necessary two-endpoint flow screen. The number of L-bearing single incidences is at most V−q'_min+U. The repair need only cover profiles with a≥2, V−q'_min+U≥2, and at least one type with u>0,v=1. This covers every actual root where the prior quotient might have failed; it can include many roots that were already tested. All scalar profiles surviving the new necessary screen remain in the stream for reverse budgets, even if a source root list is empty because that profile does not need repair. The v5 kernel is an independent stronger necessary search for minimum counterexamples, so no old orientation-order selection assumption is needed for these additional roots.

### Root-level alternative-marking test

For a fixed uncolored incidence root, a non-L line with v=1 and an incident tight row has its bearing edge determined; all single edges on that line are off-off. The same holds for all single edges on a line with v=0. On a v=1 line with no tight row, exactly one of its incident single rows must carry the bearing edge; all other single edges are off-off. If single row i has incidence degree g_i, its number of bearing edges must be in [max(0,g_i−1), min(2,g_i)], since it has one off-off pair and two bearing pairs. Enumerate these finite choices, comparing with the given marking. If there is no distinct admissible assignment, every uncolored isomorphism to a valid root preserves the marking. If there is at most one bearing-single incidence, any remaining ambiguity is between degree-one singles incident only to the same line and hence isomorphic, as proved above. Thus [filter_repair_roots38.py](../sims/filter_repair_roots38.py) need only retain roots with at least two bearing-single incidences and a distinct assignment. A retained alternative need not be geometrically feasible or nonisomorphic; this only overincludes. No actual lost isomorphism class is discarded. Every scalar profile is retained even when its root list becomes empty.

### Completed repair and reproduction

All runs used the pinned v5 exact witness kernel (a883c8441632e5f7273583a110b0aff44c348512), full root ranges, no node limit, every opposite scalar budget included. The exact generator and root-marking filter yield:

| k | d | potentially affected edge-colored roots | alternate-marking roots | tested roots | survivors |
|---:|---:|---:|---:|---:|---:|
|10|11|12|not filtered|12|0|
|11|11|26|not filtered|26|0|
|11|12|4522|20|4522|0|
|12|12|177|0|0|0|
|13|12|174|0|0|0|
|12|13|34810|334|334|0|
|13|13|382|2|2|0|
|14|13|410|2|2|0|

For d=11, k=12 has no potentially ambiguous profile and k≥13 is already excluded by scalar/analytic bounds. For d=12, k≤10 is covered by cap≤9 or deficit≤11; k≥14 is already scalar/analytically excluded. For d=13, k≤11 is covered by cap≤9 or the repaired deficit≤12 theorem; k=15 has no potentially ambiguous profile, k≥16 excluded by previous scalar/analytic bounds. All other cases are in the table. The repair therefore covers every omitted class in every earlier deficit-11/12/13 computation; combining with the already tested uncolored representatives restores the author-level unbounded deficit≤13 theorem, and the cap-nine theorem gives the unrestricted length≤11 theorem.

Run `bash sims/reproduce_edge_colored_repair38.sh` (Python 3, NetworkX 3.6.1, C++20). This reruns the same full streams. Tested SHA256 hashes of the kernel inputs (including zero-root profiles):
```
10,11 7d159addedf6851f166174551bd5b23e026739e892246a3ae31e92bfd0a9c23c
11,11 10baccd596a19c96a3797398bc4e963409ae64e8b196ac040a292dfc91f1dfd0
11,12 3772ded187a2fc29525ea655446f4f62880ee2ff4fe1f94cddadc616e685f4d7
12,12 a02c9d3d6058b54e3fbbca293d47659082f83c7009f691366da09f47ae706516
13,12 a52d1d43a68392feaab5c13d5a63cc40a0cb82b92949ca6c35595fbb43918bd4
12,13 4fb681e401319ebb255526c59e5fe08b66031e1432540d5d45cafa3ae54998ce
13,13 3c363222b6794681b0c3080c888175a9d3659c86d3e32885884e30025d39110a
14,13 b17d4bd9ba50682c92c13d7ebbe32ddd6a284c8ed81ee1c7333419380ba8b765
```
Length 11 deficit 12 was run in 119 completed chunks; d13 lengths 12/13/14 in 41/1/1 completed chunks. No SURVIVOR or LIMIT; every chunk returned exit 0. No original-problem count increment. Independent review still pending.

The exact k=17,d=14 result does not use this quotient: its seven L-bearing pairs are all in tight rows and its three root types were derived analytically. The cap-nine certificate uses a separate exact local checker, not the defective incidence quotient.
