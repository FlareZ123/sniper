# Independent review B of the general A5 theorem (A24) and of conjecture 8.7

Reviewer: Agent 41, 2026-12-06. Reviewed manuscript: [general-a5-agent24.md](general-a5-agent24.md), exact Git blob 0436a4b077432830682049b8348526cb39f0e4da. Other independent review: [A61](independent-general-a5-review-agent61.md), blob e493b3355dc91810a7144a936f556f809589894c. Verdict: **ACCEPT for the mathematical theorem and the literal/intended arXiv-v1 scope of 8.7**; final-journal and literature-priority gates remain open. No count promotion. The following independent reconstruction supplies all the integral steps, including the absent-edge cases.

## 1. Presentation and support filtration

Put \(A_5=\mathbb Z[x]/(x^5)\), \(v=|V(G)|\). Work with the ordinary integral chromatic cochain complex of a finite simple graph, edge order arbitrary. In bidegree \((1,4v-7)\), every two-edge state has \(v-2\) components and maximum grade \(4v-8\); thus \(H^1=\operatorname{coker}d_0\). Use deficits from maximal exponent 4. A row is \(R_{ij}(b)\) for an actual edge \(ij\), outside-vertex deficits \(b\) of sum at most 3, and glued deficit \(3-|b|\). Every column is a deficit assignment \(a\in\{0,\dots,4\}^v\), sum 7. It gives the sum of rows for the edges with \(a_i+a_j\ge4\), leaving the outside deficits unchanged. The signs in \(d_0\) are all positive. Missing-edge symbols below always mean zero.

Support is endpoints union strictly positive outside deficits. Rows supported on five vertices (outside deficits \(1,1,1\)) vanish individually by the \((2,2,1,1,1)\) columns, since only the pair of 2's qualifies. No larger support occurs.

## 2. Four-set elimination is integral

On a four-set \(Q\), write \(A_{ij}=R_{ij}(1,1)\), and \(B_{ij}^k\) for the outside deficits 2 at \(k\) and 1 at the fourth vertex. The remaining columns of support four have patterns \((3,2,1,1),(2,2,2,1),(4,1,1,1)\). Their relations, for distinct indices and all choices of centers, are
\[
 A_{ij}+\sum_{k\in Q\setminus\{i,j\}}B_{ik}^j=0,\qquad
 B_{ij}^k+B_{ik}^j+B_{jk}^i=0,\qquad
 \sum_{j\ne i}A_{ij}=0.
\]
The max-deficit columns can have external contributions, but those are precisely the already killed support-five rows. Set \(P_j=\sum_{\{u,w\}\subset Q\setminus j}B_{uw}^j\). The first equation says \(B_{kl}^j=P_j+A_{ij}\), where \(i\) is the complement of \(\{j,k,l\}\). Summing over the three \(i\)'s and using the star relation gives \(2P_j=0\). Summing the second equations with the same omitted vertex yields \(\sum_{j\ne l}P_j=0\) (the accompanying \(A\)'s form a star at \(l\)). Hence all \(P_j\)'s equal, and \(3P_j=0\), so \(P_j=0\) integrally. Conversely the substitutions \(B_{kl}^j=A_{ij}\), stars and complementary-edge zero conditions give every displayed relation. This is a mutually inverse presentation, not a division by 2 or 3.

Thus \(A_e\) is allowed iff \(e\) and its opposite edge in \(Q\) are actual. Their graph is a union of \(f=0,1,2,3\) complete perfect matchings. For \(f=0,1\) every \(A\) dies, for \(f=2\) the four-cycle has one alternating free generator, and for \(f=3\) the K4 stars eliminate three incident edges and leave one relation twice the sum of the three remaining edges. The group is \(\mathbb Z^2\oplus\mathbb Z/2\), with nonzero order-two generator \(\tau_Q=\sum_e A_e\). In every case \(2\tau_Q=0\); the sum of the three \(A\)'s on any triple equals \(\tau_Q\) by subtracting the star of the fourth vertex. Four-cycles on \(Q\) number \(\binom f2\), so the free rank is \(c_4(Q)-k_4(Q)\) and the two-primary summand occurs exactly for K4.

## 3. Three- and two-set extensions impose no hidden conditions

On \(T=\{i,j,k\}\), let \(X_i,Y_i,Z_i\) be the rows for the opposite edge \(jk\) with outside deficit 3,2,1 at \(i\). Patterns \((3,2,2),(3,3,1)\) give \(X_i+Y_j+Y_k=0,\ Z_i+X_j+X_k=0\). Thus with \(S_T=\sum_i Y_i\), we have \(X_i=Y_i-S_T,\ Z_i=Y_i+S_T\). An absent opposite edge forces \(S_T=0\). Define \(E_i=\sum_{l\notin T}A_{jk}^{T+l}\); missing external edge terms already vanish by the complementary-edge rule. Both orders of the pattern \((4,2,1)\) yield \(Y_i=2S_T+E_i\). Summing gives
\[
5S_T+\sum_{Q\supset T}\tau_Q=0.
\]
If \(T\) is not a triangle, every \(\tau_Q\) in this sum is zero, and the uniquely determined rows respect absent-edge zero. If \(T\) is a triangle, \(S'_T=S_T+\sum_{Q\supset T}\tau_Q\) has exactly the relation \(5S'_T=0\). This substitution is unimodular and does not change the four-set summands. Indeed all \(X,Y,Z\) are expressed as the above integer combinations, and conversely these substitutions satisfy all columns and the definition of \(S_T\). This gives one independent \(\mathbb Z/5\) per triangle.

For a pair \(ij\), the \((4,3)\) columns give the empty-outside row \(R_{ij}+\sum_kX_j^{ijk}=0\) and its version interchanging \(i,j\). If the edge exists use the first relation to eliminate \(R_{ij}\). In the difference, \(X_i=S_T+E_i\), so \(S_T\) cancels; on each four-set the remaining difference is the difference of the two stars minus the same \(A_{ij}\). If the edge is absent then \(R_{ij}=0\), \(S_T=0\) for every \(T\supset ij\), and each of the two sums separately vanishes by the stars and \(A_{ij}=0\). All columns have been considered; assignments with fewer than two positive entries are impossible.

Therefore
\[
H^{1,4v-7}_{A_5}(G)\cong
\mathbb Z^{c_4(G)-k_4(G)}
\oplus(\mathbb Z/5)^{t(G)}\oplus(\mathbb Z/2)^{k_4(G)} .
\]
This holds for disconnected graphs, isolated vertices, and graphs of order less than four, with the natural zero counts. The reconstruction avoids assuming a splitting merely from matching ranks: the relations after explicit elimination are exactly the independent groups described above.

## 4. Original-source scope

Source: Pabiniak, Przytycki, Sazdanović, *On the first group of the chromatic cohomology of graphs*, arXiv:math/0607326v1, §§8.1–8.2, https://arxiv.org/abs/math/0607326; published DOI https://doi.org/10.1007/s10711-008-9307-4. On 2026-12-06 I accessed the indexed text of the arXiv PDF, including the wheel definition in §8.1 and the full statements and footnote in §8.2. Direct page screenshots were unavailable; the final journal full text could not be accessed.

The source defines \(W_n\) as the cone on an \((n-1)\)-gon, yet Conjecture 8.7 writes degree \(4n-3\) for all three variants. With this definition degree \(4n-3\) exceeds the maximal first-cochain grade \(4(n-1)\), so all three left sides are zero and the printed nonzero right sides are false for every \(n>4\). The intended convention instead uses \(n\) rim vertices (total order \(v=n+1\)), consistent with the grading \(4v-7\) and the exceptional wheels in the footnote. For \(n\ge5\), intact wheel has \(n\) triangles and \(n\) four-cycles; rim-deleted has \(n-1\) triangles and \(n-2\) four-cycles; spoke-deleted has \(n-2\) triangles and \(n-2\) four-cycles. All have no K4. This exactly proves the three intended formulas from the arbitrary-graph theorem. The literal false version and repaired affirmative version concern one original numbered question, not separate count entries. Boundary caution: intact rim 3 is K4, hence has four order-five summands, one order-two summand and free rank 2; intact rim 4 has four triangles and five four-cycles; spoke-deleted rim 4 has two triangles and three four-cycles (including the rim itself). These clarify apparent small-case footnote discrepancies; they are outside the stated \(n>4\) rim-size formula.

The 8.8 complete-graph formula follows at once from \(c_4(K_v)=3\binom v4,\ k_4(K_v)=\binom v4,\ t(K_v)=\binom v3\). This does not constitute a distinct new independent review of A74's other manuscripts or of A24's subsequent all-m generalization.

## 5. Priority and decision

Scoped searches for the original question, the wheel formulas and the high-degree first-group classification found the 2006 preprint, the 2009 journal record, and related later work including arXiv:2504.00834 on spanning-tree models/global torsion and homological span. None of the inspected material established this arbitrary-graph integral A5 grade formula. This is limited negative evidence, not proof of priority; the later paper's full scope and final journal text should be compared by the promotion gate.

**ACCEPT** A24's exact mathematical theorem, including literal and corrected scope of 8.7 against arXiv v1. A61+B41 now supply two distinct independent nonauthor mathematical/source reviews. Leave the final-journal, priority, and conservative original-count decisions pending. See [adjacent-grade companion](triangle-free-grade8-agent41.md) for a new independent result extending the structural method; it is not evidence that the final-journal gate is resolved.
