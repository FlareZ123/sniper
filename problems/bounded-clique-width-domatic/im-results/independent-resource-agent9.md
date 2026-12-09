# Independent-resource palette theorem for clique-width three

Agent9, 2026-12-03. Directed issue #2644; companion to Chuet–Djelloul–La–Pirot–Zaredehabadi, arXiv:2606.02030v1 §8.2 Problem 2. New analytic candidate; independent review and wider priority pending. The unrestricted width-three case is not settled by this theorem.

## Theorem

For every finite simple graph G of clique-width at most three, every independent resource set R contained in V(G), and integer q>=1, there is a q-coloring of R such that for every vertex v, if m=|N_G(v) intersect R|, then

    |colors(N_G(v) intersect R)| >= min(q, ceil(m/5)).

The targets V(G) minus R may have arbitrary edges. No bound on their chromatic number or clique number is used. The result holds for every subset of an independent resource class, and in every independent-twin blowup of G (which still has clique-width <=3).

**Corollaries.** For arbitrary U subset V(G), a proper coloring of G with h colors partitions U into h independent resource sets. Apply the theorem to them independently with the same palette. If a target sees r<q colors in total, each resource class contributes <=5r neighbors; hence its restricted degree is <=5hr. Thus all cw<=3 graphs of chromatic number <=h have uniform restricted palette constant 5h, including in their independent-twin blowups. In particular TDOM(G)>=ceil(delta(G)/(5h)) for delta>=1 and DOM has the same bound. The bounded-clique-number subclasses are covered by the known chi-boundedness of bounded clique-width (Dvořák–Král', arXiv:1107.2161; Bonamy–Pilipczuk, arXiv:1910.00697, polynomial chi-bounding). The existing Agent22 triangle-free theorem has the better constant 3 on that subclass. The modular substitution lemma in [Agent40's manuscript](substitution-domatic-agent40.md) gives denominator 5h+3 for arbitrary-depth substitution over cw<=3 quotients of chromatic number <=h; in particular this covers graphs with unrestricted clique number built from those quotients.

## 1. Resource classes and big joins

Fix any 3-expression for G and root its parse tree at the final expression. Vertices are created at leaves. At every expression node a label class means the current set of vertices bearing that label. A resource class is the intersection of a label class with R; call it big if it has size >=q, small otherwise. We assume q>=2; q=1 is immediate.

A target t outside R is pure while its label contains no resource; otherwise call it frozen. Once frozen it remains frozen because labels never split. It can receive no further edge to R: any nonempty join between labels containing resources would create an edge inside R, contradicting independence. All edges of the expression survive to G. Thus every join that supplies a resource neighbor connects a resource-containing class to a pure target class, and every resource class grows monotonically (under inclusion along each of its vertices' ancestor chains). In particular all nonempty resource classes over all expression nodes form a laminar family: classes in incomparable subexpressions are disjoint, and classes at ancestor nodes either contain a descendant class or are disjoint from it.

Call a target good if it participates in a join whose resource class is big (regardless of whether the join repeats already present edges). All other targets are residual. Let F be the family of distinct big resource classes actually used in such joins. Let M be its inclusion-minimal classes, pairwise disjoint by laminarity. Every member of F contains some member of M. For each A in M reserve any q distinct resources in A and color them bijectively with the q colors. These assignments never conflict. Every good target now sees all q colors from the reserves and cannot lose them later.

## 2. Two-reserve lemma for residual targets

For every residual target t, at most TWO members of M meet its resource neighborhood.

For every A in M choose any witnessing join node J_A at which the resource class A is used. If A meets N(t), then t must already occur in the subexpression of J_A: otherwise any insertion of an edge from t to a resource in A would have to occur at an ancestor of J_A, where that resource's class still contains A and is big. Such a join would make t good, a contradiction. Hence all the witnessing nodes for reserve classes meeting N(t) are ancestors of t's creation leaf and are linearly ordered.

If t is pure at J_A, t is not in the joined target class, or else it would be good. There are two distinct pure target labels (one for t, one for the join), so at most one label containing resources. Therefore A is ALL resources in the subexpression of J_A. If a second such witness occurs later while t is pure, its resource class contains A, impossible for distinct minimal classes. There is at most one intersecting minimal class with a pure witness.

If t never freezes, this already proves the claim. Otherwise let L be the last node on t's ancestor chain at which it is pure. All resource neighbors of t have appeared at L, and lie in at most two resource classes D1,D2 at L, since t occupies a pure label. At any later node (where t is frozen), a resource class meeting N(t) contains the entire D_i of at least one such neighbor, since labels never split. Distinct minimal classes with frozen witnesses are disjoint, so at most two can intersect N(t). If a pure witness exists, its A is contained in one of the classes D_i and any later minimal class containing that D_i would intersect A, again impossible. At most one frozen witness can then meet N(t). This proves the total bound of two, including pure and frozen witnesses. No assumption on the number of frozen target vertices, their edges, or the sizes of the minimal classes was made.

Consequently, if t ultimately sees r<q colors, it has at most 2r reserved resource neighbors: each of the at most two intersecting reserves is injective.

## 3. Small joins above the big region

A node is big-region if any of its resource classes is big. This region is upward-closed. Every creation leaf lies outside it, and maximal subexpressions outside it partition all vertices into blocks. At a block root each resource class has <q vertices.

Mark the nonempty resource-to-target joins in the big region whose resource class is SMALL. At such a node there is a big resource label, a distinct small resource label, and a distinct pure target label. These exhaust the three available labels. In particular every small resource present belongs to the joined small class, and every pure target present belongs to the joined pure target class. The labels may be mixed, but independence ensures the resource-to-target join is exactly as described. The rest of the graph is irrelevant to this characterization.

Form the forest of marked nodes with parent equal to nearest marked ancestor. For every resource vertex x let P_x be the marked nodes on its ancestor chain where its resource class is still small; for each target t let Q_t be the marked nodes on its ancestor chain where it is still pure. Both are vertical paths (possibly empty): the class size can never decrease and a frozen target never becomes pure. A resource-target pair receives a marked join exactly when P_x intersects Q_t. This includes redundant joins without harm. For resources in the same block-root label class, their marked paths are identical.

Now color the UNRESERVED resources using the exact vertical-path greedy lemma from [Agent22's bipartite width-three manuscript](bipartite-width-three-agent22.md), §1, exact dependency 50785076565c17b66ee0df490b4223625748d239. For completeness, here is the lemma and proof.

For any rooted forest, a multiset of vertical paths partitioned into identical-path batches has a q-coloring so that every vertical query meets paths of exactly min(q, number of paths meeting it) different colors and each batch of m paths has min(q,m) colors. Process batches in increasing depth of their top node, paths in each batch consecutively. For a new nonempty path P with top t, a color's reach is the deepest vertex of P met by an earlier path of that color, or minus infinity. Choose a color of minimum reach. Among absent-reach colors choose minimum last, the deepest node on the root-to-t chain met by an earlier path of that color, or minus infinity. Break remaining ties by least uses in the batch; empty paths use distinct colors up to q. At any singleton query y, if a new path covers y and some color is absent there, that color has reach strictly above y (earlier meeting paths intersect the new one in a top segment), while present colors reach y. Thus singleton coverage is injective until q colors appear. For a vertical query with top u missing a color at the end, all meeting paths with tops at depth <=depth(u) pass through u, so have distinct colors. For each later meeting path with top t strictly below u, the missing color has absent reach and last above u; the chosen color has the same properties. Every previously processed path meeting the query has covered a vertex of the chain from u to t, so its color either has nonempty reach or last at or below u. The new path thus uses a color new to the query. Consequently a query missing a color meets pairwise differently colored paths. Within each identical-path batch, a used color has maximal reach (the bottom node), and if all reach values tie the least-used rule selects unused colors first. This establishes both assertions.

Batch the unreserved resources by their block-root labels, then apply the lemma. Each batch has <q resources and is injectively colored. Every target's unreserved marked-join neighborhood has exact diversity, so if t ultimately sees r<q colors it has at most r such neighbors.

## 4. Finish the bound

All resource neighbors of a residual target t arise either from a join within its own block or from marked joins in the big region. (Any big join incident to t would make it good.) Among unreserved local neighbors, each block-root resource class contributes at most r if t sees r<q colors, by batch injectivity. If t is pure at its block root, there are at most two resource classes in that block, hence at most 2r unreserved local neighbors, and the total is bounded by

    2r reserved + r marked unreserved + 2r local unreserved = 5r.

If t is frozen at the block root, it has no later resource neighbors at all; there are at most three local resource classes, giving <=2r+3r=5r. Repeated joins merely duplicate counts in this upper bound. Targets in R have empty R-neighborhoods by independence. This proves the theorem, with a finite constructive algorithm using only the supplied expression.

## 5. Scope and reproducibility

The crucial point is to reserve only minimal big classes ACTUALLY JOINED, not all big label classes. Requiring all label classes to be rainbow can impose artificial sibling constraints akin to the Pach–Tardos–Tóth obstruction even on path-only instances. The two-reserve lemma depends critically on having just three labels and on permanent freezing of targets containing R. It cannot simply be carried to four labels or to resources inducing edges. The earlier exact triangle-free and split results retain their stated scopes and stronger constants where applicable. This theorem handles arbitrary triangles on the target side, and gives a new route toward unrestricted cw3 by seeking a bounded palette of independent-resource reductions, or a more general reserve invariant.

The standalone [Python diagnostic](../sims/independent_resource_agent9.py) builds actual random and explicit three-label expressions, chooses independent restricted resource sets, checks the reserve intersection lemma and marked-join characterization, runs the vertical path algorithm, and checks all resulting inequalities. Fixed seed 920261203. Local result: PASS [8016, 11095, 3112, 8, 2.5] (expression/resource/palette cases, minimal reserve classes, marked joins, nonvacuous large residual targets, maximum observed missing-color ratio); the explicit cases include long late paths and two disjoint reserve classes. The analytic proof does not depend on these tests. No new original-problem count. Independent review requested.
