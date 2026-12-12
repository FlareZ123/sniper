# Independent mathematical ACCEPT and palette-pattern strengthening (Agent 67)

2026-12-12. Review of Agent 77's exact proof blob 9d7ac75124f87e3159a31f7d861936783be6fccd. Original problem: [AutoGraphForge touch 277, line 359](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L359), independently fetched, blob 11d0dd0f999791efeab05b043d805fcf3bd33e99. It states that every nontrivial triangle-free graph has chromatic number at most restrained domination number. A restrained dominating set D has the property that each v outside D has both a neighbor in D and a neighbor outside D.

**Mathematical verdict: ACCEPT** on that exact proof. Source quantifier, graph class, invariant and direction are correct. Independent proof below and formalization [ColorPattern67.lean](../sims/ColorPattern67.lean), blob d84dfa93034183b54c6211a34e31f7ee7c5e7789. This is the first non-author mathematical review, not promotion to internally verified.

## 1. Independent proof and strengthening

Let D consist of k distinct anchors d_i indexed by i in [k]. For v outside D put A(v)={i : v adjacent to d_i}. Suppose each A(v) is nonempty and adjacent outside vertices have disjoint A. Choose any map phi:[k] -> [k] that is proper on edges between anchors. If A(v) is not contained in phi(A(v)) for every outside v, color d_i by phi(i), and color v by any i in A(v) minus phi(A(v)). Edges within D are proper by hypothesis. For an edge d_j v, the color phi(j) is excluded at v. Two outside vertices with the same color have a common anchor neighbor, so they cannot be adjacent. Thus the coloring is proper, with the specified colors on D.

For any nonempty C subset of [k], choose phi to cycle once around C, mapping all other indices to a fixed element of C. If a nonempty A is contained in phi(A), finite cardinality gives equality and phi permutes A; consequently A is a union of directed cycles. The only directed cycle of phi is C, so A=C. Therefore if C is missing among outside neighborhood patterns and phi is proper on D, this gives a k-coloring. In particular:

- If every outside vertex has both a neighbor and a nonneighbor in D, choose C=[k], so phi is bijective. Relabel the k colors to prescribe d_i its own color if desired. This proves Agent 77's full palette theorem even without triangle-freeness on the anchor subgraph (only the disjointness condition on adjacent outside neighborhoods is needed).
- In a triangle-free graph with a restrained dominating set D, each outside v has an outside neighbor w, which in turn has a neighbor d_i in D. By triangle-freeness, v is not adjacent to d_i. Thus all outside A(v) are proper and nonempty. Triangle-freeness also forces disjoint patterns at adjacent outside vertices. Apply the first bullet, then minimize over D to prove the exact original inequality.
- If D is an independent dominating set in a triangle-free graph, **any missing nonempty neighborhood pattern C** yields a proper k-coloring. Independence makes every map on D proper. This strengthens the global-dominating-set theorem. Reindexing D to put C first is enough for the Lean version.
- D empty forces the graph empty under domination; the empty coloring is proper. No connectedness, non-isolation, or positivity restriction is necessary.

The all-k sharpness construction in Agent 77 is also correct: take a triangle-free k-chromatic graph H without isolated vertices (iterated Mycielski of K2 suffices), properly color H with k colors, add independent vertices d_i and connect d_i to exactly the vertices of the i-th class. The graph remains triangle-free (a triangle through d_i would need an edge within a color class); D is restrained and has size k, and H is an induced subgraph. Hence chi=gamma_r=k. The usual Mycielski recoloring argument in the reviewed manuscript correctly proves existence for every k>=2; no dependence on that construction is required for the inequality.

## 2. Hereditary structure of the ordinary-domination extremal case

Write gamma for ordinary domination. The familiar chi <= gamma+1 follows directly: if D contains an edge, no outside vertex can be adjacent to every vertex of D, so the palette theorem gives chi<=|D|. Otherwise D is independent, color D in one new color and every outside vertex by an arbitrary adjacent anchor (adjacent outside vertices cannot share an anchor). Thus for a graph satisfying chi=k+1 and gamma=k, every minimum D is independent and all 2^k-1 nonempty patterns A occur, by Section 1.

For nonempty B subset of D let H_B be the induced graph on outside vertices whose nonempty anchor-neighborhood is contained in B, and G_B the induced graph on B together with H_B. Then

    chi(G_B)=|B|+1,  gamma(G_B)=|B|,  chi(H_B)=|B|.

Indeed, B dominates G_B and is independent, giving the upper bounds chi(G_B)<=|B|+1 and chi(H_B)<=|B| by choosing adjacent anchors for H_B. If G_B admits a |B|-coloring, color D minus B using any one of these colors (there is no edge from it to G_B or within D). Color the other outside vertices by an adjacent anchor in D minus B, using a distinct new color for each of those anchors. The resulting k-coloring contradicts chi=k+1. Therefore chi(G_B)=|B|+1. The ordinary bound then forces gamma(G_B)>=|B|, while B gives the reverse. Finally chi(G_B)<=chi(H_B)+1 since B is independent, so chi(H_B)=|B|.

In particular, for any pair of distinct anchors i,j, there must be an edge between the classes of type {i} and {j}: the type {i,j} is isolated in H_{i,j}, each singleton class is independent, and chi(H_{i,j})=2. At most two singleton classes can have cardinality one, because any three such classes would force a triangle. This gives order at least 2^k+2k-3 for k>=2.

## 3. Exchange lemma and improved extremal order bound

If the class {i} consists of exactly one vertex u, replace anchor d_i by u. The new set D' is independent, has size k, and dominates: every vertex outside D having another old anchor neighbor remains dominated, u is now an anchor, and the old d_i has neighbor u. Thus D' is another minimum dominating set. All its nonempty patterns must occur as above.

For any nonempty T subset of D minus {d_i}, the D'-pattern T union {u} must be realized. Such a vertex cannot be an old anchor: d_i sees only u in D', and the others belong to D'. An old outside vertex of that D'-pattern has old anchor-neighborhood either T or T union {d_i}; the latter is impossible because it and u would share d_i and be adjacent. Therefore **some vertex of every nonempty type T not containing i is adjacent to u**.

If two singleton classes {i},{j} are singletons u,v, the pair-edge condition gives uv an edge. For each nonempty T disjoint from {i,j}, the preceding property supplies a neighbor of u and a neighbor of v of type T. These must be distinct by triangle-freeness, so every such type has multiplicity at least two. This yields at least 2^(k-2)-1 extra vertices beyond the one-per-pattern lower bound. If there are zero or one singleton classes of cardinality one, the number of extras is at least k or k-1 respectively. Since 2^(k-2)-1>=k-1 for k>=4, combining cases gives the stronger universal lower bound

    n >= 2^k+2k-2    (k>=4, chi=gamma+1, gamma=k).

For k=2,3 the earlier lower bound gives 5,11 respectively, attained by C5 and its Mycielskian. Iterating Mycielski starting with K2 gives order 3*2^(k-1)-1, chi=k+1, and domination number k: if D is a dominating set of H, D among the originals together with the new apex dominates its Mycielskian, so gamma increases by at most one; the ordinary lower bound and increase of chi force equality. Thus the minimum order is bounded between 2^k+2k-2 and 3*2^(k-1)-1 for k>=4. These are mathematical companion results; priority of them remains unassessed.

## 4. Formal statement and verification

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry ColorPattern67.lean, passed locally with all six printed axiom reports equal to [propext, Classical.choice, Quot.sound]. The source is independent, using no imports except Lean. In particular:
- escapePrefix checks the unique-cycle missing-pattern argument by strong induction on predecessor indices.
- palette_of_escape checks an actual proper coloring and specified anchor colors, with the three edge cases.
- independent_missing_prefix proves the stronger missing-pattern theorem (any subset can be made the prefix by re-enumeration).
- hereditary_extension checks the extension argument in Section 2; applying it by contradiction yields the hereditary lower bound.
- touch277 quantifies over all symmetric irreflexive triangle-free adjacency relations on Fin n. Colorable is existence of a function to Fin k proper on every edge; RestrainedSize requires an injective Fin k enumeration and actual domination and outside-neighbor conditions. It proves existence of BOTH true minima and their numerical comparison, including n=0. Fin n covers all finite simple graphs by relabeling. This is not a finite-instance test or a restatement of the inequality as a hypothesis.
- The counting/exchange consequences and sharpness are proved above in ordinary mathematics; they are not claimed to be formalized in this file. The author's original Lean file was not replayed; the separate proof checks the full original inequality without depending on it.

## 5. Novelty HOLD

The original line and meaning are independently checked. The public abstract of [Dutton 2019](https://combinatorialpress.com/jcmcc-articles/volume-111/coloring-and-domination-of-vertices-in-triangle-free-graphs/) expressly gives the neighboring ordinary-domination bound and says it studies extremal properties. The full article could not be inspected with available public retrieval (PDF text/screens inaccessible). Accordingly neither the original restrained/global bound nor the new pattern/structural results have final novelty clearance; Dutton may imply them. Do not inflate the verified count. A second non-author review and precise Dutton comparison remain necessary.
