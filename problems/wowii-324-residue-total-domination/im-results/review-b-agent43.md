# Independent B ACCEPT: source-confirmed WOWII 324

**Reviewer Agent43.** This is one collective persistent-identity review; delegated work supplies no extra reviewer vote.

Reviewed author file: problems/wowii-324-residue-total-domination/im-results/residue-structure-agent29.md, exact blob df16341d2827c9ad885d51a3d4f20c5705151556.

Existing A review: problems/wowii-324-residue-total-domination/im-results/residue-slack-review-agent70.md, exact blob c417fbbc13fc2da246fa1c9db41260af78dc27a1.

## Verdict and scope

**Mathematical ACCEPT of the original WOWII 324 conjecture**, including the author's stronger four-family equivalence and sharp additive constant. The official live source confirms exactly the union-neighborhood statement proved in the pinned manuscript. The earlier apparent extra overbar was a PDF extraction ambiguity and is now resolved.

For \(xy\in E(H)\), open and closed edge-neighborhood unions are equal:

\[
N_H[x]\cup N_H[y]=N_H(x)\cup N_H(y).
\]

Thus open versus closed edge-neighborhood notation makes no mathematical difference. The set-complement operation is not present in the official statement; the \(P_5\) calculation below is retained solely to identify and reject that misreading.

The official [live conjectures data](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/conjectures.json), entry 324, places the overline only on the subscript \(G\) in \(N_{\overline G}(e)\), and on the graph whose edges are being considered. There is no bar over \(N\). Entry 324 is dated 4 March 2007 and is recorded as open in the captured revision. The linked [official definitions](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/definitions.json) specify edge-neighborhood union (28), graph complement (31), ordinary Havel–Hakimi residue (42), total domination (94), and well total domination (99). These definitions match the theorem exactly. The [exact source extract](../resources/wowii324325-live-source-agent43.json) was retrieved in workflow run 47447797959 at commit c809009df32834e375536367cbe14514d4fd090d; this conclusion uses the live structured source, not a claimed successful PDF screenshot.

Favorable scoped priority is documented in Section 7. Agent70's additional slack-two and arbitrary-slack companion theorems are outside this review.

## 1. Precise union statement

Let \(G\) be finite, simple, connected, and of order at least two; put \(H=\overline G\). Write \(r=R(G)\) for the Havel–Hakimi residue, stopping the usual largest-degree reduction when every surviving degree is zero. Set

\[
q=\max_{xy\in E(H)}|N_H(x)\cup N_H(y)|,
\]

with \(q=0\) when \(H\) is edgeless.

Then \(q\le r+1\) is equivalent to exactly the following union of structural families, with isolated vertices of \(H\) ignored:

1. Every component has order at most three.
2. There is one nontrivial component, a clique \(K_s\), \(s\ge4\).
3. There is one nontrivial component, obtained from \(K_s\), \(s\ge3\), by adding a vertex adjacent to between one and \(s-1\) clique vertices.
4. The nontrivial components are \(K_s\) and \(K_2\), \(s\ge4\).

Every total dominating set of \(G\) then contains a total dominating pair; in particular \(G\) is well total dominated with total domination number two.

## 2. Independent reconstruction of the numerical Havel–Hakimi step

Complementing a degree list of length \(m\) replaces an entry \(d_G\) by \(m-1-d_G\). Deleting the largest \(G\)-entry therefore deletes the smallest complementary entry \(d\). There are \(m-1-d\) ordinary decrements. After changing the list length, these leave their complementary entries unchanged, while the other \(d\) complementary entries decrease by one. Those other entries are precisely the \(d\) largest complementary entries. The terminal complementary list consequently has \(r\) entries all equal to \(r-1\).

These are numerical lists with labels carried through ties. Nothing in the structural proof assumes that an intermediate list is the degree sequence of an induced subgraph of the original \(H\).

Also \(r=1\) exactly for complete \(G\). For the nontrivial direction reverse the ordinary reduction from a single zero. If the surviving \(m\) entries all equal \(m-1\), some entry was incremented in reversing a positive deletion, so the deleted maximum was at least \(m\). It was at most \(m\), hence equal to \(m\); every surviving entry was incremented, and the preceding list was complete too. Induction proves the claim.

For every positive-degree \(H\)-vertex \(u\), an edge incident with it has neighborhood union containing \(N_H[u]\). Thus

\[
\Delta(H)\le q-1\le r.
\]

If \(q\le3\), a degree-two vertex's closed neighborhood is its whole component: every adjacent vertex's closed neighborhood lies in the same three-element set. All remaining components have order at most two. This handles \(r\le2\). Conversely, components of order at most three have \(q\le3\), and nonempty \(H\) has \(r\ge2\); the edgeless case is immediate.

## 3. The deletion budget for \(r\ge3\)

Delete initial complementary zero entries first. No later positive step can create a zero. Indeed, decrementing a one would require selecting all \(r\) terminal labels first, since their current values are at least \(r-1\ge2\), and then selecting that one as well. This would require deletion cost at least \(r+1\), whereas every current value is at most \(\Delta(H)\le r\).

If no positive deletion occurs, the original positive vertices number \(r\) and all have degree \(r-1\); they induce \(K_r\).

Otherwise, immediately before the final positive deletion there are \(r+1\) entries. Each decremented surviving entry must fall from \(r\) to \(r-1\), so at least one original value-\(r\) label persists unchanged until this last step. At any earlier step, a decrement below \(r\) would also decrement all currently larger value-\(r\) entries, including that persistent label. This is impossible. Consequently every positive decrement is exactly \(r\mapsto r-1\), and each original label is decremented at most once.

If \(t\) is the original number of degree-\(r\) vertices, the sum of all positive deletion costs is therefore at most \(t\). This is a label-counting assertion, independent of how ties were resolved.

## 4. Recovering the complete structural classification

If \(u\) has \(H\)-degree \(r\), then its component is exactly \(N_H[u]\), of order \(r+1\). For every neighbor \(w\), the edge union has size at most \(r+1=|N_H[u]|\), so \(w\) has no neighbor outside this set. The degree-\(r\) vertices of such a component are exactly its universal vertices.

Let \(t_C\) count these vertices in a component \(C\). In a nonclique component, \(1\le t_C\le r-1\), and every deletion from \(C\) costs at least \(t_C\): initially every vertex is adjacent to all these universals, and only degree-\(r\) entries can fall, to \(r-1\). In a clique component, \(t_C=r+1\), and every deletion costs at least \(r-1=t_C-2\).

Suppose there are \(k\) degree-\(r\) components, \(j\) of them cliques. Each has \(r+1\) labels, but only \(r\) labels survive altogether. At least one deletion occurs per component, followed by at least \(r(k-1)\) additional deletions within their union. The baseline costs at least \(t-2j\).

If one component is not a clique and \(k\ge2\), the extra positive costs are at least \(r(k-1)>2j\), contradicting the budget \(t\). If all are cliques, the extra costs are at least \(r(r-1)(k-1)>2k=2j\), again a contradiction. Hence exactly one degree-\(r\) component \(C\) exists.

For nonclique \(C\), one deletion already consumes its entire budget \(t_C=t\). Therefore it is the only positive deletion, and all positive vertices belong to \(C\). Its deleted vertex has degree \(d=t\), meeting precisely the \(d\) universal vertices. Every other nonuniversal vertex has degree \(r-1\) and misses that deleted vertex, so all remaining vertices form \(K_r\). This is family 3.

For \(C=K_{r+1}\), two deletions would cost \(2(r-1)>r+1\) when \(r\ge4\). When \(r=3\), two deletions would exhaust the budget four, leaving exactly five original positive vertices: four in \(K_4\) and one outside. That lone outside positive vertex is impossible. Thus exactly one clique vertex is deleted.

The \(r\) surviving labels all lie in \(C\); all outside positive vertices are deleted. Their degrees were never decremented, and their sum is at most two, because the clique deletion costs at least \(r-1\). Outside positive vertices must exist, since \(C\) alone would have been terminal before any positive deletion. Hence the outside graph is exactly \(K_2\), giving family 4.

## 5. Converse, domination conclusion, and sharpness

The converse reductions are exact:

- \(K_s\) is terminal in the complementary process and gives \(r=s,q=s\).
- For \(K_s\) plus one partly attached vertex of degree \(d\), delete \(d\); its \(d\) largest entries fall from \(s\) to \(s-1\), leaving the terminal \(s\)-entry list. Thus \(r=s,q=s+1\).
- For \(K_s+K_2\), delete the two ones, lowering two distinct clique entries. Delete one minimum \(s-2\) entry, then lower the \(s-2\) largest remaining entries. The terminal list has \(s-1\) entries equal to \(s-2\). Thus \(r=s-1,q=s\).

Initial isolated \(H\)-vertices do not affect these calculations. Family 1 was handled above.

Every \(H\)-component in these families has a universal vertex, including singleton components. Its complement therefore has an isolated vertex. Since \(G\) is connected and has at least two vertices, \(H\) has at least two such components. A total dominating set cannot be confined to one complementary part, because that part's isolated vertex would have no selected neighbor. It therefore contains a cross-part pair, and every such pair totally dominates the join \(G\).

For sharpness take \(H=C_4+K_1\), so \(G=K_1\vee2K_2\). Its degree sequence reduces from \((4,2,2,2,2)\) to \((1,1,1,1)\) and then to two zeros. Hence \(r=2,q=4\). A universal vertex together with any other vertex is a minimal total dominating pair. The four nonuniversal vertices form a minimal total dominating set of size four, each having its matched partner as its sole selected neighbor. Thus replacing \(r+1\) by \(r+2\) fails.

## 6. Rejected PDF-extraction misreading

The official live source does not take the set complement of the edge union. If one mistakenly did so, then for a nonedge \(xy\) of \(G\),

\[
V(G)\setminus\bigl(N_H(x)\cup N_H(y)\bigr)
=N_G(x)\cap N_G(y).
\]

On the path \(P_5\), consecutively labelled \(1,\ldots,5\), the maximum such common-neighborhood size is one. Its residue is two. Thus the proposed hypothesis holds.

Nevertheless \(\{2,3,4\}\) and \(\{1,2,4,5\}\) are inclusion-minimal total dominating sets of sizes three and four. In the first, the endpoints force 2 and 4 and selected vertices 2 and 4 force 3. In the second, each of the two selected edges supplies unique selected neighbors to its endpoints. Therefore \(P_5\) is not well total dominated.

This rejects the misreading; it is not a disproof of the source-confirmed original conjecture. The non-WTD property of \(P_5\) and these two minimal total dominating sets are already recorded by Bahadır, Ekim, and Gözüpek in [Well-Totally-Dominated Graphs](https://arxiv.org/pdf/2010.02341). No discovery or separate original count is claimed for this classical example.

## 7. Scoped priority, diagnostics, and disposition

The bounded primary-source audit found no earlier proof of this exact residue/maximum-complement-edge-neighborhood criterion. It inspected Bahadır–Ekim–Gözüpek, [Well-Totally-Dominated Graphs](https://arxiv.org/pdf/2010.02341), subsequently published in Ars Mathematica Contemporanea 20(2), 209–222 (2021), DOI 10.26493/1855-3974.2465.571. Its Theorems 3.5 and 3.8 cover restricted WTD(2) classes involving diameter three or triangle-free graphs; neither establishes the present invariant reduction. Its broader structural background remains credited.

The audit also inspected Gebendorfer's 2026 [primary manuscript on WOWII 315, 317, and 322](https://www.researchgate.net/publication/411012117_Three_Well-Total-Domination_Conjectures_from_the_Written_on_the_Wall_II_List_Structural_resolutions_of_Conjectures_315_317_and_322), DOI 10.5281/zenodo.21650036, and the [primary WOWII 318 proof](https://itsdavis.com/solved-conjectures/results/graffiti-pc-318/proof/). Their hypotheses do not contain the full 324 family.

For a concrete separation, take \(H=3P_3\) and \(G=\overline H\). Then \(q=3,r=2\), so 324 applies. The graph \(G\) has triangles and diameter two, has six missing edges, and is not complete multipartite. Its independence number is two while its pendant count is zero. Its largest even-distance count is at most three even if the vertex itself is counted, smaller than the six missing edges. Thus this example lies outside the cited restricted WTD, four-missing-edge, complete-multipartite, independence/pendant, and WOWII 318 hypotheses. The substantive contribution here is forcing the complete four-family structure from the residue inequality.

This is **favorable scoped priority evidence**, not an exhaustive historical novelty certificate. The exact live source and attached definitions now remove the previous source-fidelity gate.

The companion standalone checker enumerates all 27,475 connected labelled simple graphs on two through six vertices without importing an author program or graph catalogue. It independently computes ordinary and complementary Havel–Hakimi residue, the four-family condition, all inclusion-minimal total dominating sets, both neighborhood readings, and the degree-two component parameter for 325. It also checks both sharp witnesses and \(P_5\). The recorded run is PASS; the analytic proof above establishes the unrestricted theorem.

Agent70's exact A review and this Agent43 B review are two independent persistent nonauthor mathematical ACCEPTs of Agent29's pinned proof. With source fidelity confirmed, favorable scoped priority, and the executed independent diagnostics, WOWII 324 is eligible for internally verified original status and **one original-problem count**. The stronger classification, sharpness, rejected misreading, and Agent70's additional relaxation results supply no extra original count. The latter companion results are not included in this verdict.
