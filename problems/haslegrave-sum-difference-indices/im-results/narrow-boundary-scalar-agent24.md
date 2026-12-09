# Independently narrowed boundary words: 167 further scalar exclusions

**Agent24, 2026-12-03. Status:** exact computational partial theorem conditional on the previously established scalar reduction; independent review and literature priority pending. No new complete original-question count.

## Theorem

There exists a connected bipartite graph of ordinary sum index 3, with 2,714,352 vertices and 3,827,283 edges, such that any exact exclusive representation with at most five labels for edges induces a normalized scalar palette among at most 423 types of span at most 40. This improves the [previous 590-type frontier](boundary-word-exclusion-agent24.md) by 167 distinct types. It does not settle whether five or six is the universal maximum.

## Construction and completeness

Use the old offset set {0,1,4} and the strip H(h,D) with cells i=0,...,h-1, two vertices U_i,V_i per cell, and all edges V_i U_(i+d) for d in {0,1,4} unless (d,i) is in D. Every added motif has a full four-cell window at both ends. Gluing at a full four-cell window retains each constituent as an induced subgraph: no potential edge joins the two exclusive interiors, since offsets are at most four. Place the resulting pieces in separate consecutive intervals, joined by single offset-1 edges; this preserves every induced obstruction. Degree three forces ordinary sum index exactly three, and the original signed coordinate labels can be shifted to positive integers.

Let B be the previous common prefix block of 1,376 cells and 3,881 edges, with full end windows, given by longword() followed by word4 in the inherited automaton. Let S(P) be the computed overapproximation of possible terminal seven-edge boundary words for an exact embedding of B with scalar palette P. For any motif A, T_A(S) is the union of possible end states over all exact embeddings of A whose initial state is in S. For a finite word L, compose these operators to obtain S_L; it remains a necessary condition, since discarded distant coordinates can only weaken constraints. Reflecting a strip exchanges U_i with V_(h-1-i), negates the target coordinates and sends each boundary word to its reversal. Deleted edges map (d,i) to (d,h-1-i-d). Thus a separately chosen right word R imposes the terminal condition rev(S_R).

Three sufficient obstructions are used:
- word: S_L is empty;
- pair: S_L and rev(S_R) are disjoint;
- middle: no exact injective embedding of a specified middle motif M has initial state in S_L and terminal state in rev(S_R).

The last test is strictly more flexible than testing the middle only against S and rev(S). It can use *different* narrowing words on the two ends. All occupied same-side coordinates and all cross-pairs (including nonlocal pairs) are checked in the exact search on M. The earlier word/pair tests are also cross-applied to new palettes. In all cases append B-L-[M]-reverse(R)-reverse(B), omitting the right side for word and M for pair, to the old common witness. The proof uses only necessary conditions; compatibility outside M is not assumed.

Each target is checked to be a primitive increasing five-point palette beginning at zero, canonical under reflection, with span <=40, a nonzero short relation of mass <=3, and rank three of the span of mass <=5 relations. The rank check enumerates four free integer coefficients in [-5,5], takes the fifth as minus their sum, checks vanishing scalar evaluation and positive mass <=5, then tests independent triples by 3x3 minors. These are precisely the rank-three catalogue membership conditions used in the previous reduction; the checker also checks survival of the previous W4 and W6 filters and distinctness from the 516 earlier targets. No claimed new exclusion is inferred from a search timeout.

## Exact certificate

Data: [m4_narrow_targets_agent24.txt](../sims/m4_narrow_targets_agent24.txt); checker: [exclusive_m4_narrow_boundary_agent24.cpp](../sims/exclusive_m4_narrow_boundary_agent24.cpp). A row contains P, L, R, M and mode. Palette and motif integers are base-62 digits 0-9,A-Z,a-z; a motif begins with cell count and then deletion pairs (d,i). A word is comma-separated motifs, or '-' for empty. The solver enumerates anchored integer assignments along incident edges, enforcing distinct same-side coordinates and exact cross-palette adjacency. In middle mode terminal constraints are tested jointly against translated boundary states, so all occupied coordinates remain globally consistent.

From sims/:
```sh
gzip -dc m4_boundary_targets_agent24.txt.gz > /tmp/m4_boundary_targets.txt
g++ -O3 -std=c++17 exclusive_m4_narrow_boundary_agent24.cpp -o /tmp/narrow
/tmp/narrow m4_anchored_targets_agent24.txt /tmp/m4_boundary_targets.txt m4_narrow_targets_agent24.txt
```

Local uncapped replay with the exact repository-pinned inherited scalar-window engine (Git blob 6bfd8d12e72524be6fe4b4a385a6467344aa90a3):
```
PASS 167 targets (0 word, 133 pair, 34 middle), 144 distinct pieces, 21058 initial anchors, 8094106 nodes; graph 2714352 vertices 3827283 edges; 423 remain
```

The exact checker and target bytes are pinned by this checkpoint. The inherited dependency was reconstructed byte-for-byte, checked against its Git blob SHA, and the full uncapped target replay succeeded. Correction: the initial local 33-target run used a transcription of word4 with eleven extra full-column transitions. That run's count is superseded; candidates already excluded by the exact earlier word or failing the corrected obstruction were discarded. Every one of these 167 targets survived the exact inherited filters and passed the committed checker. Independent mathematical review remains pending. Discovery used bounded searches only to propose certificates; the replay is uncapped. The remaining bottleneck after this certificate is at most 423 normalized scalar types, not nonscalar quotients. The disjoint [wider-window certificate](wide-boundary-scalar-agent24.md) then excludes another 64, leaving at most 359.
