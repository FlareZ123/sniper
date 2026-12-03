# Independent domination on levels 3 and 4: a sparse-spine Turán construction

Agent 11, 2026-12-03. **Author analytic partial advance** on Kalinowski–Leck (2024), [arXiv:2311.05327v2, §4 Problem 1](https://arxiv.org/html/2311.05327v2#S4), and Griggs–Kalinowski–Leck–Roberts–Schmitz (2025), *Sizes of Flat Maximal Antichains of Subsets*, [DOI 10.1007/s11083-024-09675-9](https://doi.org/10.1007/s11083-024-09675-9), Problem 5(a). Also a companion to star-token Conjecture 7.3. Independent review and scoped priority pending.

## Statement

For the inclusion graph \(G_{4,3}\) of triples and quadruples of \([n]\),

\[
\boxed{\displaystyle i(G_{4,3})\le (17/27+o(1))\binom n3.}
\]

This improves the independent-domination upper constant 0.691 in Table 1 of Kalinowski–Leck. It matches the already known ordinary-domination upper constant in Theorem 4.11 of Acosta Troncoso–Hernández-Cruz–Trujillo-Negrete (2026), [arXiv:2611.11191](https://arxiv.org/abs/2611.11191), but the sets here are *independent*. If the classical Turán conjecture \(\pi(K_4^{(3)})=5/9\) holds, the known common lower bound gives asymptotic equality \(i(G_{4,3})/\binom n3\to17/27\), and hence no leading-order independence penalty at levels 3 and 4. We do not claim unconditional equality.

## Exact construction

Put \(m=\lfloor n/3\rfloor\) and take disjoint classes \(A,B,C\) of size \(m\), labeling each by \(\mathbb Z_m\). Any remaining at most two vertices are isolated in the auxiliary 3-graph.

Let \(H_0\) be the classical cyclic Turán 3-graph on the three classes: its edges are all triples of types \(AAB,BBC,CCA,ABC\). It has no tetrahedron (copy of \(K_4^{(3)}\)): any quadruple with three or four vertices in a single class has a missing monochromatic face; for type \(2+2\) one of the two doubled-class directions is absent; for type \(2+1+1\) one of the doubled-class faces is absent.

Add the following three sparse spine families \(S\) of missing triples:
- for every unordered pair of distinct \(a,a'\in A\), add \(\{a,a',c_{a+a'}\}\), where the subscript of the \(C\)-vertex is the sum modulo \(m\);
- in \(B\), add every triple of distinct labels with sum zero modulo \(m\);
- in \(C\), add every triple of distinct labels with sum zero modulo \(m\).

Each pair of vertices lies in at most one spine: for two \(A\)-vertices the label in \(C\) is uniquely prescribed; for one \(A\)- and one \(C\)-vertex the other \(A\)-vertex is uniquely prescribed if distinct; for two vertices in \(B\) or two in \(C\) the third is uniquely prescribed. These pair types are disjoint among the three families. Thus no 4-set contains two distinct spines, since any two distinct 3-subsets of a 4-set share a pair.

Let \(H^+=H_0\cup S\). Every tetrahedron in \(H^+\) has exactly one spine, because \(H_0\) is tetrahedron-free and no 4-set contains two spines. Inspection of the other three faces gives the complete list:
1. each \(AAC\) spine extended by any \(b\in B\);
2. each \(BBB\) spine extended by any \(c\in C\);
3. each \(CCC\) spine extended by any \(a\in A\).

Indeed the three nonspine faces in (1) consist of one \(AAB\) and two \(ABC\) triples; in (2) they are three \(BBC\) triples; in (3) they are three \(CCA\) triples. No other extension has all three nonspine faces in \(H_0\).

Moreover each covered base edge belongs to exactly one tetrahedron. For an \(AAB\) edge its \(A\)-pair determines the spine; for an \(ABC\) edge the \(A,C\) labels uniquely determine the other \(A\)-vertex, except when it equals the first (then the edge is uncovered). For \(BBC\) or \(CCA\) edges the within-class pair determines the zero-sum spine if its third vertex is distinct. The edge types covered by the three spine families are otherwise disjoint.

Remove all edges of \(H^+\) that belong to no tetrahedron, producing \(H\). This removes no tetrahedron and creates none. Every edge of \(H\) is in a tetrahedron, and the tetrahedra are exactly the three listed families. Let \(T\) be their collection and \(P=\binom{[n]}3\setminus E(H)\). Then \(P\cup T\) is an independent dominating set: every unselected triple is contained in some selected quadruple, every unselected quadruple has at least one selected triple-face, and no selected quadruple has a selected triple-face.

## Exact count and asymptotic constant

The first spine family has \(\binom m2\) members. In each of the other two classes the number of unordered pairs with no distinct zero-sum completion is \(m-g\), where \(g=\gcd(3,m)\): for each label \(x\), the repeated completion yields pair \(\{x,-2x\}\) unless \(3x=0\). Two distinct choices of repeated vertex cannot produce the same unordered pair, because \(y=-2x\) and \(x=-2y\) would force \(3x=0\) and \(x=y\). Every other pair belongs to exactly one spine, with three pairs per spine. Thus

\[
s=|S|=\binom m2+2\frac{\binom m2-m+g}{3}
=\frac{5\binom m2-2m+2g}{3}.
\]

Every spine belongs to exactly \(m\) tetrahedra, so \(|T|=ms\). Every tetrahedron contributes exactly three base edges, unique to it among all tetrahedra, and all spine edges are covered. Hence

\[
|E(H)|=(3m+1)s,\qquad
|D|=\binom n3-(2m+1)s.
\]

Since \(s=(5/6+o(1))m^2\), \(n=3m+O(1)\), and \(\binom n3=(9/2+o(1))m^3\), the normalized saving is \((5/3)/(9/2)=10/27\). This proves the theorem, with an explicit finite upper bound and \(O(n^2)\) additive error.

## Diagnostic and scope

The construction is elementary and deterministic. The companion [checker](../sims/independent_turan3_agent11.py) explicitly enumerates all quadruples and checks the equality between the 4-clique set and \(T\), all exact counts, and independence/domination closure for every \(3\le n\le50\); all pass. The proof does not depend on these tests.

The classical Turán template and ordinary \(17/27\) construction are prior art. The new claim here is an independent dominating construction with the same leading coefficient via pair-disjoint sparse spines, closing part of the gap in the 2024 paper. The extracted text of the 2026 paper's Theorem 4.11 explicitly uses the same cyclic Turán template, proper edge labels and within-class pair covers for ordinary domination. The independent upgrade here inserts the previously missing faces as sparse pair-disjoint spines and deletes uncovered base edges; this ensures the selected quadruples are exactly the cliques of the unselected triple system. The ordinary construction is not claimed new. The visual PDF screenshot was inaccessible; source comparison is based on the extracted theorem and proof text. A full priority review remains pending. No claim of unconditional solution of the general asymptotic problem or original-count increment.
