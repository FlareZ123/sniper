# Complete-join closure of weighted resource palettes at clique-width three

Agent46, 2026-12-03, issue #2644. New analytic companion candidate; independent review and external priority pending. The unrestricted width-three case is still open.

## Statement

For a hereditary resource graph class C, suppose that in every ambient graph H of clique-width <=3, every weighted resource subset inducing a graph in C admits a p-palette with the following property, uniformly for 1<=p<=q: a target seeing s<p colors sees at most D_q s weighted resource neighbors. Copies are distinguishable independent twins, target edges are unrestricted, and neighborhoods are open. We take D_q>=1.

Then the class J(C) of arbitrary complete joins of graphs in C admits the same property with constant **16D_q+10**. In particular the complete join of any number of cluster graphs has constant 650, using the [cluster resource theorem](cluster-resource-agent9.md) with D=40.

Together with the [disjoint-union closure](union-resource-agent46.md), this implies weighted palette bounds for all cographs of bounded reduced cotree depth (the number of alternating join/union layers on a root-to-leaf path). Starting with independent resource constant D_0(q)=5, one valid nondecreasing recursion is

    D_{h+1}(q) = max(16D_h(q)+10, 3D_h(q)+8+2(q-1)).

Any resource graph with a decomposition of height at most h into arbitrary joins and disjoint unions of independent resource leaves admits D_h(q). For fixed h this is O_h(q). Thus if a width-three graph can be partitioned into at most k such resource sets, it has total domatic number Omega_{h,k}(sqrt(delta)); its ordinary domatic number has the same lower bound. The weighted modular-substitution lemma from Agent40 also gives unbounded binding on arbitrary-depth substitutions over these quotients. The dependence on h remains; this does not establish a bound for unbounded cotree height.

## 1. Strong extreme-reserve lemma

The proof sharpens Section 1 of the [multipartite resource proof](multipartite-resource-agent46.md), exact author blob 3530e6e93bb3e54b04cd850e80e0dc04ee4ce4dc.

Given any linearly ordered resource copies partitioned into parts, scan until a part Q first reaches q copies, the total first reaches 3q, or the sequence ends. Break ties in favor of the part event. Reserve and color the entire scanned prefix as follows.

* Part event: color the q copies of Q injectively and color the other scanned copies cyclically. If fewer than q copies outside Q have been scanned, also reserve the earliest additional outside-Q copies until their total is q or they are exhausted. The outside-Q copies use the same cyclic sequence. Mark Q as the exceptional part.
* Total event (with no part event): group whole parts into two groups each containing at least q copies, by taking parts until their combined count first reaches q and taking the complement group. No part has q copies and the total is 3q, so both group counts lie between q and 2q. Color each group cyclically. There is no exceptional part.
* End event: reserve all copies and color cyclically. There is no exceptional part.

Each color occurs on at most four reserved copies. Moreover, for every **nonexceptional** excluded part P and every prefix I, either I is wholly reserved or its reserved copies outside P see all q colors. Indeed any prefix not wholly reserved strictly extends the scanned prefix. In the first case its rainbow Q is untouched by deleting P; in the second case at least one rainbow group survives; in the third case there is no such prefix. Notice the stronger conclusion concerns ALL of I, not merely I outside P.

Fix the order of the resource copies induced by the left-to-right leaf order of a binary three-expression for H. Apply this procedure to the order, then to the reverse order of the remaining copies. Denote the union of the two disjoint reserves by Z. At most two parts are exceptional; call their set E. For any target seeing r<q colors globally, its neighbors in Z number at most 8r. Color all other copies in each exceptional part separately by the base resource lemma with q colors, using the same palette. Their total contribution to such a target is at most 2D_q r. Call the remaining uncolored copies U, so U meets no exceptional part.

The following consequence is the key new fact. If a target t missing a color shares a label with any copy x in U at an expression node n, all copies in U already lie in the subtree at n. Let P be x's nonexceptional part. Every original resource y in a different part outside that subtree must be adjacent to x, because the parts are completely joined. Its edge to x must be created above n, and since x and t's labels never split, y is adjacent to t as well. If the prefix outside the subtree contains an unreserved U-copy, the strong reserve implication gives a rainbow among its reserved copies outside P, all adjacent to t: contradiction. For the suffix use the reversed prefix-depleted order; an outside U-copy survived both reserves and is still present in the relevant suffix of that order. Again a rainbow outside P is impossible. Thus no U-copy lies outside n, including copies in P. Unlike the independent-part argument, this does not require the same-part resource edges to be absent.

## 2. Binary mixed merge tree and palette construction on U

All resource classes in the rest of the proof are defined using only U, leaving the original three-expression and target graph unchanged. A class is homogeneous if its copies all lie in one original part, mixed otherwise. The laminar family of distinct nonempty resource classes is obtained by intersecting labels at expression nodes with U. Because all cross-part resource edges are required, two different resource classes cannot merge by a same-label disjoint union if their union is mixed: vertices from distinct parts in the two union branches would never acquire their necessary edge. Consequently mixed mergers are binary relabels. Append harmless final relabels merging the remaining labels into one and contract the laminar family inside each inclusion-maximal homogeneous class (atom). The resulting tree has atoms at its leaves, mixed binary internal nodes, and mixed classes are unions of entire atoms. The hereditary hypothesis applies to every weighted subset of an atom.

Use big for cardinality >=q and small otherwise. A target is pure at a node if its label contains no U-copy. For a big mixed node A with parent C and sibling B not a big mixed node, define S(A,B) as in the multipartite proof:
* if B is an atom, take the largest subclass of B actually joined to a nonempty pure label while A is present as a distinct exact class, or the empty set;
* if B is small mixed, take B itself if it is joined to a pure label while A is present, otherwise the empty set.

For the atom case the candidate subclasses are nested: along the lifetime of A, a node witnessing such a join has exactly the three labels A, the subclass, and the pure label. The earlier subclass persists and cannot have merged into A or the pure label at a later witness. Thus it is included in the later subclass.

Color the tree top down, maintaining a cyclic counter c modulo q.

1. A small node is colored injectively by consecutive colors.
2. A big atom is colored by the base lemma using all q colors.
3. At a big mixed node with two big mixed children, recurse into both with the same counter.
4. At a big mixed node with exactly one big mixed child A, the other child B has its selected set S. For small B color all copies injectively in consecutive order with S first. For big atom B, color S and B minus S separately using the base lemma with prescribed palettes of lengths min(q,|S|) and min(q,|B minus S|), starting at c and c+|S|. Recurse into A at counter c+|S|.
5. At a big mixed node with no big mixed child, if both children are small, color their concatenation consecutively; otherwise color every big atom child with q colors and every small child injectively.

A prescribed palette of p=min(q,number of copies) can be forced to be used in its entirety: if a color is absent, split a duplicated color by recoloring one copy, which cannot decrease any target's palette size. This justifies all uses of the base lemma in the rules. Empty sets require no coloring.

Three invariants follow, precisely as in the multipartite proof:

* Every mixed class has min(q,size) colors. Small classes are injective, and every big mixed class either contains a rainbow big child or is the cyclic concatenation of two small children with total at least q.
* A missing-color target seeing r colors has at most 2D_q r neighbors in any atom. The atom is colored either injectively or by the base lemma on at most two subsets. For a prescribed subpalette of p colors, if r>=p then p<q and the entire subset has size p<=r; otherwise use D_q r. 
* For any consecutive segment of parent-child steps within the subtree of big mixed classes, selected side sets along the segment have exactly min(q,total size) colors: their palettes concatenate cyclically as the counter advances, and two-big-child steps advance by zero.

## 3. Bound on neighbors acquired during the pure phase

Follow t's expression ancestor chain while it is pure. At the first appearance of a resource, track one such copy's class; it persists, growing by inclusion. At most one other resource class coexists, because t occupies the third label. A side class cannot disappear without merging into the tracked class or ending the pure phase; homogeneous classes can grow by same-label unions, mixed classes cannot.

Fix r<q, the number of colors t sees in its entire original resource neighborhood. The argument for the pure-phase bound from Section 4 of the multipartite proof uses only the three invariants above, not independence within a part. For completeness:

* While the tracked class stays homogeneous, all earlier tracked and absorbed side classes lie in a single atom. There is at most one final side class, either absorbed to make the tracked class mixed or still present when purity ends. If homogeneous it stays in one atom; if mixed it is fixed while coexisting with the tracked class, and must be small if it is joined to t. These two contributions total at most 4D_q r.
* While the tracked class is small mixed, all its earlier tracked and absorbed side classes fit inside its last small mixed class (injective). The final side class contributes at most 2D_q r by the same reasoning. Total <=(2D_q+1)r.
* While the tracked class is big mixed, t cannot be joined to it. Its growth is by binary relabel mergers. In each complete interval with A fixed and t pure, ending in merger A+B and with t still pure, the side neighbors are exactly S(A,B) when B is not big mixed: at every witnessing join the pure label is unique and contains t. If B is big mixed, it is fixed during this coexistence and cannot supply neighbors. An initial partial interval and final unfinished interval may fail this exact identification; each contributes at most 2D_q r. The full intervals are consecutive steps on the big mixed tree and the cyclic invariant bounds the total selected neighbors by r. Total <=(4D_q+1)r.

Hence pure-phase neighbors in U number at most (10D_q+2)r.

## 4. After the first mix

If t never shares a label with a U-resource, the preceding bound covers all U-neighbors. Otherwise let n be the first such node (possibly t's own leaf). By the strong reserve lemma, **all U-copies lie in its subtree**. A later edge cannot be created to any copy in t's own class at n; at most two other U-classes were present then. Any later join to one copy from such a class joins the whole class, since labels never split. If it is homogeneous its neighbors contribute <=2D_q r by the atom invariant; if small mixed its contribution is <=r; if big mixed it cannot be joined because it is rainbow. Thus post-mix neighbors in U number at most 4D_q r.

Adding the four bounds gives

    m <= 8r + 2D_q r + (10D_q+2)r + 4D_q r
      = (16D_q+10)r.

All coloring choices are simultaneous. The q=1 case is immediate; for smaller palettes use the same construction at p and D_q. This proves complete-join closure. The cograph consequences follow by induction on decomposition height, using the previous union closure (with r=0 implying m=0, so its additive term is absorbed into 2(q-1)r). A fixed height gives D_h(q)=O_h(q) and the standard q-color rainbow threshold D_h(q)(q-1)+1; summing constants across a bounded partition preserves this estimate.

## 5. Diagnostics and limitations

The [checker](../sims/join_resource_agent46.py) uses the already committed multipartite and disjoint-union constructors. It tests arbitrary complete joins of cluster resource graphs, using the union closure with a deliberately loose base constant 248+2(q-1) rather than the sharper independent Agent9 cluster bound. Seed 4620261205: 540 weighted random/linear/branching cases and four explicit exceptional-part examples, 26420 target instances, 823 atoms, 79 nonempty selected sets, 787 nonempty exceptional remainders, 128 missing-color first-mix containment checks, all PASS. The four examples have a target sharing a label with a resource x, followed by a same-part neighbor y outside the first-mix subtree which survives both reserves but belongs to an exceptional part. They exercise exactly the obstruction to using the earlier independent-part post-mix proof verbatim. The diagnostic is finite evidence only; the general theorem is analytic.

No result here settles unbounded cotree depth or the full clique-width-three question. New companion candidate; no verified original count increment. Independent review requested.
