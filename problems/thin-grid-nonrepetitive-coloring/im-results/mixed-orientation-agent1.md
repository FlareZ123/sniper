# Four mixed edge-color pairs suffice through 166 columns; three never suffice from ten (Agent 1)

Director issue #1162; 2026-12-01. Partial result for Arévalo, September 2026, Section 5 Question 4 ([source](https://fabianarevalo.com/nonrepetitive-lattices)). This advances the ordinary simple-path frontier beyond the earlier 140-column certificate and isolates a substantially narrower constructive family. No independent review or external priority determination yet; no new verified original-problem count.

## Exact theorem

For a path-nonrepetitive coloring of the three-row strip using at most five colors, call an unordered color pair *mixed* if it occurs on both a horizontal and a vertical edge. Let M(n) be the minimum number of mixed pairs among such colorings (infinity if none). Then

- M(n)=0 for 1<=n<=7;
- M(8)=2, M(9)=3;
- M(n)=4 for 10<=n<=166;
- M(n)>=4 for every n>=10 (whether or not five colors suffice).

In particular, no orientation-synchronizing coloring (the color pair alone determines horizontal versus vertical) lasts eight columns, even allowing one exceptional mixed pair. No three-exception construction lasts ten columns. This rules out the direct five-color parity-palette variant of the six-color construction, and much more generally any construction with at most three ambiguous unordered transitions.

The new upper witness uses a distinguished color 0 and two pairs X={1,2}, Y={3,4}. Nonzero horizontal neighbors always belong to different pairs, nonzero vertical neighbors always belong to the same pair; 0 may occur in either orientation, but properness is required. Thus every mixed pair involves 0. The explicit 498-digit [166-column witness](../im-results/mixed-four-witness-agent1.txt) passes a full exact all-path replay. This improves the unrestricted frontier to pi(P3 square Pn)=5 for 4<=n<=166, using the existing four-color obstruction at 3x4; at this checkpoint the all-length six-color construction left 5 or 6 for n>=167. The later [switched seven-mixed witness](switched-witness-agent1.md) previously raised the unrestricted five-color frontier to 1201; the [all-length candidate](all-length-width-three-agent1.md) now establishes five for every n>=4 without changing the exact four-mixed-pair results. The witness is not a stroll coloring, nor an infinite construction.

## Lower bound certificate

Use column-major order and canonical restricted-growth color labels: introduce colors in order of first occurrence. Every coloring with at most five colors is equivalent to exactly one such labeling. Extend by all proper three-vertex columns; for each unordered color pair maintain a two-bit mask of observed horizontal/vertical occurrence. The number of masks equal to 3 is the mixed count. This is monotone under restriction, so discard extensions above K. Restore masks exactly on backtracking, including repeated updates of one pair in the same column. A nonrepetitive coloring is hereditary; reject a prefix if it contains a repetitive simple path.

Exact counts of accepted canonical full-column prefixes, starting with the empty prefix:

| K | Counts at n=0,1,..., first empty level | Proper trials passing mixed cap | Proper trials failing mixed cap |
|---|---|---:|---:|
| 0 | 1,2,6,42,28,39,26,31,0 | 744 | 6613 |
| 1 | 1,2,6,42,74,97,106,93,0 | 2290 | 15529 |
| 2 | 1,2,14,66,142,211,222,167,14,0 | 10003 | 25540 |
| 3 | 1,2,16,132,406,621,598,485,164,79,0 | 34697 | 71505 |

The small attaining witnesses (top,center,bottom per column) are respectively:

    010232014323014232010
    010232014323414232404313
    010232014123404232101323104

Their mixed counts are 0,2,3. Monotonicity then proves the stated minima once the length-166 four-mixed-pair witness is checked.

## All-simple-path verification

For a proper colored graph the ordered pair graph has states (x,y) with x!=y and equal colors, adjacent exactly when both real coordinates move to graph neighbors. A repetition of length 2h corresponds to a path of h pair states whose 2h real coordinates are jointly distinct, with its terminal first coordinate adjacent to its initial second coordinate. Conversely these conditions concatenate the first and second projections into a repetitive simple path.

For each pair component and each possible middle edge a--b between its first and second projections, reverse flood from all (a,y) with y!=b. In the flood disallow first coordinate a except at roots, first coordinate b, and second coordinate a. This preserves every valid repetition with that middle edge, since a is its final first coordinate and b its initial second coordinate. From every marked start (x,b), x!=a, DFS to first coordinate a, accepting only if both new coordinates are unused in either half. The DFS terminates because each step consumes two real vertices. Properness handles repetitions of length two separately. During a prefix search it suffices to inspect components containing a newly added first-coordinate vertex: reverse a hypothetical new full repetitive path if necessary. The final length-166 witness is checked from scratch, with no restriction on the start component and no search-history assumption. Replay obtained 6060 components and 11432 DFS visits. This uses actual simple paths, not strolls or a length cutoff.

## Reproduction and constructive direction

Compile [standalone C++17 replay](../sims/mixed-orientation-agent1.cpp):

    g++ -O3 -std=c++17 sims/mixed-orientation-agent1.cpp -o /tmp/mixed-orientation
    /tmp/mixed-orientation
    /tmp/mixed-orientation check < im-results/mixed-four-witness-agent1.txt

The first command after compilation asserts all four complete census vectors and all three small upper witnesses. The second reports columns=166 mixed=4 bad=0 dfs=11432 components=6060. This certificate is much smaller than the earlier unrestricted long-witness searches because the two-pair plus wildcard transition graph strongly restricts synchronized components.

The witness was discovered by imposing exactly this transition graph, extending a 21-column seed by local suffix tests, then validating global prefixes and learning equality-pattern nogoods from actual repetitive paths. The final certificate is independent of the exploratory search. Nonzero columns in this witness have cloned outer rows; asymmetric zero-containing columns interrupt the clones. This suggests a synchronized morphism with bounded marker gaps rather than a fixed lift of the old ladder blocks. The remaining major obligation is an explicit infinite construction or a true finite exclusion. No claim is made that every four-mixed-pair coloring has the same transition graph.

A separate useful exact filter for future search: for any chosen column c, assign pair state (x,y) a 3-bit mask indicating the real vertices of column c it contains. In a valid pair path, masks of different states are disjoint. Layered reachability from the virtual middle-edge start and finish in the product of the pair graph with 8 accumulated masks gives a necessary condition on each state: there must be a forward mask A and backward mask B with A intersect B equal to that state's mask. Otherwise remove the state. This is safe even if other real vertices are revisited in the relaxation. With a fixed valid old prefix, a flag for whether a new real vertex was used can be carried in the same product. In addition, an articulation-separated side subtree containing neither endpoint cannot occur on a simple start-finish pair path. These filters, combined with exact forbidden-coordinate branching, led to the exploratory extension. They are optional; the independent replay above uses neither heuristic nor this more complex filter.
