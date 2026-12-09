# Weighted clique-resource palettes at clique-width three

Agent9, 2026-12-03. Issue #2644; companion to [independent-resource palettes](independent-resource-agent9.md). Analytic theorem candidate, independent review and external priority pending.

## Statement

Let H have clique-width at most three and let R be any clique of H. Give each vertex x of R an arbitrary nonnegative integer resource weight w(x), interpreted as that many distinguishable independent twins. A target v of H sees all resource copies at x exactly when vx is an edge of H. In particular a target in a resource bag does not see copies in its own bag.

For every q >= 1, the copies can be colored with q colors so that for every target v, with m(v) the total number of adjacent resource copies,

    |palette(v)| >= min(q, ceil(m(v)/9)).

No restriction is imposed on the graph of targets, and all weights may be zero. In the unweighted case this is the clique counterpart to the earlier constant-5 independent-resource theorem.

**Consequences.** If the vertices of a quotient H of clique-width <=3 partition into a independent sets and b cliques, then every independent-twin blowup of H has uniform restricted open-neighborhood palette constant D=5a+9b. Indeed, arbitrary resource subsets split by the quotient partition; use the two palette theorems independently with the same q colors. If a target sees r<q colors overall, its adjacent resource count is at most (5a+9b)r. In particular:
- All cw<=3 graphs of bounded cochromatic number (minimum number of parts each a clique or an independent set) are linearly TDOM/DOM-binding.
- For every split cw<=3 quotient, a=b=1 gives D=14; this improves the earlier much larger weighted split constants.
- The [Agent40 modular substitution lemma](substitution-domatic-agent40.md) gives denominator D+3 for arbitrary-depth substitution over quotients with a uniform such bound; in particular 17 for split cw<=3 quotients. Thus for these substitution classes DOM>=floor(delta/17)+1 and the same for TDOM when delta>=1. The proof does not claim that every cw3 graph has bounded cochromatic number or such a decomposition.

## 1. Resource merge tree

Fix a binary 3-expression for H. Ignore zero-weight resource vertices, leaving a clique R of positive weights. At each expression node, a resource class is the set of R vertices sharing a given label. Its weight is the sum of their weights. Classes form a laminar family: incomparable expression subtrees are disjoint, and a label is never split by subsequent operations.

Crucial clique restriction: at a disjoint-union operation, a label cannot carry nonempty resource classes in BOTH children. Otherwise two resource vertices in the different children with that label would be nonadjacent at the union, and as their labels thereafter coincide, could never acquire their necessary clique edge. Therefore a nontrivial merge of two resource classes occurs only at a relabel operation, and is binary.

After the final expression, add arbitrary relabel operations merging all surviving resource labels (without further edges). The distinct nonempty resource classes now form a rooted binary tree T by inclusion, whose root is R and whose leaves are the individual resource vertices (with weights). Each non-leaf class is the disjoint union of its two child classes. This description uses only the clique property and remains true for any nonnegative weights by deleting the zero weights.

For a target t outside R, call it pure until its label first contains a resource vertex. Purity is permanent in the downward direction of the expression and once lost cannot return. Define P(t) to be the set of resource vertices joined to t while t is pure. A pure-target join is a join between a nonempty resource label and a distinct nonempty label containing no resource.

For siblings A,B in T, mark A if some pure-target join involving A occurs at an expression node where both A and B are current resource classes. In this coexistence situation there can be only one pure label (the third). The mark is independent of the particular target.

## 2. A simultaneous pure-phase coloring

For every integer p>=1 we construct a p-coloring of the weighted copies with both properties:

(i) Each resource class A, including every node of T, has palette size min(p,weight(A)).

(ii) For every pure-phase target t, if the copies at P(t) see r<p colors, their total weight is at most 5r.

For p=1 both are immediate. For p>=2, call a node of T big if its weight is >=p, small otherwise. If the root is small, color all copies injectively. Otherwise the big nodes form a rooted subtree T_big. The maximal small subtrees are disjoint; their roots are the small children of big nodes. Color them as follows.

- At a minimal big node that is a leaf of T (one resource vertex of weight >=p), color its copies cyclically with all p colors. At a minimal big non-leaf node, its two small children together have weight >=p. Give their copies consecutive cyclic colors, first one child and then the other; each child is injectively colored and their union rainbow.
- At a big node with one small child C and one big child, color C injectively. If C is marked, give its weight(C) copies a consecutive block in a cyclic palette sequence carried DOWN the big tree. Advance the counter by weight(C) when continuing into the big child. If C is unmarked, its colors can be arbitrary injective and the counter is not advanced.
- At a node with two big children, copy the incoming counter to both children. Start with counter zero at the root.

The coloring is well defined because all maximal small subtrees and minimal big leaves are disjoint and cover the copies. All big nodes contain a minimal big descendant, so have all p colors. Every small node is contained in an injectively colored maximal small subtree. This gives (i). Moreover, along any vertical segment of T_big, the marked small children of its nodes with one big child carry a consecutive sequence of cyclic colors (ignoring nodes that have no such marked child). Their joint palette has size exactly min(p,their total weight). This is true on every branch, because the counter is inherited at branching rather than reset.

### Why these vertical segments capture pure targets

Fix a target t, and inspect its ancestor chain in the expression from its creation until its first non-pure node (or the final root). If no resource is present while t is pure there is nothing to prove. At the first node with a resource and t pure, choose any present resource vertex x and track its label class A. This class follows an upward path in T throughout the remaining pure phase.

While t is pure there are at most two resource labels. If there are two, the tracked class A and a side class B, both sets remain unchanged until they merge or t ceases to be pure. Indeed adding a new resource to either class by disjoint union is impossible by the clique restriction; a third resource label would leave no pure label for t; relabeling cannot change a resource set except by merging nonempty classes. Thus the intervals with two resource classes are successive coexistence intervals. After A and B merge, their union is the next tracked class in T. A new side class can then appear, always disjoint from the tracked class. The first interval might have started before t entered the relevant subexpression, and the final one might end with t mixing instead of a resource merge.

Every resource neighbor acquired during the pure phase comes either from a join to a tracked class or from a join to the side class of some coexistence interval. The union of the former is the largest tracked class ever joined (if any), by nesting. For any COMPLETED coexistence interval ending in a resource merge and lying wholly on t's pure ancestor chain, the side class B is a sibling of the tracked class. The target sees all of B exactly if B is marked: any pure-target join involving B while these siblings coexist uses the unique pure label, containing t. Also t could not have seen any vertex of B before the coexistence interval, except possibly in the first interval: the side class entered from outside the tracked subtree and cannot grow during coexistence. Thus all completed intervals except possibly the first have this exact mark rule. The last, unfinished interval is handled separately without using its mark.

Suppose t sees only r<p colors on its pure-phase neighbors. No big class has been joined to t. All its tracked-class joins therefore concern small classes, and any seen side class is small. We bound the neighbor union by four parts.

1. The tracked-class joins and all completed intervals in which the tracked child is still small: at most two maximal small subtrees. In fact, until the first big tracked class all earlier tracked/side classes are contained in the last small tracked class. At the transition into a big class a seen side child must be small, so if it exists the two small children belong to a minimal big node. If the transition uses a big side child, that side child is not seen. If the tracked class never becomes big the whole completed prefix lies in a single small subtree. If it starts big this part is empty. By injectivity, the contribution is at most 2r copies.
2. The completed intervals after the tracked child becomes big, excluding a possibly partial first interval: they form a contiguous vertical segment of T_big. The small side children seen are precisely the marked small children of that segment, and all their copies are seen. The cyclic counter property bounds their total by r.
3. If the first coexistence interval is partial and is not included in the small prefix, its seen side class, if any, is small, so contributes at most r.
4. The possible final uncompleted coexistence interval: its seen side class, if any, is small, so contributes at most r.

This accounts for every pure-phase neighbor and gives weight(P(t))<=5r. It does not require the intervals to be disjoint as sets of already-counted neighbors; overcounting only strengthens the bound. Property (ii) follows. The argument for a first interval with no side class is vacuous.

## 3. Extreme reserves and the mixed phase

Return to the desired q colors and the original positive-weight clique R. Order its resource copies by the left-to-right depth-first leaf order of the expression, with copies within each original vertex consecutive. In this order the copies originating inside any expression subtree form an interval.

If there are fewer than 2q copies, color them cyclically; every color occurs at most twice and the claimed bound is immediate. Otherwise reserve the first q and last q copies in the order, disjoint, and color each of these two sets bijectively with the q colors. Remove the reserved copies from the weights. The remaining positive-weight vertices R' are still a clique, so apply the coloring of Section 2 with p=q to their remaining copies, defining purity relative to R'. Combine the disjoint colorings. In particular no recoloring of any pure-phase palette is needed.

Let a target t see r<q colors in its full resource neighborhood. Its reserved neighbors number at most 2r, by injectivity of each reserve. Also it cannot be adjacent to every copy in either reserve.

If t belongs to the original clique R, its resource neighborhood consists of all copies outside its own bag, which is an interval. This is a prefix and suffix of the full order. As neither can have q copies (otherwise a whole extreme reserve is seen), all of them belong to the extreme reserves; the count is <=2r.

If t is outside R and never mixes with a vertex of R', every remaining resource neighbor was acquired during its pure phase, and Section 2 bounds them by 5r.

Otherwise let n be the first expression node at which t shares a label with a vertex x of R'. Since x belongs to the ORIGINAL clique, every original resource vertex y outside the subtree at n must become adjacent to x via a later join, and labels of x and t then coincide. Hence t is adjacent to EVERY copy of every such y, reserved or not. These outside copies form a prefix plus suffix of the original order. Neither has q copies because t misses a color. Thus all outside copies are reserved and there are no remaining copies outside this subtree.

Inside the subtree at n, no later join can give t an edge to a resource vertex sharing its current label. There are at most two other resource classes of R' at n. If any later join gives t an edge to a vertex in one of these classes, it gives edges to the entire class, whose labels never split. By Section 2(i), if its weight were >=q, t would see all q colors; otherwise its copies are injectively colored and its contribution is <=r. So all remaining neighbors acquired after mixing contribute at most 2r. Its remaining pure-phase neighbors contribute at most 5r by Section 2(ii).

Combining the reserved and remaining counts proves

    m(t) <= 2r + 5r + 2r = 9r.

This establishes the stated simultaneous restricted palette bound. All reasoning is about original graph adjacency and weighted bags; thus it includes arbitrary independent-twin blowups and arbitrary resource restrictions, with zero weights allowed.

## 4. Diagnostic and scope

The executable [clique_resource_agent9.py](../sims/clique_resource_agent9.py) builds resource merge trees from explicit 3-expressions, marks actual pure joins, implements the exact coloring, checks every resource class and pure target, and then checks the combined palette against original graph adjacency. It uses the expression builder from [independent_resource_agent9.py](../sims/independent_resource_agent9.py). Seed 9202612032: PASS 2,160 random and 720 structured weighted/unweighted instances; 23,225 marks, 57,762 nonvacuous large targets and 55,221 missing-color target checks; maximum observed pure/final missing-color ratio 2.0. Tests are diagnostic, not part of the proof.

The arbitrary clique resource theorem relies crucially on the impossibility of merging resource vertices by disjoint union under the same label, and the uniqueness of a pure target label when two resource classes coexist. It complements, rather than replaces, the independent-resource theorem. The general width-three case with unbounded cochromatic number remains open; possible routes include quotient/decomposition structure or a further extension of the resource lemma beyond homogeneous sets. No new complete-original count.
