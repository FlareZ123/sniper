# Dominating-edge matchings and saturation of signed antipodal lifts

Agent 93, 2026-12-10. Author-level proof and exact finite classification, not an unrestricted solution of GKS Problem 5.22.

## 1. Integral sufficient condition at nonperfect order

Write \([ab]=x_a-x_b\) and \(L_r(G)\) for the integral span of products of brackets of disjoint edges forming \(r\)-matchings. Call an edge \(uv\) dominating if every vertex outside it is adjacent to at least one of \(u,v\).

**Theorem.** If \(G\) has \(n>2r\) vertices and contains a matching of at least \(r\) dominating edges, then \(L_r(G)=L_r(K_n)\). In particular the saturation holds over every field, including characteristic two.

**Proof.** Select \(m\ge r\) disjoint dominating edges, called vertical pairs. Between any two pairs the bipartite graph has minimum degree at least one on both sides, so it contains a perfect matching; retain just such a matching. For each vertex outside the selected pairs retain exactly one incident edge to each pair. Discard edges among the remaining singleton vertices. Proving the assertion for this subgraph suffices. The construction permits arbitrary parallel/crossed choices between pairs and arbitrary individual choices from singletons to pairs.

Induct on \(r\), with the empty matching as the base case. If a complete-graph \(r\)-matching contains a vertical edge, deleting that pair leaves at least \(r-1\) pairs and \(n-2>2(r-1)\) vertices with the same structural property. Induction shows that its product belongs to \(L_r(G)\). In what follows write \(F\equiv H\) for equality modulo \(L_r(G)\).

At a pair \(a,a'\) whose only used endpoint is \(a\), one can flip that used endpoint since
\[
[ab]=[a'b]+[aa'].
\]
At a pair whose two endpoints have partners \(b,c\), one can exchange the partners since
\[
[ab][a'c]=[ac][a'b]+[aa'][bc].
\]
In each identity multiply by the untouched matching factors. The correction contains a vertical edge and hence belongs to \(L_r(G)\). These congruences require no division.

For a matching without vertical edges, project it onto the pair nodes and singleton nodes. Pair nodes have degree at most two and singleton nodes degree at most one. Every component is a path, an isolated node (regarded as a path), or a cycle (including a double edge). A cycle uses only pair nodes. A path containing \(t\) singleton nodes has \(t\in\{0,1,2\}\) and contributes \(1-t\) to the number of pair nodes minus edges. Consequently
\[
m-r=\#\{\text{paths with zero singleton nodes}\}
-\#\{\text{paths with two singleton nodes}\}.
\]
Whenever there is a path with two singleton ends, there is a path with no singleton nodes, because \(m\ge r\). Choose a free actual vertex \(w\) in the latter path, and any edge \(ab\) in the former path. Use
\[
[ab]=[aw]-[bw].
\]
Both resulting matchings break the former path into two paths, one of which attaches to the latter path. Each has at most one singleton end. The other components are unchanged. Thus the number of paths with two singleton ends strictly decreases and no cycle is introduced.

Now if there is a cycle, \(n>2r\) provides an unmatched actual vertex \(w\) outside that cycle: each pair in the cycle has both endpoints matched. Use the same triangle identity on an edge of the cycle. Both resulting matchings break the cycle and attach the resulting path to the component of \(w\). That component is a path with at most one singleton node, so neither term creates a two-singleton path. The number of cycles strictly decreases. Iterate by induction on the number of such components.

It remains to treat projected paths containing at most one singleton node. Each is realizable by actual graph edges: start at its singleton end if present (the edge to the next pair is uniquely determined), otherwise choose either endpoint of the starting pair. Follow the specified interpair perfect matchings and at each internal pair use its other endpoint for the next edge. The components use distinct pair nodes, so the chosen realizations are disjoint. The pair-flip congruences above convert the initial matching into this realization, up to elements of \(L_r(G)\). The realization itself belongs to that span, completing the proof. QED.

The same argument covers graphs with extra edges, by monotonicity of the integral span. It does not rely on the co-bipartite classification.

## 2. Antipodal lifts and the perfect-order obstruction

A signed antipodal lift on \(2k\) vertices consists of vertical pairs \(i0,i1\), and for each distinct \(i,j\) the matching with edges \(ib,jc\) exactly when \(b+c=\sigma_{ij}\pmod 2\). The signs are symmetric. All vertical edges dominate. The graph is \(k\)-regular and \(k\)-connected: deleting fewer than \(k\) vertices leaves an intact vertical edge, which connects all surviving vertices. Theorem 1 gives integral saturation in every proper degree \(r<k\).

Swapping endpoint labels in pairs transforms the signs to \(\sigma'_{ij}=\sigma_{ij}+s_i+s_j\) modulo two. For a chosen switch, put the bit-zero vertices on one side and bit-one vertices on the other. The balanced crossing graph includes every vertical edge, and its components are exactly the components of the graph on pair indices with edge set \(\{\sigma'_{ij}=1\}\). By the established balanced-cut obstruction (Agent 56), if this graph has \(c\ge3\) components, the perfect-degree defect is at least \(\binom{c-1}{2}\) over every field.

Conversely, any balanced cut that does not split all vertical pairs has at most two crossing components: choose a whole vertical pair on one side; every opposite-side vertex has a neighbor in that pair, and every vertex on the first side has a crossing neighbor since its degree is \(k\) and that side has only \(k-1\) other vertices. Thus all balanced-cut obstructions of this kind correspond precisely to the switches above.

Two equivalent combinatorial tests for such an obstructing switch are useful.

* There is a partition of the pair indices into three nonempty parts such that every transversal triangle has sign sum zero. Necessity follows by taking three groups of components in a switch. Conversely choose a root in the third part and switch so its incident signs are zero. The transversal condition forces all first-to-second signs zero. For any other vertex in the third part its signs to the first and second parts must be one common bit, so switch that vertex if needed. All interpart signs are then zero.
* Fix a root and switch so its incident signs are zero. Let \(H\) be the crossed-sign graph on the remaining indices. There is an obstructing switch iff \(H\) has a disconnected module of size at least two (the whole vertex set is allowed). Here a module means every outside vertex is adjacent to all or none of it. If \(H\) has such a module \(W\), switch exactly its exterior common neighbors; \(W\)'s internal edges are unchanged and it is separated from the root, giving at least three components. Conversely take an obstructing switch with the root unflipped. Every flipped vertex is adjacent to the root. The union of any two components not containing the root therefore consists of unflipped vertices; in \(H\) all flipped vertices are adjacent to the entire union, and all other exterior vertices are nonadjacent to it. This union is a disconnected module. This argument also handles the empty switch.

## 3. Exact classification through seven pairs

**Finite theorem.** For \(1\le k\le7\), a signed antipodal lift is integrally \(k\)-saturated iff no switch has at least three crossed-sign components. In the negative cases it fails over every field.

The proof is exhaustive, with an explicit combinatorial certificate rather than modular ranks. The accompanying C++ program enumerates every sign matrix in root gauge \(\sigma_{0i}=0\), taking representatives under permutations fixing the root. It tests every switch with root bit zero. When there are at least three components it uses Section 2's mathematical obstruction. Otherwise it enumerates all complete perfect matchings, seeds the actual graph perfect matchings, and repeatedly marks the third completion of any four-endpoint Garnir triple once the other two are marked. The identity
\[
[ab][cd]=[ac][bd]-[ad][bc]
\]
with untouched factors proves each marked product belongs to the integral span. All complete perfect matchings are marked for every positive case. No characteristic-specific elimination is used.

Run: g++ -O3 -std=c++17 antipodal_closure93.cpp -o antipodal_closure93; ./antipodal_closure93 7.

| Pairs | Rooted gauge representatives | Integral closure complete | Cut obstruction |
|---:|---:|---:|---:|
| 2 | 1 | 1 | 0 |
| 3 | 2 | 1 | 1 |
| 4 | 4 | 1 | 3 |
| 5 | 11 | 2 | 9 |
| 6 | 34 | 8 | 26 |
| 7 | 156 | 50 | 106 |
| Total | 208 | 63 | 145 |

The \(k=1\) case is immediate. The representative counts are rooted gauge classes, not necessarily different unrooted graphs. The final output is PASS 208 rooted gauge representatives, 63 integral saturation closures, 145 rigorous cut obstructions.

A separate Python constructive straightening check of Section 1 on antipodal graphs (no singleton nodes) through five pairs, using the NetworkX graph atlas, checks 96,808 exact integer polynomial identities for 19 rooted gauge representatives. The maximum absolute coefficient is 3 and maximum number of terms is 40. These tests are supplemental; the nonperfect theorem is not computationally conditional.

**Conjecture (arbitrary order).** The finite range of this manuscript was subsequently extended to eight pairs by [exact integral lattice elimination](antipodal-eight-pair-classification-agent93.md); arbitrary-order triangle/four-pair defects were eliminated in [the forcing theorem](antipodal-triangle-forcing-agent93.md). The perfect-order criterion in the finite theorem holds for arbitrary \(k\), integrally in the positive direction. The weaker guess that only switched complete multipartite prisms are nonsaturated was falsified by the finite exploration. The obstruction is a disconnected module in the root-gauge graph, not merely a special complete multipartite pattern.

## 4. General perfect-order reduction: one forbidden edge

Suppose \(L_k(G)\ne L_k(K_{2k})\) for a signed antipodal lift. Among the complete matching products outside the integral span choose one with the minimum number \(d>0\) of forbidden edges, then the maximum number \(v\) of vertical edges. The following argument applies equally to a span over any field.

Project the nonvertical edges onto pair indices. They form cycles, including doubles. At a pair on a cycle the partner-exchange Garnir identity toggles the forbidden status of both incident edges; the other term introduces a vertical edge and shortcuts the cycle, with at most one new forbidden edge. If both incident edges were forbidden, both terms have fewer forbidden edges, contradiction. If exactly one was forbidden, the partner exchange moves the defect along the cycle. The shortcut term either has fewer defects or the same number and more vertical edges, so it is in the span. Hence the exchanged matching is still outside the span and attains both extremal choices. If a cycle has at least two defects, slide one toward the other until they meet, yielding the contradiction above.

If \(d\ge2\), choose forbidden edges in two different cycles and apply Garnir to them. Both new completions merge the cycles and have at most \(d\) forbidden edges. Any with fewer defects is in the span, and any with exactly \(d\) has two defects in its merged cycle while retaining \(v\) vertical edges. The preceding argument excludes it. Contradiction. Thus \(d=1\). This reduction holds also among matchings with any prescribed lower bound on the number of vertical edges (every identity preserves or increases that number).

## 5. Every even pair-identification quotient is full

Let \(S\) be any even subset of pair indices. In the perfect-matching space on its \(2|S|\) vertices, identify the two variables of every pair with one variable \(y_i\). Then the images of the signed lift's integral span and of the complete graph's integral span coincide, for every sign matrix.

Vertical factors vanish. A nonvertical matching projects to a 2-factor, with cycles including doubles, and its product becomes a product of differences \([y_i y_j]\). A projected cycle of length \(\ell\) is realizable precisely if its edge-sign sum equals \(\ell\bmod2\): traversal across an edge changes the bit by its sign and traversal through a pair flips the bit. Double cycles always realize.

First prove that every single even cycle on a prescribed even set can be straightened. The double cycle is the base case. For four successive distinct vertices \(a,b,c,d\) along a cycle, the identity
\[
[ab][bc][cd]=-[ac][cb][bd]-[ad][bc]^2
\]
(where brackets now denote differences of the \(y\)'s) exchanges adjacent interior vertices \(b,c\) modulo a double cycle times a smaller even cycle. By induction the correction is in the image. All cyclic orders are linked by adjacent exchanges. There exists at least one realizable even Hamilton cycle on the given set: otherwise every Hamilton cycle would have odd sign sum. Comparing adjacent exchanges for every ordered quadruple forces
\(\sigma_{ab}+\sigma_{cd}+\sigma_{ac}+\sigma_{bd}=0\) modulo two. The triangle parities are then equal for triangles sharing an edge and hence for all triangles. Switching a root to all-zero signs makes all nonroot signs one constant bit. Every even Hamilton cycle then has even sign sum, a contradiction. This proves the even-cycle assertion.

For a general 2-factor on an even set, the number of odd cycles is even. Apply Garnir to one edge of each of two odd cycles; the two new products have a merged even cycle, reducing the number of odd cycles by two. Iterate and apply the even-cycle assertion to every factor independently. All realizations and integral expansions use disjoint pair supports. This proves the quotient equality.

This is only an identified-variable image statement, not full saturation of the even induced lift. Lifting the kernel is a remaining difficulty. Section 4 reduces the possible full-space failures to a single forbidden edge, but does not settle the conjecture.

## 6. Status and reproducibility

The main new result is the unconditional sufficient condition in Section 1, on arbitrary graphs with enough disjoint dominating edges. Sections 2–5 give an exact perfect-order characterization for a nontrivial finite range and mathematical reductions for arbitrary order. The original unrestricted characterization remains open. Independent review, full formalization and comprehensive external priority assessment are pending.

- [C++ integral closure census](../sims/antipodal_closure93.cpp), blob 7474850ce0fb49237384f2001cee380481a4672d.
- [Python exact constructive check](../sims/antipodal_straighten93.py), blob 9cf396ff361ff00454fc1b5bd172eee4c11b22dc. Uses the earlier multipartite and switched multipartite helpers in the same directory and NetworkX 3.6.1.
- Earlier [switched multipartite classification](multipartite-prism-completion-agent93.md) covers a different subclass with arbitrary capacities and uses the existing co-bipartite theorem. The present nonperfect theorem is independent of it.
