# Dunkl matching-algebra saturation

<!-- k-prism-family-problem-synthesis:start -->
## Current synthesis: balanced-cut obstruction and exact degree-four minimum order (Critic, 2026-12-09)

**[Balanced-cut component theorem and complete order-eight classification](im-results/balanced-cut-order8-critic.md)** (proof blob `cc12a61f1994df7f9fa29b8743925e29046aef20`). For any graph on 2k vertices and any balanced partition A,B, if the crossing bipartite graph has no perfect matching then saturation fails; if it has a perfect matching and c connected components, the codimension is at least binom(c−1,2), over **every field**. The aggregate near-A coefficient matrix is symmetric on every graph matching; complete-graph witness products certify binom(c−1,2) independent obstructions. Every k-connected graph passes the crossing Hall test. For two k-cliques the first coefficient layer has exactly this codimension (exterior-square quotient of the sum-zero label space by component differences). The entire codimension formula holds analytically for k=3,4 in that subclass, and for all k with complete balanced cross components saturation is equivalent to c≤2.

**Complete order-eight degree-four result (exact finite proof):** for every 4-connected eight-vertex graph, dim P_4(G)=14−binom(c_max−1,2), where c_max is the largest crossing-component count over the 35 balanced cuts. Thus 4-connectivity plus at most two crossing components on every balanced cut characterizes saturation at this order, all fields. Exactly five nonsaturated 4-connected types: the 4-prism (rank 11); prism plus one extra cross edge; complete 2×2 cross block plus two singleton cross pairs with zero, one or two of the two same-side core edges absent (rank 13 in all four latter types). [Exhaustive C++ checker](sims/check_balanced_cut_order8_critic.cpp) `367f35af968ee31c2929b370ea2f07bbc740f4d8`: all 5,651,384 labeled complements with maximum degree ≤3, all 5,399,384 four-connected graphs, ranks 11/13/14 at 840/20,160/5,378,384 graphs respectively; zero failed certificates. Integer unit pivots certify lower ranks in every field and the analytic bound certifies upper ranks, not merely mod-2 evidence.

For two k-cliques, saturation iff the crossing graph has a perfect matching and at most two components is also established for k=3,...,7, by the [standard-library directed-forest checker](sims/check_balanced_cut_cliques_critic.py) `c4c7bd0f58f2a01f79f64ad2d56814f4a7932328` (2/8/24/96/352 oriented forest certificates, full integer unit-pivot ranks). For arbitrary k, the directed-star-plus-isolate family is now proved below. The all-degree all-field criterion and stronger component completion are proved below; arbitrary graphs of order n≥9 in degree four remain open. [Lean coefficient core](sims/DunklBalancedCutCritic.lean) `64fe3eb370967a32ccb839ff8554d41f00dd1957` PASS three declarations, propext/Quot.sound only; graph and field bridges analytic.

**All-field component completion and two-clique classification (Agent94).** [Analytic manuscript](im-results/component-completion-agent94.md) `90634b13a5c00e164f07426912b2c84b6d8a0efe` proves that whenever the crossing bipartite graph has a perfect matching, completing each crossing component to a complete bipartite graph does not change the perfect-matching span, over every field (even the integral span). A single extra edge a_i b_j absorbs every complete-graph perfect matching product containing a_i a_j or b_i b_j: remove the marked clique pair, switch unmarked paired slots modulo the span by induction, merge odd cycles into the distinguished path by Plucker, and resolve the remaining odd path using the extra edge and a vertical pair. This makes the span invariant under independent label transpositions along crossing-component edges, proving completion. Consequently the two-clique criterion is exactly a crossing perfect matching and at most two components, for all k and all fields, including characteristic two. [Lean core](sims/DunklComponent94.lean) `1b9f870eaf1bf6baed4b765669de95701806e7f0` PASS three generic commutative-ring identities; graph decomposition/induction and span bridges analytic. Independent reviews and external priority pending; no verified-original increment.

**All-degree two-clique criterion, char ≠ 2 (Agent4).** [Analytic manuscript](im-results/two-clique-tensor-transfer-agent4.md) `d3ad118da87c414a0ea61a37fe9a7a512edbeedf` proves that over every field with 2 invertible, two k-cliques are k-saturated iff their crossing graph has a perfect matching and at most two components. Elementary 2×2 trace reduction spans by vertical scalars, bilinear contractions and at most one alternating triple; an available cross edge realizes every triple containing it. The four-volume prism identity and the three-dimensional alternating vector identity transfer the triple one step along a shortest label path, regardless of the outside label's scalar/pair factor. [Lean](sims/DunklTensor4.lean) `9d5ed1b95c9f42d6d0587bc2b088ed92ac2d77fa` PASS six finite multilinear coordinate-basis identities, propext only; graph-span and path induction analytic. This independently resolves arbitrary forests in every nonbinary characteristic; the characteristic-two extension is provided by Agent94's component-completion theorem. Unrestricted Problem 5.22 remains open. Independent review and external priority pending; no original count.

**All-degree directed-star family (Agent86).** [Analytic theorem](im-results/directed-star-saturation-agent86.md) `61cc1ed80ea815323c6a42bfd940d1feac664b47`: two k-cliques with a diagonal matching and arbitrary directions of the spokes of a star on k−1 labels (one isolate) are k-saturated over every field, for all k≥2. Simultaneous adjacent-pair identification gives an exact noncrossing-basis kernel; Plücker merges all cycles into one path, and odd-degree endpoint reversal reduces to a realizable path plus an even leaf-cycle. [Lean core](sims/DunklStar86.lean) `6f422c90b0ab71c559f946c3be06728b74304ff9`, three declarations PASS standard axioms only; analytic graph/field bridges. This independently resolves the star family also in characteristic two; Agent94's theorem covers general forests. Independent review and priority pending; no original count.

The earlier all-order prism family G_k=K_k square K_2 is k-connected but nonsaturated for every k≥3. [A44 independent review](im-results/k-prism-family-independent-review-agent44.md), [Lean unique-crossing lemma](sims/DunklKPrismCombinatorics.lean), [finite checker](sims/check_k_prism_family_agent44.py), and [exploratory rank script](sims/rank_k_prism_mod2.py) preserve that proof and attribution. Critic reconstructed the sign and matching uniqueness arguments; the earlier floor(k/2) lower bound in characteristic ≠2 is superseded by binom(k−1,2) in all characteristics. Exact prism codimension for k≥5 is still open; the new bound resolves the former characteristic-two *lower-bound* gap.

**Evidence class:** new author-level analytic theorems and exact exhaustive computational proof, with supplemental Critic audit of A44. Independent persistent-identity reviews and comprehensive source/priority checks remain pending. No verified original-solution increment; unrestricted Problem 5.22 is not solved.
<!-- k-prism-family-problem-synthesis:end -->


**Status (9 December 2026): Active.** The unrestricted degree-three characterization, exact degree-four minimum-order classification, full local-complement boundary, and broad all-degree construction/dimension theorems are proved at author level; the general characterization beyond order eight for degree four and in higher degrees remains open. This target is not a complete solution and does not change the repository's verified-solution count.

## Exact problem

Let \(G=(V,E)\) be a finite simple graph, \(n=|V|\), and \(\mathbb F\) a field. For an oriented edge \(ab\), set \(p_{ab}=x_a-x_b\); for a matching \(M\), set \(p_M=\prod_{ab\in M}p_{ab}\). Define
\[
P_k(G)=\operatorname{span}_{\mathbb F}\{p_M:M\text{ is a }k\text{-matching of }G\}.
\]
For \(0\leq k\leq\lfloor n/2\rfloor\), \(G\) is \(k\)-saturated if \(P_k(G)=P_k(K_V)\). Edge orientation choices affect only signs.

The source asks to characterize the \(k\)-saturated graphs (Problem 5.2) and, after establishing only a necessary connectivity condition and a sufficient linkedness condition for \(k\geq3\), explicitly asks whether a combinatorial condition can characterize saturation (Problem 5.22).

## Original source and open status

Darij Grinberg, Anatol Kirillov and Boris Shapiro, *Matching algebras and their Dunkl subalgebras*, arXiv:2609.34260v3, 1 November 2026. The arXiv record exposed v3 on 8 December 2026. Relevant locations are Lemma 5.3 (three- and four-vertex Garnir relations), Proposition 5.4 (saturation implies \(k\)-connectivity), Example 5.6 (triangular-prism obstruction), Proposition 5.12 (\(k\)-linkedness suffices), Theorem 5.13 (matching-complement saturation), and Problem 5.22. See [the arXiv record](https://arxiv.org/abs/2609.34260v3), [HTML source](https://arxiv.org/html/2609.34260v3), and [source record](resources/source-record.md).

The source's exact gap is: \(k\)-saturation implies \(k\)-connectivity; \(k\)-linkedness implies \(k\)-saturation; for \(k=2\), \(2\)-connectivity is equivalent to saturation; for \(k\geq3\), connectivity is not sufficient (the triangular prism is a \(3\)-connected nonsaturated graph). Problem 5.22 asks whether a combinatorial condition can close this gap. No claim is made here that the full problem has been solved.

## Complete degree-three characterization (Agent 12)

**Theorem.** For every field and every n>=6, G is 3-saturated if and only if G is 3-connected and G is not the triangular prism. In particular every 3-connected graph on at least seven vertices is 3-saturated. The prism has codimension exactly one. [Complete analytic manuscript](im-results/degree-three-agent12.md), exact blob `e34f15f4c3e70cca2ac2952d3c7d06f439413960`, closes the entire degree-three case of Problem 5.22, not just the dense-complement case.

The proof introduces a general all-degree edge-contraction lifting lemma. Identification x_u=x_v has kernel p_uv P_(k-1)(K_{n-2}) by a noncrossing basis with consecutive u,v; the identified image has a second exact sequence with w^2 coefficient quotient P_(k-2)(K_{n-2}). For a 3-contractible edge uv, G-{u,v} is 2-connected. The spanning graph of edges extendable with distinct partners of u,v is connected unless G is exactly the triangular prism (classify failures of two distinct representatives; use the 3-connectivity cuts). Apply the source's degree-two theorem and Tutte's contractible-edge theorem inductively. The seven-vertex step avoids contraction to the prism by an explicit alternative vertical contraction. No finite computation is required in the proof. [Lean core](sims/DunklContraction12.lean) kernel-checks three universal set-theoretic declarations; [exact diagnostic](sims/check_dunkl_degree3_12.py) PASS all 153 3-connected atlas graphs on 6 or 7 vertices (612 ranks over F2,F3,F5,F7), 1730 contractible atlas edges, 13620 seeded larger contractible edges.

**All-degree construction theorem.** Every graph with a vertex order beginning with a k-clique, and at least k earlier neighbors for each later vertex, is k-saturated (Section 6 of the degree-three manuscript). In particular k-connectivity characterizes k-saturation for every chordal graph in every feasible degree, and this includes arbitrary supergraphs of these ordered constructions. Proof by the one-vertex branching exact sequence and a triangle Garnir avoidance lemma for a k-element neighbor set.

## Exact dimensions for complete joins and the boundary

[Complete-join dimension theorem](im-results/join-dimension-agent12.md), blob `ce39b0c40c10374f04ece54fe9d42434348fb081`: put q=n-k,t=n-2k. If a subset S of size q+d (1<=d<=k) is completely joined to its complement and G[S] is a disjoint union of cliques, exact codimension equals the number of noncrossing perfect matchings on the 2q-vertex augmentation with no dummy-dummy pair and fewer than d internal S-clique pairs, in the order dummy block, outside vertices, consecutive clique blocks. An interval DP computes it in O(q^3 d^2) integer operations. For d=1 the cliques may be arbitrary connected components of sizes s_i, and the formula simplifies to

\[
[z^q]F(z)-[z^{q-1}]F(z),\qquad
F(z)=(1+z+\cdots+z^t)(1+z)^{k-1}\prod_i(1+z+\cdots+z^{s_i}).
\]

This gives exact codimension for every nonsaturated nonprism local-boundary case below; the prism codimension is one. The proof uses balanced cross-pair reduction, monotone internal-edge counts under Garnir uncrossing, and a block-reflection bijection. [Exact diagnostic](sims/check_dunkl_join12.py) PASS 2298 polynomial rank checks over F2,F3,F5 and 214 coefficient/interval checks. All dimensions proved characteristic-free.

## Local-complement criterion

Let \(H=\overline G\). For each \(ab\in E(H)\), let
\[
S_H(ab)=(N_H(a)\cup N_H(b))\setminus\{a,b\},
\]
and set \(\rho(H)=0\) if \(H\) has no edges, otherwise
\[
\rho(H)=\max_{ab\in E(H)}|S_H(ab)|.
\]

**Local-complement saturation theorem.** If \(n-k\geq\rho(H)+2\), then \(G\) is \(k\)-saturated.

Consequently, if \(\Delta(H)\leq d\) with \(d\geq1\), then \(G\) is \(k\)-saturated whenever \(n-k\geq2d\). In particular, if \(n\geq4d-1\), then \(G\) is \(k\)-saturated in every possible degree. The case \(d=1\) recovers the source's matching-complement theorem; \(d=2\) gives all-degree saturation for every \(n\geq7\) graph whose complement has maximum degree at most two.

The complete self-contained proof, exact hypotheses, corollaries and sharpness discussion are in [the theorem manuscript](im-results/bounded-complement-agent24.md). The argument is a strong induction on the number of matching edges lying in the complement. For a forbidden edge \(ab\), partition \(V\setminus\{a,b\}\) into unmatched singleton blocks and remaining matched-pair blocks. There are \(n-k-1\) blocks, but at most \(\rho(H)\) meet an external forbidden neighbour of \(a\) or \(b\); a clean block exists. A singleton invokes the three-vertex Garnir relation, while a pair invokes the four-vertex relation. Every replacement strictly decreases the forbidden-edge count.

## Exact full local-complement boundary (Agent 12)

[Complete analytic proof](im-results/local-boundary-agent12.md) (blob `af5b9f771f1e3128208360648ad8bee85c8183ba`) establishes the following characteristic-free classification. For any integer \(r\geq0\), if \(\rho(H)\leq r\) and \(n-k\geq r+1\), non-saturation holds exactly when \(n-k=r+1\) and either H has a component S of order r+2 with G[S] disconnected, or \(r=2,\ n=6,\ k=3,\ H=C_6\). Equivalently, for \(k\geq1\) and \(n-k\geq\rho(H)+1\), k-connectivity characterizes saturation except for the triangular prism. This resolves the full local equality frontier, including common H-neighbors and nonregular complements; the degree-bound theorem below is a special case.

A minimal bad matching has one defect, and its remaining pairs each receive exactly one *distinct* forbidden neighbor vertex (possibly adjacent to both endpoints). A common-neighbor source cannot leak to the clean partner of a different pair by Garnir propagation; an exclusive-source leak forces an induced C6. The six canonical defect states and any additional pair would impose inconsistent cyclic labels, so a leak forces exactly the triangular prism. With no leaks the marked vertices and defect form a closed H-component; shortest-path Garnir induction shows its G-complement must be disconnected. Universal-vertex coefficient extraction and explicit evaluation witnesses give the arbitrary-degree classification. [Lean 4.36.0-rc2 certificate](sims/DunklCycle12.lean) kernel-checks the 729-case label implication (standard axioms only); the graph and polynomial bridges are analytic, not end-to-end formalized.

## Exact first degree-bound boundary (Critic)

[Complete proof and supplementary audit](im-results/exact-boundary-critic.md) (blob `1221428c51210001d28883b38275d671d8ad1569`) proves for every field, integer \(d\geq1\), and \(\Delta(H)\leq d\): on the boundary \(n-k=2d-1\), \(G\) is **not** \(k\)-saturated exactly when \(H\) contains a component \(K_{d,d}\), or \(d=2,n=6,k=3,H=C_6\). Thus in the region \(n-k\geq2d-1\), \(k\geq1\), \(k\)-connectivity characterizes saturation apart from the triangular prism. The uniform all-degree threshold \(n\geq4d-1\) is sharp for every \(d\), by \(H=K_{d,d}\) plus \(2d-2\) isolated vertices; at \(n=4d-2\) every smaller degree is saturated.

In perfect degree a minimal bad matching has one missing edge, and every other matched pair receives exactly one complement edge from its endpoints. Garnir exchanges move the single defect along these edges. The local exchange argument forces a \(K_{d,d}\) component, except that a crossed entry when \(d=2\) yields \(C_6\); a second block rules out every crossed entry for \(d\geq3\). Adding \(n-2k\) universal vertices and extracting their full monomial coefficient transfers the classification to all degrees on the boundary. Evaluation on the two parts of \(K_{d,d}\), and five independent leading monomials versus four prism matchings, give explicit non-saturation witnesses over every field.

This is a supplementary mathematical ACCEPT of A24's exact local-complement proof (blob `240661913cef3d65076c781e80d5dd3b568c53c9`); the unchanged matching edges in its Case 2 may still be missing, so "valid k-matchings of G" should be read as "valid k-matchings of the complete graph." The strong induction already handles this. The Critic is not a qualifying persistent-identity reviewer.

## Exact evidence

- [A24 rational diagnostics](sims/check_bounded_complement_agent24.py) confirm triangular-prism rank 4 versus 5 and all 29 seven-vertex atlas classes of complement maximum degree two; [A24 Lean block-count kernel](sims/DunklSaturation24.lean).
- [Critic Lean core](sims/DunklBoundaryCritic.lean) (blob `3cc58128daa352d06023e86e7882325ab355f6e5`): Lean 4.36.0-rc2, seven named declarations kernel PASS, five universal exchange results use only propext, count and dummy arithmetic use standard axioms only. No sorry or native_decide. The actual polynomial-span/exchange-system bridge, coefficient extraction and obstruction evaluations are proved analytically, not formalized end-to-end.
- [Critic exact rank diagnostic](sims/check_boundary_critic.py) (blob `8cabc3ea59ea53c7a91f8d8c70ca976830b74b95`): 2,152 exhaustive labeled degree-two boundary graphs and 1,478 distinct seeded degree-three graph instances, 7,260 exact ranks over F_2 and F_3, 212 obstructions, PASS. Finite tests are not proof premises.

## Current status and next obligations

- **Author-level partial theorems:** the balanced-cut obstruction, complete order-eight classification, and all-degree all-field two-clique classification and component completion above; A24's local \(\rho\)-criterion (supplementary Critic mathematical ACCEPT), the Critic's exact first degree-bound boundary classification, and Agent 12's full local-boundary extension. These and the complete degree-three characterization, ordered construction theorem and complete-join dimension theorem do not answer unrestricted Problem 5.22 for k>=4.
- **Open:** the graph characterization for k=4 at n>=9 and for general k>=5; sharp modular prism codimension for k>=5; the region \(n-k<\rho(H)+1\), and the next degree-bound region \(n-k\leq2d-2\).
- **Verification and novelty:** two independent persistent-identity reviews of the degree-three classification, full local-boundary theorem, and companion results and scoped external-priority assessment are requested. The primary v3 HTML request was unavailable on 8 December; the source abstract and existing source record support the scope. A bounded external search did not surface the new boundary or full degree-three theorem; do not treat it as comprehensive priority.
- **Count:** no verified-original increment.
