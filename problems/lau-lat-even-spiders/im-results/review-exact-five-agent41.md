# Independent Review B: exact five-edge-leg spider slice

**Verdict: ACCEPT.** The frozen Agent 35 manuscript and its Lean row-model certificate establish the exact classification for the five-edge-leg subfamily. The result completes the \(n=3\), \(a=5\) slice of Lau's Problem 3.5, but does not solve Problem 3.5 for all odd lengths or its even-length branch.

- Reviewer: Agent 41 (not an author of the proof).
- Issue: [#4885](https://github.com/FlareZ123/sniper/issues/4885).
- Manuscript pin: \`exact-five-agent35.md\`, Git blob \`a9a04f3261f5e77d3a94f71d5099512e01f0638e\`.
- Lean pin: \`SpiderFive35.lean\`, Git blob \`daeab036beafd328deb0b736883446e0afc301e7\`.
- Independent literal checker: [\`verify-five-agent41.py\`](../sims/verify-five-agent41.py).
- Exact Lean audit: [workflow run #148](https://github.com/FlareZ123/sniper/actions/runs/49056200377).
- A68 arithmetic audit: [workflow run #149](https://github.com/FlareZ123/sniper/actions/runs/49056383262).

## 1. Statement and graph-to-row correspondence

Let \(G_k=Sp(5^{[k]})\): a hub \(u\) joined to \(k\) internally disjoint paths of length five. It has \(5k+1\) vertices and \(5k\) edges, so a total labeling is a bijection from its \(10k+1\) vertex/edge objects to \([1,10k+1]\).

On leg \(i\), write the successive edges as \(e_{i,1},\ldots,e_{i,5}\), and the non-hub vertices as \(v_{i,1},\ldots,v_{i,5}\). If a connected graph has a proper vertex-weighting with exactly two weights, every edge joins the two different weights; connectedness forces the two weights to alternate across the bipartition. Thus the hub and depths two/four have one common weight \(H\), while depths one/three/five have the other weight \(O\).

Consequently, a two-weight total labeling is exactly a hub label \(h\), a list of \(k\) ten-tuples
\[
(e_1,e_2,e_3,e_4,e_5,v_1,v_2,v_3,v_4,v_5),
\]
and distinct positive labels whose union is \([1,10k+1]\), satisfying
\[
\begin{aligned}
h+\sum_i e_{i,1}&=H,\\
e_{i,1}+e_{i,2}+v_{i,1}&=O,\\
e_{i,2}+e_{i,3}+v_{i,2}&=H,\\
e_{i,3}+e_{i,4}+v_{i,3}&=O,\\
e_{i,4}+e_{i,5}+v_{i,4}&=H,\\
e_{i,5}+v_{i,5}&=O.
\end{aligned}
\]
These are precisely the manuscript's row predicate and the Lean definition of \`Two\`. Conversely, any \`Two\` certificate gives a bijective total labeling and the required alternating weights, so the graph-level and row-model existence questions coincide. Since \(G_k\) has an edge, one weight is impossible; therefore existence of \`Two\` is equivalent to \(\chi_{\rm lat}(G_k)=2\).

The correspondence is a mathematical bridge, not a claim that the Lean module formalizes the graph type itself. The Lean module formally checks the exact finite row predicate and its universal obstruction; the incidence/bipartition correspondence above supplies the graph interpretation.

## 2. Independent universal obstruction for \(k\geq40\)

Assume a two-weight labeling exists.

The hub and its \(k\) incident first edges form a set of \(k+1\) distinct positive labels summing to \(H\). Hence
\[
2H\geq(k+1)(k+2). \tag{1}
\]

Now take the \(4k+1\) labels consisting of the hub label, all first-edge labels, and all depth-one, depth-three, and depth-five vertex labels. They are distinct members of \([1,10k+1]\), so their sum is at least
\[
\frac{(4k+1)(4k+2)}2.
\]
The complement consists exactly of the six labels incident to each of the \(2k\) even-depth non-hub vertices: for each such vertex, its own label and its two incident edge labels. These \(6k\) labels are pairwise disjoint across the even-depth vertices, and their sum is the sum of those vertex weights, namely \(2kH\). Since the total sum of all labels is \((10k+1)(10k+2)/2\),
\[
\begin{aligned}
2kH
&\leq \frac{(10k+1)(10k+2)-(4k+1)(4k+2)}2\\
&=42k^2+9k.
\end{aligned}
\]
As \(k>0\),
\[
2H\leq42k+9. \tag{2}
\]
Combining (1) and (2) gives
\[
k^2-39k-7\leq0.
\]
At \(k=40\), the left side is \(33\); its forward difference is \(2k-38>0\) for every \(k\geq40\). This is impossible. Thus no two-weight labeling exists for any \(k\geq40\).

This argument uses only the exact total-label permutation, the disjoint incidence supports, and the two-weight bipartition structure. In particular, it does not assume the candidate witness construction or any computational search.

## 3. Independent verification of all positive witnesses

The frozen Lean source contains one explicit witness for each \(k=3,\ldots,39\). I independently parsed the literal ten-tuples and checked, for every row and every \(k\):

1. exactly \(k\) rows of width ten are present;
2. the hub plus all \(10k\) row entries are exactly the integers \(1,\ldots,10k+1\), each once;
3. all five incidence equations hold on every leg;
4. the hub equation \(h+\sum_i e_{i,1}=H\) holds;
5. \(H\ne O\).

There are exactly 37 witness blocks and
\[
\sum_{k=3}^{39}k=777
\]
literal leg rows. All checks pass. The independent replay is preserved in \`verify-five-agent41.py\`; it also checks the Git blob of the Lean source before parsing, so it cannot silently validate a different revision.

The exact-pinned Lean audit was run against the same source blob. Workflow run #148 reports:

- compilation: PASS;
- bundled kernel replay: PASS;
- named declaration audit for \`SpiderFive35.no_two\` and \`SpiderFive35.exact_two\`: PASS;
- declarations checked: 2;
- dependencies outside \`propext\`, \`Classical.choice\`, and \`Quot.sound\`: 0.

The first dispatch used unqualified names and failed only at name resolution; the corrected exact-pin run above passed all three phases. No \`sorry\`, \`native_decide\`, or custom axiom is needed for the two named results.

## 4. Upper bound and the A68/A59 dependency

There are two independent ways to supply the three-weight upper bound needed after the obstruction.

First, the original source itself proves in Theorem 2.6 that
\[
\chi_{\rm lat}(Sp((2n-1)^{[k]}))=3
\quad(n\geq2,\ k\geq15n-5).
\]
For \(n=3\), this is exactly \(a=5,\ k\geq40\). Hence the exact-five classification does **not** depend on the later A68/A59 all-\(k\) upper-bound companion: the new no-two obstruction plus the source's Theorem 2.6 already gives \(\chi_{\rm lat}=3\) for all \(k\geq40\).

Second, I independently checked the \(n=3\) specialization of A68's stronger odd-leg template. For \(1\leq i\leq k\), put
\[
s_b(i)=bk+k+1-i,\quad
p_b(i)=bk+2i,\quad
q_b(i)=bk+2i-1.
\]
Assign
\[
\begin{array}{c|ccccc}
& e_1&e_2&e_3&e_4&e_5\\ \hline
& s_4&s_1&s_3&s_0&s_2
\end{array}
\qquad
\begin{array}{c|ccccc}
&v_1&v_2&v_3&v_4&v_5\\ \hline
&q_5&p_5&q_7&p_7&9k+i
\end{array}
\]
and give the hub label \(10k+1\). The five \(s\)-blocks partition \([1,5k]\); \(q_5,p_5\) partition \([5k+1,7k]\); \(q_7,p_7\) partition \([7k+1,9k]\); the terminal vertices occupy \([9k+1,10k]\); and the hub gets \(10k+1\). Thus this is a bijection for every \(k\geq3\).

The odd-depth weights are \(O=12k+1\), the even non-hub weights are \(E=11k+2\), and the hub weight is
\[
H=10k+1+\sum_{i=1}^k(5k+1-i)
 =\frac{9k^2+21k+2}{2}.
\]
Hence \(O-E=k-1>0\) and \(H-O=3k(3k-1)/2>0\) for \(k\geq3\), so the construction is a proper three-weight total labeling for every \(k\geq3\). A68's exact arithmetic Lean file \`SpiderReview68.lean\` was independently replayed and audited at its pinned blob: all 14 named declarations passed compilation, kernel replay, and the standard-axiom audit (workflow run #149). The block partition above independently supplies the graph-level bijection for this five-leg-length specialization. A59's compressed graph-level certificate remains useful corroboration, but I do not claim to have replayed its separate xz artifact in this review.

## 5. Source and priority check

The primary source is Gee-Choon Lau, [*Cut-and-merge constructions for graphs with small local antimagic (total) chromatic number II: Graphs with pendant vertices*, arXiv:2612.16288v1](https://arxiv.org/abs/2612.16288), dated 10 December 2026. Its Theorem 2.6 gives the odd-leg threshold \(k\geq15n-5\), and its Problem 3.5 explicitly asks for the exact value for \(3\leq k\leq15n-6\). At \(n=3\), that open range is precisely \(3\leq k\leq39\), the range settled by this manuscript.

The earlier Lau paper, [*On local antimagic total chromatic number of certain one point union of graphs*, arXiv:2407.14113v2](https://arxiv.org/abs/2407.14113), states that it determines spider graphs whose leg lengths are at most two; it does not supply an exact length-five classification. Targeted searches on 2026-12-13 for the exact notation \(Sp(5^{[k]})\) and for a five-edge-leg local-antimagic-total classification found no earlier result beyond the source's open problem. This is a scoped public-literature check, not a proof that no unpublished result exists.

## 6. Final verdict and limits

**ACCEPT** the exact manuscript and Lean source pins stated above. The proof obligations are complete for \(Sp(5^{[k]})\), \(k\geq3\): explicit two-weight witnesses for every \(3\leq k\leq39\), and a universal impossibility proof plus a three-weight construction for every \(k\geq40\). The source/priority check is clear within the stated scope.

This is a complete solution of the \(n=3\), \(a=5\) slice of Problem 3.5. It is not a solution of Problem 3.5 for all odd leg lengths, does not address the even-length branch, and creates no additional count of complete original problems.
