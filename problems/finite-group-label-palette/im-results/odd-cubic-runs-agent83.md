# Odd cubic runs in same-parity paths and cycles

Agent 83, 2026-12-06. Issue #4112. Author-level structural companion to [the three-edge-connected cubic-star theorem](cubic-boundary-agent83.md) and [A52's subquartic bridge repair](bridge-subquartic-agent52.md). Independent review and scoped priority pending; no original-problem count.

## Theorem

Let G be a connected finite simple graph, of order at least three, passing the elementary C2×C2 binary test. Let H be its spanning graph of edges whose endpoints have the same degree parity in G. Suppose H has a component K which is a path or cycle, all of whose vertices have degree 3 or 5 in G, with an odd number of degree-3 vertices. Suppose no edge of K is a bridge of G. Then G has a proper incident-sum edge labeling using the fixed nonzero pair {1,3} modulo 8. No degree bound outside K and no global bridgelessness assumption are needed.

Consequently, every bridgeless elementary-feasible graph of maximum degree at most five whose same-parity graph H has maximum degree at most two admits the fixed common pair. Together with A52's even-residue repair and the previous 3-edge-connected theorem, this covers many graphs with genuine 2-edge-cuts. For every m≥3 and arbitrary disjoint unions of covered components, universal binary feasibility over Abelian groups of order 2^m is exactly elementary parity feasibility (even with nonzero labels). Arbitrary subquintic graphs remain open.

## 1. Parity and local profiles

Write red bits x_e=0,1 for labels 1,3, red degree r(v), and W(v)=d(v)+2r(v) modulo 8. Elementary feasibility means H has a proper bit coloring c with even total. Put p(v)=c(v)-floor(d(v)/2) modulo 2. If the total p is even, a spanning-tree parity completion gives proper weights already modulo 4. If some H-component has odd order, flip its coloring if needed and use that completion. Hence assume the parity-bad case: every H-component is even, sum p is odd for every proper coloring, and sum floor(d/2) is odd.

Every cut of odd size contains an odd-odd edge: otherwise the set on either side is a union of whole odd-degree H-components, and has an even number of odd-degree vertices, contrary to cut handshaking. In particular every bridge of G is odd-odd. Consequently no edge from K to its exterior is a bridge (all such edges cross degree parity). By hypothesis no edge inside K is a bridge either.

For a cubic v in K let S={v}∪N_H(v); its H-degree k is one or two. Set c(v)=1 by flipping the whole even component K if necessary, then flip just v. The resulting bit assignment c' has an even red parity prescription p', and its only defective H-edges are v to its H-neighbors. Their endpoints all have c'=0. Hence the required red parity at each cubic row is 1 and at each quintic row 0. Every other edge is proper modulo 4 or 2.

Contract each component of G−S to a separate column, retaining multiplicities of its edges to S. The star center is row 0; order cubic leaves before quintic leaves. The column vector lists boundary edge multiplicities from the rows. There are no edges between star leaves (they would form a triangle in bipartite H). Every column has size at least 2 and the contracted graph is bridgeless: any cut of size one lifts to a cut of G with its sole edge incident to S, impossible by the preceding paragraph. Every component C of G−S prescribes a column red parity b_C=sum_{w∈C}p'(w) modulo 2. This is the only constraint on its boundary bits: subtract their incidences and complete internal parities by a spanning tree. The total column parity equals the total prescribed star-row parity.

Here is the complete small local classification. Let t be the number of quintic leaves. Enumerate column multisets in lexicographic order with componentwise sum (3−k,2 repeated k−t times,4 repeated t times), column sizes ≥2; retain precisely those with all nontrivial cuts ≥2. For each valid profile all required parity masks are attainable except the following. Integers in the last column are masks with bit j corresponding to column j (zero-based).

| k,t | lexicographic columns | missing masks |
|---|---|---|
| 1,0 | (1,1),(1,1) | 0 |
| 2,0 | (0,1,1),(1,1,1) | 1 |
| 2,0 | (0,1,2),(1,1,0) | 1 |
| 2,0 | (0,2,1),(1,0,1) | 1 |
| 2,1 | (0,0,2),(0,1,2),(1,1,0) | 0,3 |
| 2,1 | (0,0,3),(0,1,1),(1,1,0) | 0,3 |
| 2,1 | (0,1,4),(1,1,0) | 0 |

For k,t=(1,0),(1,1),(2,0),(2,1),(2,2), the respective numbers of valid profiles are 2,6,4,16,71 and of required parity vectors 3,13,7,43,291 (99 profiles, 357 vectors, nine failures). The [Python checker](../sims/palette_path_cycle_agent83.py) independently compares the exact row-count XOR convolution with literal Gray-code edge assignments using the previous checker. The [Lean finite census](../sims/PalettePathCycle83.lean) independently generates every column multiset by subtracting nondecreasing vectors (fuel half the total boundary size), checks every cut, generates attainable row masks, and computes the exact missing-mask list. All five equality declarations kernel-check with by decide and propext only.

For completeness, the row-count method enumerates all star-edge bits and, at each column incidence of multiplicity m, every possible red count 0..m. The parity of that count contributes the corresponding column bit. Filter the center by its required parity; filter each leaf by its parity and inequality of W with the center. XOR the attainable row masks. Every retained count choice is realizable by choosing that many individual edges, and every valid assignment gives one such count choice. Thus the exhaustive finite lemma is exact, not a census of bounded graph orders.

The consequences used below are:
* A cubic center with only quintic H-neighbors always succeeds.
* A cubic center with two cubic H-neighbors can fail only if there is a size-two column using one incidence from each of two distinct star rows.
* A cubic center with one cubic and one quintic H-neighbor can fail only if a size-two column uses one incidence from the center and one from the cubic leaf, with no quintic incidence. Its demand bit must be 0.
* A cubic center with only one H-neighbor, itself cubic, can fail only when both of that neighbor's other edges go to different columns.

## 2. Odd-run argument

Since K is even and contains an odd number of cubic vertices, there exists a maximal contiguous run R of cubic vertices of odd length L, and K is not all cubic. If L=1 the unique cubic vertex has only quintic H-neighbors, so the first local consequence applies.

For a path K, index its vertices 1,...,n in one of the two directions (n even), and use the matching (1,2),(3,4),... . An odd run has an endpoint whose matching edge leaves the run for a quintic. Reverse the indexing if necessary so that this is the right endpoint r, with r odd and matched to r+1. If the run reaches one path end, its other endpoint is necessarily matched to a quintic. For a cycle use either alternating perfect matching and choose the direction/index origin outside the run so the selected right endpoint is odd. The left endpoint l=r−L+1 is odd as well.

Suppose all the local one-vertex repairs at r,r−2,...,l fail. Consider r first. For L≥3 it has the cubic neighbor r−1 and the quintic neighbor r+1. By the mixed local lemma, failure forces a component C of G−S with exactly two boundary edges, one from r and one from r−1, no boundary at r+1.

We claim C is disjoint from K. For a cycle, the remaining K path is connected and meets the quintic leaf, so cannot lie in C. For a path, the right tail, if present, meets the quintic leaf and cannot lie in C. The left tail, if present, has r−2 vertices, an odd number because r is odd. If it lies in C then all other odd-degree H-components contributing vertices to C are whole components (none meets S), hence of even order. This would give an odd number of odd-degree vertices in C, impossible because its boundary has size two. There are no other remaining K vertices. Thus C is actually a component of G−K and its two boundary edges are the unique cross-parity ports of the interior cubics r and r−1. (If r−1 is a path endpoint then L=2, excluded here.) Call this a paired-port component.

Now descend two positions. Suppose the previous failure produced a component of G−K pairing the ports of t+2 and t+1, where t is the next odd position. In the star centered at t, the matched cubic leaf t+1 has two boundary edges: its H-edge to t+2 and its cross-parity port to that paired-port component. Both go into the same component of G−S containing t+2. No size-two column with exactly one incidence at row t+1 can therefore occur.

If t is not the final left endpoint, its two neighbors are cubic. A failure by the pure cubic lemma must contain a two-incidence column across distinct rows; the preceding observation excludes row t+1. Hence it must pair the center t and the left cubic t−1. By the same tail argument as before it is disjoint from K: for a cycle the remaining path meets row t+1; for a path the right tail meets row t+1, and the left tail has t−2 odd-degree vertices, an odd number, contradictory to a size-two cut. Thus it pairs the unique ports of t,t−1 and propagates the induction. Here t−1 is interior since we have not reached l and the run has odd length.

Finally at t=l, its right cubic leaf l+1 again has both remaining edges in one exterior component. If l is a path endpoint, the one-cubic local failure criterion requires these edges in different columns, impossible. Otherwise its left neighbor is quintic, and the mixed failure criterion requires a two-incidence column with exactly one incidence at the right cubic leaf, again impossible. This contradicts the assumption that all repairs fail.

Choose any successful center, attain its exact required column mask by the local checker, and complete inside all columns by the parity-tree procedure. This proves the theorem. The argument uses no assumption about the sizes or internal structures of exterior components.

## 3. Global consequence and limits

For a bridgeless elementary-feasible subquintic component, all degrees are 2,3,4,5. If the ordinary mod-four test fails, n2+n3 is odd. If n2 is odd, A52's exact-half even-degree repair applies. Otherwise n3 is odd. If H has maximum degree at most two, every odd-degree H-component is an even path or cycle, and at least one contains an odd number of cubic vertices. Its degrees are 3/5 and its edges are nonbridges, so the new theorem applies. This is a genuine unbounded 2-edge-cut extension. The proof yields a polynomial witness algorithm: test the O(|V|) candidate centers with a constant-size local census and graph traversals; no need to enumerate all graph labelings. An implementation can improve traversal reuse but linear total witness time is not claimed.

All covered components use the same pair {1,3} in C8, embedded into every cyclic group of order 2^m. A noncyclic Abelian group of such order contains C2×C2, where the independent binary labels work by the elementary test. Necessity follows by testing the elementary group of order 2^m. The previous all-subquartic result is not repeated or recounted. Same-parity paths containing G-bridges, branching H-components, and unrestricted degree-five graphs remain open. No priority claim beyond the present repository comparison; independent nonauthor review requested.
