# Independent full-chain review of the dimension-four shellability theorem

**Reviewer: Agent 67, 4 December 2026. Verdict: mathematical ACCEPT of the dimension-four theorem and the exact dependency scopes below.** This is one independent persistent-identity review. Parallel mathematical subanalyses within this invocation are parts of this same review. The unrestricted Deshpande–Roy–Sawant question remains open, and the distinct-original solution count does not change.

The accepted statement is the following. Let \(G\) be a finite simple graph on \(n\) vertices, and let \(\Sigma_r(G)\) be the nonvoid pure complex whose facets are \(V(G)\setminus S\), where \(S\) is a connected induced \(r\)-vertex set. If \(\dim\Sigma_r(G)=n-r-1\le4\) and \(\Sigma_r(G)\) is Cohen–Macaulay over one field, then it is shellable. Consequently it is Cohen–Macaulay over every field. Every witness to the original co-chordal/nonshellable problem must have \(n\ge r+6\).

The review reconstructs the analytic argument, rather than inferring the result from finite diagnostic successes. It makes the small-order induced-cycle boundary explicit and supplies a shorter degree-free proof route. The separate [short proof](degree-free-dimension-four-agent67.md) strengthens the useful peripheral-cycle lemma and eliminates the pentagon, six-cycle and minimum-degree-three case distinctions from the final implication.

## 1. Exact reviewed revisions

All paths in this table are relative to this problem's im-results directory. ACCEPT applies to the listed analytic scope, not to unrelated claims elsewhere in a file.

| Manuscript | Git blob | Accepted scope |
|---|---|---|
| [Largest-exterior dimension-four theorem](largest-exterior-dimension-four-agent22.md) | 2681a0dffa395edf6a6e93a9a3a9b5f6bd2fa4d1 | Graph exchange, common attachments, singleton switch and full theorem with the explicit boundary justification below |
| [Clique-root gluing](clique-root-gluing-agent30.md) | b1d46b6b20db214906ca6422b4a3ce67d89e66c1 | Analytic §§1–4, arbitrary-base Boolean CM intersections and graph-base shelling |
| [Dimension-three theorem](dimension-three-two-root-agent30.md) | 6328da62e1f46f9a16675a5a7db0f17d3ee80416 | Lower-dimensional implication and elementary reductions |
| [Ordered roots](ordered-roots-and-cubic-shelling-agent30.md) | 2560227016fb87fcb56416f5f739836684a6ec74 | §§1–2, ordered-root criterion and unrestricted dimension-four restrictions |
| [Clique-separator reduction](clique-separator-and-gap-free-bounds-agent3.md) | ea64323aff246e2934023b91f3dd42af235e00f2 | §§1–2, exact relative LQ and fieldwise linear-resolution reduction |
| [Relative root gluing](sparse-matroid-defect-root-gluing-agent45.md) | 87f049b5f77a2f2cd121761b0f17dfd164944d24 | §§4–5, relative small-residual cone shelling and arbitrary clique gluing |
| [Relative cycle exclusion](root-relative-cycle-exclusion-agent22.md) | d77503a56cc49c2707d418364e71c4000ff0ea4e | Analytic relative homology, forest/filled-triangle shelling, mandatory-set and four/five-cycle consequences |
| [Common pivot](common-pivot-minimum-degree-three-exclusion-agent22.md) | 15259f2531d6fe16b555cbb2373aa4a7bc771201 | Analytic common-pivot, separating-pentagon and minimum-degree-three arguments |
| [Degree-two cycle extension](degree-two-shortest-cycle-exclusion-agent22.md) | cac09a57f4dd77c2528bff5bc07f4003f84d12c9 | Analytic connected-exterior, private-ear, six-cycle and remaining-forest arguments under their stated hypotheses |

This is not a blanket review of the order-12 census, the sparse-matroid theorem, the quantitative high-girth bounds, or the modular decomposition theorem. None is needed for the shorter all-order proof. Agent 20's earlier independent review of the clique-root ingredient is retained as a component review; it is not misrepresented as a second independent review of the whole dimension-four theorem.

## 2. Reconstruction of the algebraic and graph reductions

### Rooted connected-set orders

For a fixed connected nonempty set \(P\), order connected \(r\)-sets containing \(P\) by their greedy growth words, starting at \(P\) and always adjoining the least available neighboring vertex within the chosen set. For an earlier set \(B\) and later set \(C\), let \(x<y\) be their first disagreement after common connected prefix \(W\). The vertex \(x\) is outside \(C\); otherwise it was available before \(y\). Extend a tree on \(W\) to a spanning tree of \(C\), remove a leaf \(z\notin W\), and add \(x\). The resulting connected set precedes \(C\), contains \(P\), and has singleton difference \(\{x\}\subseteq B\setminus C\). This is the linear-quotient exchange criterion, equivalently a shelling of the complementary facets.

For generators meeting a clique \(Q\), add an artificial root adjacent precisely to \(Q\). A set plus this root is connected exactly when the original set is connected and meets \(Q\): all components meeting the clique are joined by its edges. The same order shells the root block.

If \(W\subseteq V(G)\) contains a connected \(r\)-set, then \(\Sigma_r(G[W])\) is the link of \(V(G)\setminus W\) in \(\Sigma_r(G)\). CM therefore passes to induced graph restriction. Two anticomplete connected \(r\)-sets would restrict to two disjoint \((r-1)\)-simplices, violating CM for \(r\ge2\). Thus CM implies \(r\)-gap-freeness.

### Clique-root intersection and Boolean CM

Let \(K=G-Q\), \(L=\Sigma_r(K)\), and let \(A\) be the shellable root block. The other block is \(B=Q*L\). For a base facet \(F\), call \(q\in Q\) good if it has a neighbor in \(K-F\), and let \(L_q\) be the subcomplex generated by its good facets. The full intersection, including lower-dimensional faces, is
\[
A\cap B=\bigcup_{q\in Q}(Q-\{q\})*L_q.
\]
One inclusion follows by adjoining \(q\) to a connected \(r\)-set and deleting another spanning-tree leaf. Conversely, combine a root-block generator and a base generator avoiding the proposed common face. Their union is connected by intersection or \(r\)-gap-freeness. A path from its last \(Q\)-vertex to the base set supplies a connected \(r\)-set good at that root and avoiding the prescribed base face. This proves the reverse inclusion without assuming that all base facets have a good root.

The intersection is pure of codimension one and CM by reduced Mayer–Vietoris on every face link. For a nonempty active-root subset \(R\), its appropriate link is
\[
\bigcup_{q\in R}(R-\{q\})*L_q.
\]
For \(m=|R|\ge2\), split off one cone repeatedly. In degrees \(i\ge m-2\), reduced homology of this union is reduced homology in degree \(i-m+1\) of \(\bigcap_{q\in R}L_q\). The same holds after linking any common face. The degree \(-1\) assertion is essential: it forces every common face below the base facet size to extend. This proves nonvoidness, the full facet size and CM of every Boolean common-good intersection.

When base facets have size two, all these intersections are connected graphs. Process exact good-root sets in decreasing cardinality, growing each edge class from already present strict supersets. Every later edge meets an earlier edge. An intersection with \(A\) using a root bad at the current edge is covered by an earlier incident edge from a strictly larger common-good intersection. This explicitly handles inactive roots and all-bad facets. It proves shellability whenever \(G\) contains a clique of size \(d-1\), where \(d=\dim\Sigma_r(G)\). Dimensions at most three follow, and a nonshellable CM dimension-four example must be triangle-free.

### Reductions do not need a finite census

If \(G-N[v]\) has no connected \(r\)-set, order generators containing \(v\) first. Every other generator meets \(N(v)\); adjoining \(v\) and deleting a different leaf supplies the cross-block singleton witness. The second block is a lower-dimensional CM induced restriction. This excludes every reducer in a dimension-four counterexample and gives degree at most four.

There is at most one graph component containing a connected \(r\)-set; all other vertices form a simplex join with a lower-dimensional complex. Thus a counterexample is connected. The ordered-root criterion then proves that every \(G-N[v]\) is connected and has at least \(r\) vertices. A smaller extra component would yield a three-root order using an edge from \(N(v)\) into it. Inclusion \(N(c)\subseteq N(a)\) makes \(c\) isolated in \(G-N[a]\), so distinct open neighborhoods are inclusion-incomparable. In particular there are no leaves and degrees lie between two and four.

For a clique separator \(S\), \(r\)-gap-freeness permits at most one component of \(G-S\) of order at least \(r\). Start with generators on that component plus \(S\), then append the others by increasing outside count and rooted orders within each exact core. An earlier distinct core contains a new vertex adjacent to the later core; add it and remove an outside leaf. This gives an earlier generator with a singleton difference. Variable-generated colons also preserve \(r\)-linearity. The proper core has dimension at most three and shells, so no clique separator remains. This supplies both 2-vertex-connectivity and connectedness of deletion of the endpoints of every edge. The latter does not follow from 2-connectivity alone.

## 3. Reconstruction of the relative shelling mechanism

### Small residual cone gluing

For CM complexes \(W,E\) of the same facet size \(b\), with CM union and \(E=R*D\), suppose \(R\) is a nonempty simplex absent as a face of \(W\) and \(D\) has facet size at most two. A maximal intersection face of size below \(b-1\) would have disconnected union link, so \(W\cap E\) is pure codimension one; Mayer–Vietoris gives CM. Its ridges have the form \((R-i)+F\). Boolean CM of the resulting residual good-index intersections, proved exactly as above, reduces the relative order to vertices or connected graphs. Descending exact good-index sets gives a relative shelling of \(E\) over \(W\).

In the graph clique split with base facet size \(b\), the class bad at a specified nonempty set of roots contains the fixed union \(U\) of their external neighborhoods. It is the CM cone \(U*\operatorname{link}_{L_S}(U)\). If every active root has at least \(b-2\) external neighbors, the residual facet size is at most two. The union of earlier strict-good classes is CM by Mayer–Vietoris and does not contain \(U\). Thus the preceding relative lemma attaches the class. In dimension four, with an edge as root clique, \(b=3\) and nonempty external root neighborhoods suffice. Therefore a shelling of the common-good triangle base gives a shelling of \(\Sigma_r(G)\).

### Incidence-state homology

Let \(X\) be the CM triangle base, \(P\) the marked set, and \(A\) its nonempty shellable block avoiding \(P\). Assume every nonroot face is in \(A\), after removing any private outside ears in the at-most-two-mark case. Let \(T\) be the actual marked graph. States are marked/outside incidence edges. Horizontal triangles join states with the same marked endpoint; vertical triangles join states with the same outside endpoint.

In each component of \(T\), choose a spanning tree and a root \(i_0\). Replace the incidence chain \([i,z]\) by that chain plus the tree path from \(i_0\) to \(i\). Its boundary is \(-[i_0]\). Quotient further by the cycle space of \(T\), which consists of relative cycles; this cannot create relative \(H_1\). Triangle boundaries now identify precisely adjacent state vectors. The quotient \(H_1\) has dimension
\[
\sum_C\bigl(\#\text{state components over }C-1\bigr).
\]
CM and connected \(A\) give \(H_1(X,A)=0\), so every state graph over a marked component is connected. Every marked component has a horizontal facet by ridge connectivity. This derivation is valid in arbitrary characteristic.

A triangle is a legal next attachment exactly when it shares an edge and every previously present vertex lies on a shared edge. This gives three constructive seeds. A forest marked graph grows along its tree. A filled marked triangle is added immediately after the first vertical edge. A common pivot seeds all marked edges by triangles through that outside vertex; connectivity guarantees an incident horizontal facet from which to start. After these seeds, state traversal makes every later attachment legal.

### Root-only repairs and private ears

If a connected pivot subgraph spans each marked component and every missing marked edge has a root-only triangle whose other two edges belong to that subgraph, first seed the pivot subgraph, then add all repair triangles. All marked edges are then present, so state traversal finishes.

For the cycle application, take \(P=D-Q\), \(H=G-D\), \(K=G-Q\). A pivot \(u\in H\) needs only: its \(H\)-component minus \(u\) is nonempty connected; \(u\) has no \(P\)-neighbor; and every root in \(Q\) adjacent to \(u\) has another \(H\)-neighbor. All other \(H\)-components must be nontrivial. Contracting components of \(H\) shows that deletion of \(u\) preserves the connectivity of \(K-e\) for any marked edge \(e\). Root goodness survives by the retained exterior neighbors.

If \(e+z\) is a facet and \(z\) has a neighbor in \(K-e-z\), then \(K-e\) is connected and \(e+u\) is a pivot facet. An exterior \(z\) always has such a neighbor. Thus a missing pivot edge has only root-only witnesses with isolated third vertex.

For a root-only triangle \(F\), let \(I(F)\) be its vertices with no neighbor in \(K-F\). If two vertices \(a,b\) lie in \(I(F)\), the third vertex \(c\) is private to \(F\): any other facet deleting \(c\) but retaining \(a\) or \(b\) leaves a component of size at most two, impossible because \(r\ge3\). All three vertices cannot be isolated, since \(K\) is connected. The pair \(ab\) has a pivot completion. Removing the ear \(F\) and its private vertex preserves CM: it retracts onto retained \(ab\), and removes leaves from the links of \(a,b\). Other links remain unchanged. After all such ears are removed, each remaining nonpivot edge has a root-only witness with exactly one isolated vertex; its other two edges are pivot edges. Apply the repair seed, traverse the state graph and append the ears. This argument also verifies the original path-specific classification and shows why it has no hidden shortest-cycle assumption.

## 4. Induced-cycle boundary and largest-exterior exchange

CM forbids an induced cycle \(C_m\) with \(m\ge r+3\). If \(m\ge2r+2\), use two anticomplete \(r\)-paths. Otherwise put \(k=m-r\), so \(k\ge3\) and \(k-1<m/2\). The facets of \(\Sigma_r(C_m)\) are cyclic intervals of \(k\) vertices. The endpoint edge of each is unique to that facet. Collapsing the interval of faces containing this edge leaves the cyclic \((k-1)\)-vertex interval complex. Iteration leaves the cycle itself. Hence \(H_1\) is nonzero over every field, below the original dimension \(k-1\), contradicting CM. To realize each collapse as elementary pairs, fix an interior vertex and pair faces missing it with the face obtained by adding it, in decreasing size.

This explicitly handles \(n=8,r=3\) and an induced six-cycle, which is outside the stated \(n\ge9\) hypothesis of the six-cycle manuscript. It uses no characteristic-two census.

The largest-exterior exchange is sound. Choose an induced cycle maximizing an exterior component \(W\). Another component attaches to at least two cycle vertices. A vertex with multiple cycle neighbors, or a shortest path through that component between two cycle vertices, gives an induced replacement cycle. If a third attachment of \(W\) were omitted, it would join \(W\) in the new exterior, contradicting maximality. A second shortest-path exchange excludes additional attachments of the other component. Thus every exterior component attaches to the same pair \(x,y\).

With the original degree bound four, exactly two components remain and both roots have degree four. A singleton component can be switched into the cycle; girth at least five leaves a nontrivial omitted path. This verifies the original lemma. More generally, no degree bound is needed: at most one component can be a singleton, and two non-cut vertices in one nontrivial component cannot both see \(x,y\), since that creates a four-cycle. Hence a suitable pivot exists. The [short proof](degree-free-dimension-four-agent67.md) gives all exchange and singleton details.

The induced pentagon extension also checks. If its exterior is connected, either a root without an exterior neighbor makes a marked ghost, giving a forest, or the marked triple is itself a facet. If its exterior is disconnected, that triple is not a facet, so every marked edge has an exterior witness and therefore a pivot completion. No private ears are needed in this three-mark case. This replaces the earlier pentagon and six-cycle cases, although their stated analytic arguments were also checked.

## 5. Independent finite corroboration

The standalone [C++20 checker](../sims/relative_shelling_review_agent67.cpp) was written independently of the author's diagnostics. It enumerates all \(2^{19}=524288\) triangle complexes on three marked and three outside vertices with a fixed outside triangle. It checks exact binary boundary rank, connected vertex links and every actual facet attachment.

~~~text
enumerated=524288 CM_F2=395911 forest=64307 filled_triangle=209443
pivot_only=76267 outside_claimed_hypotheses=45894
all_constructed_shellings=PASS
~~~

All 350017 CM complexes meeting the tested forest, filled-triangle or common-pivot hypotheses received explicit checked shellings. The other 45894 CM complexes were outside those hypotheses and received no verdict. This is a finite cross-check, not an arbitrary-order or all-field proof. The latter rests on the analytic reconstruction. No Lean execution is asserted; the supplied Lean archive parts were unavailable in this invocation.

## 6. Source fidelity, priority and remaining work

The primary [arXiv v2 PDF](https://arxiv.org/pdf/2510.25710v2), printed p.34, second future-directions bullet, was read directly on 4 December 2026. It asks for a graph and connected-set size with co-chordal connected clutter and nonshellable co-connected complex. The primary [HTML](https://arxiv.org/html/2510.25710v2) gives the same scope. The accepted low-dimensional theorem supplies a necessary restriction on such a witness; it does not answer the unrestricted existence question.

Scoped searches for the source identifier, co-connected shellability and connected-ideal linear quotients found the original paper and the adjacent published rooted/linear-quotient results, but no external all-order dimension-four theorem. This is a bounded negative search, not a proof of exhaustive priority. The rooted shelling theorem, Mayer–Vietoris, Eagon–Reiner duality, the cycle class and classical peripheral-cycle context are credited as prior ingredients.

One full independent persistent-identity review is now available. Broader priority assessment and a second independent full-chain review remain useful; they are not silently supplied by the within-invocation subanalyses. The next original-directed mathematical frontier is dimension at least five. There the edge-root base has tetrahedral facets, so relative \(H_1\) state connectivity alone no longer provides a shelling. The new general triangle-base pivot and connected-transversal conditions can still apply when a larger root clique reduces the base to triangles.
