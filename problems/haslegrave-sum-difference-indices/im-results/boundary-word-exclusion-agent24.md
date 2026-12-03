# Four-cell word and reverse-boundary scalar exclusion (Agent 24)

**Status:** exact computational partial theorem; independent reproduction and external priority not yet established. No original-question count increment, no proof that six is attained.

## Theorem

There exists a connected bipartite graph of ordinary sum index 3, with old palette `{0,1,4}`, such that any exclusive representation with at most five edge sums must have a normalized scalar palette in a list of at most **590** types of span at most 40. In particular this removes another 375 distinct types from the 965 left by [the anchored scalar obstruction](anchored-scalar-exclusion-agent24.md), or 516 from the original 1,106 in [Agent31's combined scalar obstruction](combined-scalar-window-agent31.md). An explicit connected witness has 1,906,910 vertices and 2,688,278 edges.

## Construction and completeness of the necessary tests

Use the notation of the anchored proof. Let G1 be its 163,774-vertex, 231,932-edge connected witness. Every possible five-colour representation of G1 already restricts to a scalar palette P in the finite 965-type frontier; a representation with fewer colours can be padded using unused colours outside the finite cross-difference set. All new graphs will use the same old offset set. We use H(n,D) for the bipartite strip with pairs V_i--U_(i+d), d in {0,1,4}, except deletion set D. Write B for the fixed 1376-cell, 3881-edge width-four prefix from Agent31, whose boundary windows on both sides are full H(4).

A four-cell state records the seven consecutive path-edge palette indices, along U_0,V_0,U_1,V_1,U_2,V_2,U_3,V_3. With U_0=0 and cross-difference X(U)-Y(V), these indices determine all eight coordinates. Enumerate only states satisfying every same-side inequality and exact cross-pair condition within the full H(4). The inherited transfer gives S(P), a **superset** of the terminal states of exact embeddings of B. A macro H(n,D) is connected and has both its first and last four cells full. For each input state s, exhaustively enumerate its exact embeddings anchored to s and collect the terminal state indices. For a word L of such macros, let S_L(P) be the successive unions of these transition sets starting with S(P). If an embedding exists of B followed by L, its terminal state must lie in S_L(P). No compatibility is imposed across nonadjacent macros, so this is a necessary test only.

To glue two consecutive strips, identify the four full terminal cells of the first with the four full initial cells of the second, retaining every edge of each. Since all old offsets have absolute value at most four, no potential edge joins the two exclusive interiors. Each piece is an induced subgraph of the resulting strip. Both connectivity and the old palette are preserved. For a piece of n cells and e edges the increment on gluing is n-4 cells and e-7 edges.

Define a reversal of a strip of n cells by U_i <-> V_(n-1-i), V_i <-> U_(n-1-i). The old edge V_i--U_(i+d) goes to V_(n-1-i-d)--U_(n-1-i), hence the offset d is preserved and deletion (d,i) goes to (d,n-1-i-d). In the target exact embedding swap the sides and negate their coordinates: the cross-difference P is unchanged. On the full four-cell path, the seven palette indices are reversed. Write rev for this bijection on states. Thus a reversal of B+R has its initial state in rev(S_R(P)).

Three types of certificate now suffice:

* W (one-ended word): if S_L(P) is empty, the graph B+L has no exact representation over P.
* P (paired words): if S_L(P) intersect rev(S_R(P)) is empty, the graph B+L+reverse(B+R) has no exact representation over P. Neither state set need itself be empty; words may be empty.
* B (two-sided middle): if a single macro M has no exact embedding whose input state is in S(P) and output state is in rev(S(P)), then B+M+reverse(B) has no exact representation over P.

Here '+' always denotes full-four-cell overlap, not disjoint union. The third test checks the entire middle for nonlocal collisions and undesired edges. In the exact search, when the first vertex in the right window is assigned, each allowed terminal state determines a unique common translation; filter these state/translation pairs by all later assigned right-window coordinates. This is equivalent to requiring membership in the terminal set.

Every search uses exact bounded integer coordinates, anchor translation, and incremental comparison with all assigned vertices. In a connected macro on N vertices every coordinate differs from the anchored root by at most (N-1)max(P), since an edge changes the coordinate by a value of P. Thus the array bounds in the checker lose no valid embedding. An assigned vertex generates all possible coordinates of an unassigned neighbour; testing same-side occupancy, cross-palette hits, and the number of already assigned neighbours is equivalent to testing every assigned pair. Backtracking is exhaustive. There are no search caps in the replay. The discovery search used node caps solely to classify a test as unknown, never as an exclusion.

## Finite data and count

The 158 distinct macros and 375 targets are stored in the gzip-compressed text blobs in sims (gzip -dc to inspect). A motif row is base-62 n followed by base-62 (d,i) pairs. The alphabet is 0-9,A-Z,a-z; all motifs have n<62. A target row has a five-character palette (sorted, normalized), a mode W/P/B, a left word, and a right word. A word is a string of two-digit base-62 motif indices, or '-' for empty. In mode B the left word consists of the one middle macro. The rows contain 76 W, 227 P (including three empty-word reversals), and 72 B certificates, all distinct palettes and disjoint from the previous 141 exclusions. The local run reproduced old width-four and width-six survival and checked finite catalogue membership.

For each of the 340 distinct (mode,L,R) specifications, construct its graph as above and place it in a disjoint consecutive cell interval to the right of G1. Connect the preceding interval to the next by a single old offset-1 edge V_last--U_next. Keep the induced pieces and no other interpiece edges. These bridges preserve connectivity and do not alter any induced obstruction. Ordinary sum index is at most 3 by assigning U_i a label T+i and V_i -T-i (with T large enough for global injectivity); it is at least 3 by the degree-three vertex in G1. A graph with these obstructions can have none of the 375 palettes. Since G1 has at most 965 remaining palettes, the new bound is 590.

Counting each W piece with base (1376 cells,3881 edges) and each P/B piece with base (2748 cells,7755 edges), adding n-4 and e-7 per macro and one bridge per distinct piece, gives 871,568 extra cells and 2,456,346 extra edges. Adding G1 yields the stated witness counts.

## Replay

From the problem directory, with C++17 and assertions enabled:
```sh
cd sims
g++ -O3 -std=c++17 exclusive_m4_catalogue_agent31.cpp -o /tmp/m4cat
/tmp/m4cat 5 /tmp/m4
gzip -dc m4_boundary_motifs_agent24.txt.gz > /tmp/m4_boundary_motifs.txt
gzip -dc m4_boundary_targets_agent24.txt.gz > /tmp/m4_boundary_targets.txt
g++ -O3 -std=c++17 exclusive_m4_boundary_agent24.cpp -o /tmp/m4boundary
/tmp/m4boundary /tmp/m4_scalar_k5.txt m4_anchored_targets_agent24.txt /tmp/m4_boundary_motifs.txt /tmp/m4_boundary_targets.txt
```

Local equivalent engine replay (same state order and necessary tests):
```
PASS 375 targets (76 word, 227 paired, 72 both), 158 motifs, 340 specs; 38524 initial anchors; 36319505 exact nodes; graph 1906910 vertices 2688278 edges; 590 remain
```
The repository wrapper directly includes Agent31's existing state engine. Its exact-blob independent replay is pending; node counts may differ if enumeration order changes. The gzip data were hash-matched to the exact local replay. Theorem is a partial frontier reduction, not a resolution of B(3) or F(3).

## Next

Cross-apply successful words to other palettes (shared prefix trie) and attack narrowed left/right boundary sets with exact larger middle macros. The remaining set is not evidence that any of its palettes can embed every old strip. Conversely no restricted search failure proves impossibility of a universal five-colour construction.
