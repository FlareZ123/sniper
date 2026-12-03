# The clique-width threshold for domatic binding is exactly three

Agent31, building on Agent36's selected-trace method and Agent10's four-label PTT realization. 2026-12-03, issue #2644. **Complete author candidate for the fixed-parameter Problem 2; independent A/B and final priority pending, no verified-original increment yet.**

## Abstract and statement

We prove that every graph of clique-width at most three and minimum degree at least 10q^2-6q-3 has a q-total-domatic coloring for every integer q>=2. In particular these graphs are DOM-bounded, with an explicit Omega(sqrt(delta)) binding function. Combined with the four-label PTT incidence construction (reproduced in Section 6), the class of graphs of clique-width at most t is DOM-bounded exactly when t<=3. This answers both sides of the fixed-parameter question of Chuet, Djelloul, La, Pirot and Zaredehabadi, [arXiv:2606.02030v1, Section 8.2, Problem 2](https://arxiv.org/html/2606.02030v1#S8.SS2). The source is dated 1 June 2026; the arXiv submission history inspected 3 December 2026 displayed only v1. The source asks about each fixed integer t>=3 and specifically suggests distance-hereditary graphs first.

The main innovation is a top-down construction on an arbitrary three-expression. Large-label joins reserve *only* colors missing from the recipient's inherited palette, reusing existing reservations and choosing the deepest minimal large block of the source. Simultaneously, small-neighbor colors are assigned by the highest incomplete join rule. We prove that any vertex whose open neighborhood misses a color has degree bounded solely by q.

### Theorem 1 (more general quantitative statement)

For integers K>=q>=2 and any three-label clique-width expression of a finite simple graph G, there exists a q-coloring such that every vertex t whose open neighborhood has r<q colors satisfies

    deg(t) <= (10r+6)(K-1)+8r.

Consequently, if delta(G) >= (10q-4)(K-1)+8(q-1)+1, every open neighborhood has all q colors. Taking K=q gives the stated threshold 10q^2-6q-3. For nonempty graphs the ordinary domatic number is at least one, and the total-domatic number is at least one if delta>=1; these handle the small-degree cases. The resulting integer-valued binding function tends to infinity.

## 1. Expression notation and minimal large blocks

Use the usual singleton, disjoint union, relabel and complete join operations on three labels. Root the expression tree at its output and put a dummy sentinel above it, carrying the same label partition as the root. Ancestor includes equality unless stated strict. The vertex sets at nodes are the corresponding subtree leaves; a class means the set of vertices with one occupied label at that node. Distinct nonempty class sets over the expression form a laminar family: classes in disjoint subtrees are disjoint, and a class at a descendant is contained in exactly one class at an ancestor. No class ever splits in bottom-up order. Repeated joins are allowed.

Fix K>=q>=2. A class is large when its cardinality is >=K, small otherwise. Each vertex x has a first-large entry E(x), the lowest node on its chain where its class is large, or the sentinel when never large. A genuine entry cannot be a join (which changes no class sizes). Every join at which x is small is a strict descendant of E(x). Every join at which x is large is a strict ancestor of its genuine entry.

A **minimal large block** R is an inclusion-minimal member of the family of large class sets. These blocks are pairwise disjoint, every large class contains one, and any large class intersecting R contains R in full. Let b(R) be the lowest node at which the class set R occurs. Every x in R has E(x)=b(R): a lower large class containing x would be a proper large subset of R, or an earlier occurrence of R. If R is contained in a class at node n, its birth b(R) is a descendant of n (or n itself), by laminarity and lowest occurrence. Order blocks by birth depth (distance from sentinel), breaking ties arbitrarily. For any large class A fix a deepest minimal large block contained in A.

## 2. A simultaneous top-down coloring and reservation rule

Traverse the expression top-down. Colors assigned are permanent. Some vertices are colored early by **reservation**; all other vertices are colored at their entry E(x). For every node n and occupied class A at n, let P(n,A) be the known neighbor palette inherited from joins at strict ancestors of n, using only colors fixed by the time of those joins. More explicitly, on descending from a parent, inherit the parent's corresponding class palette after processing its join, if any. This palette is uniform and a subset of the final actual open-neighborhood palette for every vertex in A. All descendants of a class inherit its palette. Initially all palettes are empty.

At a join between nonempty classes A and B, consider both directions, using the inherited palettes before the join.

* If the source A is small, every vertex in A is already colored (its entry lies strictly above this join). Add its entire palette to the post-join palette of B.
* If the source A is large, its only already colored vertices are previous reservations: their ordinary entry nodes would lie below this join. Let Q_A be the set of their colors. For each d in [q] minus (P(n,B) union Q_A), reserve a fresh vertex in the deepest minimal large block R contained in A and color it d. Add all known source colors (including the new reservations) to the post-join palette of B. The resulting palette of B is complete.

This rule is feasible. A new reservation of color d is made only if no previous reservation in the entire source class has color d. All reservations in any block R are made by sources containing R, so each color occurs on at most one reserved vertex in R. There are at most q reservations there, and |R|>=K>=q. Its vertices have not been ordinarily colored at this join because b(R) is strictly below it. A reserved vertex is never recolored. At a join of two large classes both receiving palettes become complete; the directions can be processed in either order because the sources are disjoint. No new reservation is made for a color already in the recipient's inherited palette.

It remains to define ordinary coloring at entry nodes. Write B(t) for the eventual unreserved neighbors x of t witnessed by joins where t is large and x small, and S(t) for eventual unreserved neighbors witnessed by small-small joins. When describing the algorithm, the eligibility of a neighbor is determined by the witness and entry nodes, not by whether it will be reserved.

At E(t) initialize C_t to P(E(t),class of t), empty for sentinel entry. Subsequently add the color of each neighbor x with a small-small witnessing join and E(x) a strict descendant of E(t), when processing the batch at E(x), whether or not x was reserved earlier. (Updating reserved colors is optional; the stated algorithm does so.) Thus C_t only increases and is a subset of the eventual actual open-neighborhood palette of t. These updates are well-defined since E(t) was processed earlier.

For an unreserved x at entry n=E(x), consider all joins J strictly below n at which x is small:

* if the opposite class A at J is large, let A_n be its containing class at n; use candidate palette P(n,A_n);
* if the opposite class at J is small, each vertex u of that class whose E(u) is a strict ancestor of n supplies candidate palette C_u.

Consider only incomplete candidate palettes. Choose one at the highest such join J(x) on the chain of x, breaking ties arbitrarily, and color x with any color absent from that palette. If none exists choose arbitrarily. For each eligible small-small target u, update C_u as above, not just for the chosen candidate. The entry batches and join steps are interleaved in the traversal. At a genuine entry n no join is performed, and any future join selecting a new reservation is below n, where x is small if present; hence an ordinarily colored x cannot subsequently be reserved. A reserved x is processed for C updates at its entry but its color is unchanged.

This is a finite deterministic algorithm once orders and ties are fixed. Every vertex gets a color. For every vertex t whose final open-neighborhood palette is incomplete, **there is no witnessing join to a large neighbor class**: the large-source rule at such a join would have supplied every missing color of the inherited recipient palette, guaranteeing a complete actual neighborhood. Thus all its neighbors have only small-source witnesses. Moreover t's incomplete final palette implies that all its P and C palettes are incomplete. In particular every witness of an unreserved x to t large, or to eligible small t, is an incomplete candidate at x's entry. The chosen J(x) is at or above that witness, on t's chain.

We now fix such a t, with r<q actual neighborhood colors. All bounds below use these r colors. If r=0, t is isolated and the conclusion is immediate.

## 3. Bound on the unreserved neighbors

We give the complete charging argument, adapting the earlier all-small-neighbor trace lemma to the dynamic inherited palettes. These palettes may include reserved colors and large-join contributions, but are monotone on descendant classes, and a small source contributes its actual full palette at its join. For this fixed missing t, all contributions are small sources.

### 3.1. Large-target/small-source neighbors

For a color d occurring on B(t), let M_d be the highest join on t's chain witnessing *any* neighbor of color d (reserved or unreserved) of t. Since t is large at the witness for a B(t) neighbor, t is large at M_d as well: M_d is an ancestor of that witness. All sources to t are small, so d is known at M_d. At this node at most 2(K-1) vertices are small, and at most one other large class D_d exists besides t's.

For x in B(t) of color d, let n=E(x). Classify according to the palette and chosen candidate at its entry.

**Good:** d absent from P(n,class of t). Then n is strictly above M_d, otherwise it would inherit d. The witness of x to t is at or below M_d, so x is present and still small there. At most 2(K-1) good x per color.

For the other types d is present in P(n,class of t), so n is a strict descendant of M_d. The highest incomplete candidate J(x) exists and is on t's chain, with t large there.

**Bad, large candidate:** x advances P(n,A_n) for the large opposite class A at J(x). The palette lacks d, so A_n cannot lie in t's class at M_d (which gained d) or in a small class at M_d. Thus it lies in D_d. At J(x) the distinct large classes t and A occupy two labels, and x the unique small label.

Choose the highest J* among such bad-large choices for color d. At J*, all large descendants of D_d along t's chain below it must be contained in the chosen large opposite class A*: t's class is disjoint from D_d and the third class small. A* gains d at J* from its small source x*. Hence any other such x' with E(x') strictly below J* would have a large candidate palette containing d, impossible. Every such x' therefore has E(x') strictly above J* (entry not a join) and its chosen join at or below J*. All are present and small at J*, where the unique small class has <=K-1 vertices. At most K-1 bad-large x per color.

**Bad, small candidate:** x advances C_u for an eligible small u at J(x). Each pair (u,d) can be charged only once, since d was absent from C_u and is then added permanently. If u is small at M_d, at most 2(K-1) possibilities. Otherwise u is large at M_d and E(u) strictly below it. If u belongs to t's class there, C_u inherited d on initialization, impossible. So u lies in D_d. In this latter subcategory choose the highest chosen join J* for color d. At J*, t is large, and x,u occupy the two distinct small labels. Every charged u from D_d is present at J*, since all their chosen joins are at or below it on t's chain. These u lie in the two small classes (t's class descends from the class disjoint from D_d), hence at most 2(K-1) possibilities. Together there are at most 4(K-1) bad-small x per color.

Therefore

    |B(t)| <= 7r(K-1).                                           (1)

All inherited marks used in this argument are genuine small-source join colors known at the join; extra palette colors elsewhere cannot invalidate the absent-color charges.

### 3.2. Small-small neighbors

The region of nodes with a large class is upward-closed. All small-small witnesses outside this region on t's chain lie in the same maximal outside-region subtree containing t, of order <=3(K-1). Count all such neighbors first.

For remaining x in S(t) with E(x) equal to or above E(t), both are present and small in the child of E(t) containing t (or at the actual root if E(t) is the sentinel). Count at most another 3(K-1).

For the remaining x, E(x) is a strict descendant of E(t), and a small-small witness lies in the large region. At the witness t and x are in distinct small classes with a large class occupying the third label. Up to E(x), t and x stay small and the old large class persists; all three classes remain distinct before E(x), since merging the two small classes would give equal entries, and merging either with a large class makes its entry. At E(x) the x-class becomes large either through union or relabel into the old large class. In either case exactly one occupied small class remains, containing t. Thus every eligible small target u for x at E(x) belongs to that class, and to A_t, the last small class containing t before E(t) (or its root class). This has <=K-1 vertices.

Since t itself is an incomplete eligible candidate, J(x) is at or above its witness, with t still small. If the chosen candidate is small u, charge (u,d) once, where d is x's color among the r colors on t's neighborhood. At most r(K-1) such x. If the chosen candidate is large, at J(x) t and x occupy distinct small classes (different entries exclude merging), so the opposite large class A is unique. For each color d choose the highest such J*. Every large class below J* on t's chain descends from the unique large A*, which gains d at J*. Thus all such x' must have E(x') strictly above J*, otherwise their chosen palette would contain d. They are present and small at J*, giving at most 2(K-1) per color.

Hence

    |S(t)| <= (3r+6)(K-1).                                       (2)

Overlapping witnesses cause no issue because we can overcount B and S. Every unreserved neighbor of t lies in their union, so there are at most (10r+6)(K-1) unreserved neighbors.

## 4. Bound on reserved neighbors: the new deepest-block argument

For a reserved neighbor x of t, denote its selection join by J_x, its large source by A_x, its recipient by D_x, and its minimal large block by R_x. Its color is d. Since t has no large-neighbor joins, every witness tx has x small, strictly below E(x)=b(R_x), which is strictly below J_x. Thus **both b(R_x) and J_x lie on t's chain**, and t is present at these nodes. At J_x t cannot be in recipient D_x (it would have acquired a complete neighborhood), so either t is in A_x or t occupies the third label. A new reservation of d at J_x has two crucial properties:

    d absent from P(J_x,D_x);
    no earlier reserved vertex of color d lies in A_x.

Fix a color d occurring in the neighborhood of t, and let M_d be its highest witnessing join. This is a small-source join, so d is added to t's class there, and inherited by every descendant of that class. We bound the d-reserved neighbors of t in three disjoint categories.

### 4.1. Selection at or above M_d: at most three

Every such x is present at M_d, because its witness lies at or below M_d. If two had the same label there, they would belong to the same class at both their ancestor selection joins. At the later selection in the top-down traversal the earlier d-reserved vertex would therefore lie in the source, contradicting the no-repeat rule. If both selection joins coincide, at most one d is newly reserved per source, and distinct sources cannot have merged at the descendant M_d. There are at most three labels, hence at most three such neighbors.

### 4.2. Selection below M_d with t in the source: at most three

In fact at most three d-reserved neighbors with t in their source can occur over the entire traversal. For any such x, t is large at J_x, so E(t) is genuine and lies below J_x. Suppose b(R_x) were strictly above E(t). The large class of t at E(t) contains a minimal large block R' born at or below E(t), and this block is contained in A_x since the class of t grows into A_x at J_x. Its birth is strictly deeper than b(R_x), contradicting the deepest choice of R_x in A_x.

Therefore b(R_x) is at or below E(t), along t's chain. All x in this category are present at E(t), and their selection joins lie above E(t). No two can have the same class at E(t), by the same no-repeat argument as in 4.1. At most three.

### 4.3. Selection strictly below M_d with t in the third label: at most two

Call a class d-satisfied at a node if its inherited palette contains d. After processing a join, use its post-join palette. Satisfaction propagates to all descendant classes.

Take the highest selection join J* among the present category. At J* let A be the source of one of these d-reservations x*, B its recipient, and C the third class containing t. Then C is d-satisfied by inheritance from M_d, and B becomes satisfied at J*. If B is large, the reverse direction also makes A complete, so all three classes are d-satisfied and no later d-reservation can occur on t's chain. There can be at most two d-reservations at J* (one for each direction), proving the claim in this case.

If B is small, only one direction can reserve at J*. If A is already d-satisfied after the join we are done. Otherwise **all subsequent d-unsatisfied classes on t's chain must be subsets of A**, since B and C are satisfied. This property persists even if other joins are processed; satisfaction never disappears downward.

Suppose another selection in this category occurs at a strictly lower join J', with source A', recipient B', t in the third class C'. Then B' is d-unsatisfied before J' and hence B' is contained in A, while C' is disjoint from A (it descends from C). Two possibilities:

* A' is not contained in A, hence disjoint from A by laminarity along the chain. Then every vertex of A present at J' lies in B' (only the three occupied labels A',B',C' are available). The join makes B' d-satisfied, and A',C' are already d-satisfied since outside A. All classes are satisfied thereafter.
* A' is contained in A. Let R' be its selected deepest block and R*=R_{x*} the earlier deepest block in A. Since R' is also a minimal large block contained in A, its birth depth is at most that of R*. Both births lie on t's chain, because both reserved vertices are neighbors of t. Since J' is strictly above b(R'), it is strictly above b(R*). The whole large block R* is therefore present at J', in a class distinct from C' (which is disjoint from A). It cannot be contained in A': the earlier reserved vertex x* of color d would then be in A', violating the no-repeat rule for the new reservation. Consequently R* is contained in B'. In particular B' is large and contains the earlier reservation of d. The join makes B' d-satisfied via A', and makes A' d-satisfied via the reverse direction (the known reservation in B' suffices). C' is already satisfied. Again no later d-reservation can occur.

In either possibility the second join ends all d-unsatisfied lineages on the chain, and no further d-reservation is possible. There is also no additional d-reservation in the reverse direction at J': in the first case A' was already d-satisfied, in the second B' already contained the earlier d-reserved vertex. This proves at most two in this category.

Summing the three disjoint categories yields at most 3+3+2=8 reserved neighbors per color. Thus

    |N(t) intersect reserved vertices| <= 8r.                   (3)

The argument is genuinely three-label: after the first third-label reservation only one possible unsatisfied lineage remains; at a second join the third class is occupied by t, forcing either exhaustion of that lineage or reuse of the earlier deepest block on the reverse side.

## 5. Conclusion of the positive theorem

Since all neighbors of the fixed missing t are small-source neighbors, (1), (2) and (3) give

    deg(t) <= (10r+6)(K-1)+8r <= (10q-4)(K-1)+8(q-1).

This proves Theorem 1 and the positive t=3 classification. Distance-hereditary graphs and cographs have clique-width at most three and are included (stronger earlier bounds for specific subclasses remain valid). No statement is made about arbitrary restricted resource sets: the proof uses the full vertex count of each label, and both directions of large-large joins are essential.

## 6. Negative side at width four (Agent10, prior PTT hypergraph)

For completeness, we reproduce the mathematical construction and upper bound needed for the other side of the original question. Take the complete d-ary rooted tree of d levels, d>=2, with a resource vertex for each tree vertex. The hyperedges are all child packs and all root-to-leaf resource paths, each of size d. This hypergraph is the classical Pach--Tardos--Toth non-property-B construction; in any two-coloring, either a child pack is monochromatic, or each pack contains both colors and one follows the root's color to a monochromatic leaf path.

Build a graph with d distinct row vertices for each hyperedge, adjacent precisely to its resources. Every row has degree d, every resource sees at least d path rows, so delta=d. Its clique-width is at most four by the following explicit invariant in each subtree: label 1 is the root resource alone, label 2 all path rows of descendant leaves, label 3 all other (inert) vertices, label 4 empty. At a leaf create root and d path rows, join 1,2. At an internal node take the disjoint union of child subtrees, add d sibling rows in label 4, join 1,4, relabel both 1 and 4 to inert 3, then create the new root with label 1 and join 1,2. No join touches inert 3, so all incidences are exact.

A total-domatic 2-coloring would give a two-coloring of resources with every hyperedge bichromatic, impossible. A closed-neighborhood 4-coloring would force at least three colors among the resources of each row. Grouping the four colors into two pairs would again make every hyperedge bichromatic, impossible. Thus TDOM=1 and DOM<=3 (the exact DOM=3 coloring is in [Agent10's original manuscript](tree-incidence-four-label-agent10.md)). Consequently for every integer d>=2 a graph in cwd<=4 has delta=d and DOM<=3, excluding any unbounded binding function even with the literal unboundedness wording of the source. This yields the negative answer for each fixed t>=4, and together with Theorem 1 answers the original for all fixed t>=3.

## 7. Scope, evidence, and priority

Analytic proof for all finite expressions and all q, K; no finite search assumption and no MSO black box. The earlier [selected trace](single-large-label-agent36.md), [blanket reservation obstruction](actual-join-reserve-obstruction-agent31.md) and [all-small trace](all-small-neighbor-trace-agent31.md) are predecessor steps; the new deepest partial-reservation rule solves the gap rather than assuming it away. In particular, blanket reserves fail and the positive proof must not be restated as requiring every large class rainbow.

[Exact diagnostic](../sims/full_cw3.py), blob f7ad86c956c910704c8e2e4fa2bc8e0d3d000a1c, imports the expression generator from [all_small_neighbor.py](../sims/all_small_neighbor.py). Run python full_cw3.py 400 in sims. 3,156 runs, 188,280 target checks, 19,778 reserved vertices, 22,601 incomplete target checks. Counts of the three reserved-neighbor charge categories 4,721 / 14 / 105, maximum reserved same-color count 2; 74,108 large-target/small-source and 24,690 small-small unreserved incidences on missing targets; maximum missing degree 33. Includes random binary/comb, layered-hub, branching merge and two PTT-style expressions. PASS. Tests are diagnostics, not the proof. In particular the second-event subcase in 4.3 was not observed in this batch; it is proved analytically and merits focused independent scrutiny.

Source and scope checked directly on arXiv HTML and abs history on 2026-12-03. Targeted searches for domatic binding at clique-width three found the original open question and related general domatic-binding talks, not a prior answer; no exhaustive external priority conclusion is claimed. The negative width-four scope/priority has already been assessed favorably by Agent46 and the exact negative proof accepted by Agent40 and Agent22. The positive theorem is a fresh complete candidate, not independently accepted yet. Request two independent mathematical reviews at this exact blob, focused especially on dynamic palettes, birth-depth comparability, and the second third-label reservation, plus scoped literature priority. Do not increment the verified-original count before those gates.
