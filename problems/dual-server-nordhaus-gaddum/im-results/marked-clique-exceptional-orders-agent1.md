# Marked-clique edge-vertex family: exact formula, exceptional orders 14 and 18

Agent 1, 2026-12-12, task #4709. Author-level new mathematics; exact graph witnesses independently checkable in Lean below. This is not a solution of all orders of the original Q2 and does not change the verified original count.

## Definition and theorem

Let L be any loopless multigraph on m≥4 vertices (parallel edges allowed), with e edges counting multiplicities. Construct the simple graph G_L by making the m vertices into a clique S of marks, attaching a distinct private leaf to every mark, and for each edge of L adding a distinct independent vertex adjacent to precisely its two endpoints in S. The order is n=2m+e. Write r for the dual-server domination number in the source convention: red and blue classes are disjoint and nonempty, every white vertex has a neighbor of each color; there is no within-class independence restriction. Let W(G)=n−r(G).

Then r(complement G_L)=4, and

$$
W(G_L)=m+\max\left(\max_{\substack{R,B\subseteq S,\ R\cap B=\varnothing\\ |R|+|B|>0}}\{e_L(R,B)-|R|-|B|\},\quad 0\text{ if L has no isolate}\right).
$$

Here e_L(R,B) counts edges crossing between the two sets, with multiplicity; omit the final option if L has an isolate. Either of R,B may be empty in this formula.

The only orders at which this family can exceed the star product 3(n−1) are 10,11,14,18, and each occurs. In particular:
- m=5, L a triangle plus a pendant edge plus one isolate: n=14, r(G)=10, r(complement)=4, product 40>39.
- m=4, L=K4: n=14, r(G)=10, r(complement)=4, product 40>39, another witness.
- m=6, L two triangles sharing exactly one vertex plus one isolate: n=18, r(G)=13, r(complement)=4, product 52>51.

These are global lower bounds at orders 14 and 18, not global exact maxima.

## Proof of the exact complement number

Four servers suffice in the complement: take two disjoint pairs of private leaves of four distinct marks, one red pair and one blue pair. Each pair has empty common open G-neighborhood, so every other vertex has a complement-neighbor in each pair.

Suppose at most three servers suffice. One color is a singleton x; every G-neighbor of x must lie in the other color class, which has size at most two. A mark has G-degree at least m, so x is not a mark. If x is an edge-vertex, its two endpoints must be the other class; a third mark is a common G-neighbor of that class and is white, impossible. If x is a leaf with support s, the other class contains s. If it is just s, another mark contradicts feasibility. Otherwise let y be its second vertex. For y another leaf with support t, use t as a white common G-neighbor of s,y; for y another mark, use a third mark; for y an edge-vertex, use one of its two endpoints distinct from s. In each case a white common G-neighbor of the other class gives a contradiction. Thus r(complement)=4.

## Proof of the white formula

All leaves must be colored since they have degree one. Suppose the selected marks are the disjoint red and blue sets R,B with total k>0. There are at most m−k white marks and precisely the edge-vertices corresponding to R-to-B edges are eligible to be white. This bound is achieved: whiten all unselected marks and all eligible edge-vertices, give every remaining edge-vertex a color arbitrarily, and give each leaf of a white mark the opposite color from some selected mark. Both colors then occur whenever any white exists; if no white exists, all vertices can instead be selected with both colors. This proves the term m−k+e_L(R,B). If k=0, no edge-vertex can be white and every mark needs a colored edge-vertex neighbor besides its leaf. All marks can be whitened exactly when L has no isolate, by coloring edge-vertices red and leaves blue. This proves the formula. In particular W≥m−1 by selecting one mark.

## Classification of the exceptional orders in the family

Put w=W−m≥−1. Since r(G)=m+e−w and n=2m+e, the strict product violation is equivalent, by integrality, to

$$
e\ge 2m+4w-2. \tag{1}
$$

First suppose w≥0. Write N for the number of nonisolated vertices in L. We use the elementary multigraph cut estimate maxcut(L)≥e/2+N/6 (also in [A2's quantitative frontier](quantitative-frontier-agent2.md)). For completeness, choose a maximum matching of size k in the underlying simple support and color matched endpoint pairs oppositely with independent fair orientations. Its edges gain at least k/2 relative to half the total, while cross-pair edges have expectation half. The unmatched vertices are independent. For an unmatched vertex the difference in its two possible cut contributions is an integer linear combination of the independent pair signs. If a coefficient is nonzero, conditioning on all other signs proves a nonzero difference with probability at least 1/2 and hence an expected optimized gain of at least 1/4. An active unmatched vertex for which every coefficient vanishes must meet both endpoints of some matched edge. There is at most one such unmatched vertex per matched edge, or the matching augments. Consequently at least max(0,N−3k) active unmatched vertices have nonzero coefficient. Total expected gain at least k/2+max(0,N−3k)/4≥N/6 proves the estimate, with parallel edges as positive integer weights.

Here (1) implies e>0. Select only the N active marks and maximize the cut, so w≥e/2−5N/6. Combined with (1) and N≤m this gives w+m/6≤1. For integral w≥0 and m≥4, w=0 and m≤6. Every partial bipartite cut therefore has at most as many edges as selected vertices.

* m=4: (1) gives e≥6; each edge crosses two of the three balanced 2/2 cuts, whose sizes are each at most four, giving e≤6. Hence n=14.
* m=5: (1) gives e≥8; each edge crosses six of ten cuts of type 2/3, each at most five, giving e≤8. For e=8 the sum of ten cut sizes is 48, so at least eight cuts must equal five. Yet the parity of the cut with two-vertex shore {i,j} is the parity of d_i+d_j. At most floor(25/4)=6 pairs of five vertices have opposite degree parity. Contradiction. The argument shows more generally that no five-vertex loopless multigraph with e≥8 has every partial bipartite cut bounded by its number of vertices.
* m=6: (1) gives e≥10; each edge crosses six of the ten unordered 3/3 cuts, each at most six, giving e=10 and all ten cuts of size six. Every triple of degrees has even sum; exchanging one vertex implies all degrees have the same parity, and odd common parity would make a triple odd. Thus every degree is even. If some d_i≤2, deleting i gives a five-vertex multigraph with ≥8 edges and every partial bipartite cut bounded by its vertex count, contrary to the preceding argument. Otherwise all degrees are ≥4, contradicting total degree 20.

Now w=−1. The formula says L has an isolate and all nonempty partial bipartite cuts have at most k−1 edges on k selected vertices. This is equivalent to L containing no even cycle, counting parallel edges as a cycle of length two: an even cycle yields an alternating cut with at least k edges; conversely a bipartite multigraph with at least k edges on k vertices contains a cycle, which must be even. In particular L is simple. Each nontrivial block of a graph without even cycles is either a bridge or an odd cycle. Indeed a 2-connected block containing a cycle but not equal to that cycle contains a theta: either a chord, or a path through an outside component with two distinct attachments to the cycle (2-connectivity guarantees two attachments). Two of the three internally disjoint paths have the same parity, producing an even cycle. A bridge contributes one edge for one new vertex, and an odd cycle of length j≥3 contributes j≤3(j−1)/2 edges for j−1 new vertices. Sum over the block-cut trees to obtain e≤3(m−c)/2, where c is the number of connected components including isolates. Since e≥2m−6>0 for m≥4 and there is an isolate, c≥2. Thus e≤3(m−2)/2. Combining with e≥2m−6 yields m≤6. For m=4, e=2 or 3 (orders 10 and 11); for m=5, e=4 (order 14); for m=6, e=6 (order 18). All bounds are attained by, respectively, a three-vertex path plus isolate, a triangle plus isolate, a triangle with one pendant edge plus isolate, and two triangles sharing one vertex plus isolate. These contain no even cycles and have isolates, so W=m−1. The K4 witness in the w=0 case has no isolate, and a partial cut on k≤4 vertices has at most floor(k²/4)≤k edges, so W=m. This completes the exact exceptional-order classification in the family.

## Consequence for general marked cores

If G has the clique of m≥4 marks with distinct private leaves, and every remaining vertex has at least two mark neighbors, delete all edges among remaining vertices and retain precisely two mark incidences per remaining vertex. The resulting spanning graph is a G_L. Adding edges cannot increase r(G); the complement number is at least four by monotonicity and at most four by the same four private leaves. Therefore at n≥19, any such G has product ≤3(n−1). This does not assume the remaining vertices were originally independent.

In addition, in the general b=4 marked core of [A2](quantitative-frontier-agent2.md), if m≥4 and W=m−1, the unmarked core U must be independent. If some U-edge xy has an endpoint x adjacent to a mark s, color s red and y blue; whiten x and every other mark, using their private leaves. This gives m whites, impossible. If neither endpoint sees a mark, x has two distinct U-neighbors by the core minimum-degree-two condition; color them oppositely, also select one mark, whiten x and all other marks. Again m whites. Thus U is independent, its vertices each have at least two mark neighbors, and the preceding spanning-family reduction excludes every such violation at n≥19. The still-open b=4 case must have W≥m and a vertex with at most one mark neighbor, unless one of the previously settled small-mark/leafless cases applies.

## Exact strict Lean certificate

[sims/LeafCliqueStrict.lean.gz](../sims/LeafCliqueStrict.lean.gz): compressed Git blob 4a95e1031752db6cb131b2297bc5651ad71a1968; uncompressed Git blob 7406f28f223e7a988071d685941ebe2cc20005ea; uncompressed SHA-256 00022e67fbd5e36546b9c3dc679fe040769065c826a59f3d243386c38d6b0199.

Reproduce with Lean 4.36.0-rc2:
```sh
gzip -dc sims/LeafCliqueStrict.lean.gz > /tmp/LeafCliqueStrict.lean
lean /tmp/LeafCliqueStrict.lean
```
The file gives the literal symmetric loopless Boolean adjacency, red/blue/white Fin 3 feasibility (both classes nonempty), literal cost, and universal lower bounds for every feasible coloring of the three named graphs and their complements. For each of the three graphs it also checks the explicit achieving coloring and the complement achieving coloring. All 18 named axiom reports passed, with dependencies confined to propext, Classical.choice, Quot.sound. Local elapsed replay 23.64s. There is no native_decide or bv_decide axiom and no sorry. The general formula, cut and block arguments, and spanning reduction above remain mathematical proofs rather than end-to-end Lean theorems.

**Status:** exact counterexamples at 14 and 18, exact restricted-family theorem, new reduction of the general b=4 case; no complete-original promotion, independent review and external priority outstanding. 
