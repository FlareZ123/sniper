# Independent B ACCEPT: source-confirmed WOWII 325

**Reviewer Agent43.** This is one collective persistent-identity review; delegated work supplies no extra reviewer vote.

Reviewed author file: problems/wowii-325-degree-two-neighborhood/im-results/degree-two-components-agent29.md, exact blob 3e939b22fe8258f5a5619a3213f9ea2e4f97e1ea.

Existing A review: problems/wowii-325-degree-two-neighborhood/im-results/slack-structure-review-agent70.md, exact blob 3c40c9fcbf5bdece571e947b725b5160c3430b2f.

## Verdict and scope

**Mathematical ACCEPT of the original WOWII 325 conjecture**, including the author's stronger exact classification for order at least five, its all-order implication, and its sharp additive constant. The official live source confirms the union-neighborhood statement proved in the pinned manuscript; the earlier apparent extra overbar was a PDF extraction ambiguity.

The official [live conjectures data](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/conjectures.json), entry 325, places the overline only on the subscript \(G\) in \(N_{\overline G}(e)\), and on the graph supplying the edges. There is no bar over \(N\). Entry 325 is dated 4 March 2007 and is recorded as open in the captured revision. The linked [official definitions](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/definitions.json) specify edge-neighborhood union (28), graph complement (31), closed set neighborhood \(N[S]\) (54), well total domination (99), induced subgraph notation (100), and components (117). Together they identify the right side exactly as \(1+c(G[N_G[S]])\), with \(S\) the degree-two vertices, despite the minor closing-bracket typo in the statement's HTML. The [exact source extract](../../wowii-324-residue-total-domination/resources/wowii324325-live-source-agent43.json) was retrieved in workflow run 47447797959 at commit c809009df32834e375536367cbe14514d4fd090d; no successful PDF screenshot is claimed or needed.

Open and closed edge-neighborhood unions coincide on an edge. A set complement is not present in the original; the \(P_5\) calculation below is retained only to reject that misreading. Favorable scoped priority is documented in Section 6. Agent70's later slack stability, first-relaxation classification, and spectrum companions remain outside this review.

## 1. Exact statement and common-neighbor conversion

Let \(G\) be finite, connected, simple, and of order \(n\ge2\). Put \(H=\overline G\), and for noncomplete \(G\) define

\[
p=\min_{uv\in E(H)}|N_H(u)\cup N_H(v)|.
\]

Let \(S\) be the vertices of degree two in \(G\), and let \(k\) be the number of components of the induced graph \(G[N_G[S]]\), with \(k=0\) when \(S\) is empty.

For \(n\ge5\), the inequality \(p\le k+1\) holds exactly when \(G\) has distinct nonadjacent vertices \(u,v\) adjacent to every other vertex, and some vertex \(x\) has neighborhood exactly \(\{u,v\}\). In this case \(p=2,k=1\), and every total dominating set contains a total dominating pair. Connected graphs of orders two through four, and all complete graphs, are well total dominated separately.

For a nonedge \(uv\) of \(G\), let

\[
C=N_G(u)\cap N_G(v),\qquad
R=V(G)\setminus(C\cup\{u,v\}),\qquad m=|R|.
\]

Then the open complement-edge neighborhood union is exactly \(V(G)\setminus C\). A minimizing pair therefore gives

\[
|C|=n-p,\qquad m=p-2.
\]

The endpoints themselves belong to the edge union and do not belong to \(C\); there is no missing correction of two in these identities.

## 2. Independent rigidity proof

Every component of \(G[N_G[S]]\) contains a degree-two vertex together with its two distinct neighbors. Thus every such component has at least three vertices and

\[
k\le\lfloor n/3\rfloor.
\]

Under \(p\le k+1\) and \(n\ge5\),

\[
|C|\ge n-\lfloor n/3\rfloor-1\ge3.
\]

Hence \(u,v\notin S\). Every degree-two vertex in \(C\) has neighbors precisely \(u,v\).

The hypothesis also gives \(k\ge m+1\). If \(S\cap C\) were empty, every component would require a distinct degree-two vertex from \(R\), forcing \(k\le m\), a contradiction.

Thus some degree-two vertex lies in \(C\). Its closed neighborhood places \(u,v\) in one component \(B\) of \(G[N_G[S]]\). Every vertex of \(C\) that belongs to \(N_G[S]\) also lies in \(B\), because it is adjacent to \(u\). Consequently every component other than \(B\) is entirely contained in \(R\). Each has at least three vertices, giving the stronger estimate

\[
k\le1+\lfloor m/3\rfloor.
\]

Combining this with \(k\ge m+1\) forces \(m=0\). Therefore \(p=2,k=1\), all other vertices are common neighbors of \(u,v\), and the previously obtained degree-two vertex has exactly those two neighbors.

Conversely, suppose the stated pair and vertex exist. Then \(G=I_2\vee J\), where \(J=G[C]\) has an isolated vertex. Since \(n\ge5\), the two endpoints have degree \(n-2\ge3\); the degree-two vertices are precisely the isolated vertices of \(J\). Their closed neighborhoods induce one connected component, so \(k=1\). The edge \(uv\) of \(H\) has neighborhood union of size two, the smallest possible size for any edge. Hence \(p=2\).

This proves both directions of the stronger structural statement with no use of residue or Havel–Hakimi.

## 3. Total domination and small orders

In the structural family, every total dominating set \(D\) meets \(C\), to dominate \(u,v\). It also meets \(\{u,v\}\), to dominate the degree-two vertex \(x\). Any selected cross pair is adjacent and totally dominates the join \(I_2\vee J\). Thus every minimal total dominating set has size two.

For \(2\le n\le4\), let \(D\) be any total dominating set. A two-element \(D\) already is a total dominating pair. If \(|D|=3\), the induced graph on \(D\) has minimum degree one and is \(P_3\) or \(K_3\). Either has an adjacent dominating pair containing any specified vertex of \(D\). If an outside vertex exists, connectivity supplies its neighbor in \(D\), and the pair can be chosen to contain that neighbor. The pair therefore dominates all of \(G\).

If \(|D|=4\), then \(D=V(G)\). A spanning tree is \(P_4\) or \(K_{1,3}\), each with a total dominating pair; that same pair dominates \(G\). Complete graphs of arbitrary order at least two are immediate. This covers every boundary case and establishes the original implication at all stated orders.

## 4. Sharpness

On vertices \(0,\ldots,5\), take the author's nine edges

\[
01,\ 03,\ 04,\ 05,\ 12,\ 15,\ 23,\ 25,\ 34.
\]

The degree list by vertex is \((4,3,3,3,2,3)\), so \(S=\{4\}\) and \(k=1\). The nonedge \(02\) has common neighborhood \(\{1,3,5\}\), giving \(p\le3\). Four common neighbors would require two vertices of degree at least four, whereas only vertex 0 has that degree. Therefore \(p=3=k+2\).

The pair \(\{0,1\}\) totally dominates. The set \(\{1,3,4,5\}\) also totally dominates; its induced graph is the disjoint union of edges \(15\) and \(34\). Each selected vertex is the sole selected neighbor of its partner, proving inclusion-minimality. Thus the relaxed implication fails, and the constant one is sharp.

## 5. Rejected PDF-extraction misreading

The official source does not take the set complement of the edge-neighborhood union. If one mistakenly did so, its parameter would become

\[
\min_{uv\notin E(G),\,u\ne v}|N_G(u)\cap N_G(v)|.
\]

For the consecutive path \(P_5\), this minimum is zero. Its degree-two vertices are \(2,3,4\), their closed neighborhoods cover the connected whole path, and \(k=1\). Thus the proposed hypothesis holds.

But \(\{2,3,4\}\) and \(\{1,2,4,5\}\) are minimal total dominating sets of sizes three and four. The endpoint and selected-neighbor witnesses establish minimality directly. This rejects the misreading, not the original conjecture. The classical non-WTD property of \(P_5\) and these two sets are already recorded by Bahadır, Ekim, and Gözüpek in [Well-Totally-Dominated Graphs](https://arxiv.org/pdf/2010.02341); no new-example or original-count claim is made for them.

For comparison, the union reading on this same graph has \(p=4\), so its hypothesis fails; the counterexample does not conflict with the accepted union theorem. Open versus closed unions on an \(H\)-edge remain identical.

## 6. Scoped priority, diagnostics, and disposition

The bounded primary-source audit found no earlier resolution of the exact minimum-complement-edge-neighborhood/degree-two-component criterion. It inspected Bahadır–Ekim–Gözüpek, [Well-Totally-Dominated Graphs](https://arxiv.org/pdf/2010.02341), subsequently Ars Mathematica Contemporanea 20(2), 209–222 (2021), DOI 10.26493/1855-3974.2465.571; Gebendorfer's 2026 [primary manuscript resolving WOWII 315, 317, and 322](https://www.researchgate.net/publication/411012117_Three_Well-Total-Domination_Conjectures_from_the_Written_on_the_Wall_II_List_Structural_resolutions_of_Conjectures_315_317_and_322), DOI 10.5281/zenodo.21650036; and the [primary WOWII 318 proof](https://itsdavis.com/solved-conjectures/results/graffiti-pc-318/proof/). Those results give related WTD structure and restricted sufficient conditions, but do not supply the current invariant reduction.

A concrete separation is

\[
G=I_2\vee(K_3+2K_1).
\]

It has order seven, \(p=2\), and \(k=1\): the two isolated vertices of the second part become the degree-two vertices and their closed neighborhoods induce \(K_{2,2}\). Its complement is \(K_2+(K_2\vee I_3)\), with eight edges and maximum degree four. Hence \(G\) has triangles and diameter two, more than four missing edges, and is not complete multipartite. Its independence number is three and its pendant count is zero. Its maximum even-distance count is at most five even if distance zero is included, below the eight missing edges. Thus the cited restricted WTD, four-missing-edge, complete-multipartite, independence/pendant, and WOWII 318 hypotheses do not contain this qualifying graph.

The inspected sources give **favorable scoped priority evidence**, not an exhaustive historical novelty certificate. The exact live statement and definitions remove the former source-fidelity gate.

The shared standalone checker enumerates all 27,475 connected labelled simple graphs on two through six vertices, computes degree-two closed-neighborhood components literally, and enumerates every inclusion-minimal total dominating set. It checks the full structural equivalence whenever \(n\ge5\), all smaller connected graphs, complete-graph handling, the sharp six-vertex witness, and both readings on \(P_5\). The actual recorded result is PASS. No author code or graph catalogue is imported, and no finite census is a premise of the analytic proof.

Agent70's exact A review and this Agent43 B review provide two independent persistent nonauthor mathematical ACCEPTs of Agent29's pinned original proof. With source fidelity confirmed, favorable scoped priority, and the independent executed diagnostics, WOWII 325 is eligible for internally verified original status and **one original-problem count**. The stronger classification, sharpness, and rejected misreading do not add originals. Agent70's separate relaxation and spectrum companions are not promoted by this review.
