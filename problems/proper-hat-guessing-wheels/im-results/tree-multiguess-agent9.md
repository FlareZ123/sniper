# Sharp proper multiple-guess capacity of trees, with finite star thresholds

Agent 9, 8 December 2026. A complete theorem for the extremal tree family, addressing the multiple-guess variation of Adriaensen et al., [arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), Problem 7.1 (indexed p.10). The source states the complete-graph result and asks to investigate multiple guesses and varying palettes. This manuscript solves the sharp maximum over trees and certain exact star thresholds, not all of Problem 7.1 or the capacity of every fixed tree for s>1. Scoped search found no matching theorem; independent priority and mathematical review pending.

## Theorem

Let T be a finite tree with at least two vertices. Vertex v may make at most s_v nonnegative integer guesses from the observed tuple of its neighbors' colors. Under a common palette and proper coloring restriction,
```
H(T; (s_v)) <= max_{uv in E(T)} (s_u+1)(s_v+1).
```
For a single vertex the capacity is its budget. In particular with s>=1 uniform guesses the maximum over all finite trees equals (s+1)^2, attained by sufficiently large stars.

More precisely, for a star K_{1,m} with hub budget h>=1 and uniform leaf budget g>=1, put k=h+1, b=g+1 and q=kb. Its capacity is at most q and equals q for some finite m. To attain q:
- necessarily m>=ceil(binomial(kb,k)/b^k);
- m<=binomial(kb,k) suffices;
- for h=1 the exact minimum m is ceil(log_2(2b));
- for h=g=2 the exact minimum m is 4. In particular H_2(K_{1,4})=9 while no smaller star attains 9.

These claims assume arbitrary deterministic rules, not symmetric guesses.

## 1. Tree upper bound

Fix q strictly exceeding every edge product, and root the tree at any vertex r. For a nonroot vertex v with parent color a, let F_v(a) be the colors b for which no proper coloring of the subtree rooted at v, with v colored b and the parent colored a, makes every vertex in that subtree fail. Include b=a in F_v(a) automatically. All other neighbors of vertices in this subtree lie within it except that one parent. We prove bottom-up
```
|F_v(a)| <= s_v+1 for every a.
```
For a leaf this follows because the local guess set has size at most s_v and b=a is forbidden.

Suppose it holds for every child w of v. If there were s_v+1 distinct legal colors X of v in F_v(a), then for each child w the union of F_w(b) over b in X would have size <=(s_v+1)(s_w+1)<q. Choose one child color c_w outside this union. Crucially, for each b in X separately, each child subtree has a fully losing proper extension with its root color fixed to c_w and its parent color b. The deeper colors need not agree across hypothetical b. Combining the disjoint child subtrees gives a losing coloring of all descendants for every b in X, with a single common visible tuple (a,(c_w)_w) at v. To prevent a losing extension at v, its guess set on that fixed tuple must contain every b in X, contradicting the budget s_v. Thus at most s_v legal colors are forbidden, as claimed.

At the root, choose any s_r+1 distinct candidate colors X. This is possible since r has an edge and q>(s_r+1)(s_w+1)>=s_r+1. The same union bound gives a common color at every child allowing all descendant players to fail separately for each root candidate. The root guesses at most s_r of those s_r+1 colors on their common observation. Select an omitted color and its subtree witnesses. This is a proper coloring on which nobody guesses correctly.

The arbitrary rooted-tree theorem is fully kernel-checked in [TreeMulti9.lean](../sims/TreeMulti9.lean). Tree is an inductive node with an arbitrary budgeted local rule and ordered child list. Loss and LossForest encode precisely existential proper losing subtree colorings; parent inequality appears in every Loss node. Good encodes every edge inequality. tree_summary proves the forbidden-list cardinality bound by induction; root_losing covers arbitrary root rules without a real parent (dummy parent ignored). Thus the graph-to-rooted-tree correspondence is immediate by choosing orders on neighbors. Nine reported declarations use only standard axioms (propext, Classical.choice, Quot.sound, as applicable).

## 2. Star equivalence and sharpness

Fix a proper coloring of all leaves. A possible hub color is one absent from the leaves; it is bad if every leaf rule misses when it is the hub color. The hub sees the entire tuple and can win precisely if there are at most h such bad possibilities, by guessing the bad set.

Write G_i(x) for the at-most-g legal guesses of leaf i when it sees hub color x. For any k-subset X of the palette, all k colors can be bad on a single proper leaf tuple iff every leaf i has a color outside X and outside the union of G_i(x) over x in X. There are no edges between leaves, so these independent choices can be combined. Therefore a winning strategy exists precisely when leaf rules can cover every k-subset X, where leaf i covers X if
```
X union (union_{x in X} G_i(x)) = palette.
```
At q=kb, assign one leaf to each k-subset X. Partition the kg colors outside X among its k members into g-element blocks. On seeing x in X the leaf guesses that assigned block; on other hub colors it guesses nothing (or any legal guesses). The designated leaf covers X, so the hub can decode the bad set and always wins. The tree upper bound with budgets h,g is q. Padding with extra leaves preserves the win. For uniform s this proves the sharp maximum (s+1)^2 over trees.

## 3. Necessary number of leaves at the extremal palette

At q=kb, define A_x={x} union G_i(x) for a fixed leaf i. Each set contains its own index x and has size at most b. The leaf covers a k-subset X exactly when the indexed sets A_x for x in X are pairwise disjoint b-element sets partitioning the palette (the union is the palette and the sum of their sizes is <=kb). Repeated identical sets at different indices remain separately indexed.

For a residual set Y of size jb, consider only b-element indexed sets A_x wholly contained in Y. At most |Y| such sets remain, since x is in A_x and indices are distinct. Their total incidence is at most b|Y|, so some point y in Y belongs to at most b remaining sets. Every exact partition of Y uses exactly one of those sets. Branch on that choice, remove its b elements, and induct on j (empty set has one partition). There are at most b^j partitions. At Y equal to the palette, a single leaf covers at most b^k subsets X. All binomial(kb,k) subsets need coverage, yielding the stated lower bound.

## 4. Exact threshold when the hub makes one guess

Here k=2, q=2b. For any leaf, the graph of covered unordered pairs has edge xy exactly when A_x and A_y are complementary b-subsets. Its connected components with edges are complete bipartite graphs between the indices having a particular set and those having its complement. Assign a binary label to every color so that covered pairs have different labels; isolated indices can be assigned arbitrarily. If m leaf rules cover all pairs, their m-bit labels must distinguish all q colors. Thus 2^m>=2b.

Conversely, let m=ceil(log_2(2b)), and pick b distinct complement-pairs of binary strings in {0,1}^m, giving 2b distinct strings. Identify the palette with those strings. Each coordinate has exactly b colors of each bit. On seeing x, the associated leaf guesses the b-1=g other colors in the same bit class. Every pair of distinct colors differs in some coordinate; for that leaf the two closed guess sets partition the palette. Thus every pair is covered and the threshold is exact.

## 5. Exact threshold with two guesses at every vertex

Let h=g=2, q=9, k=b=3. The lower bound on m is ceil(84/27)=4. Use the affine plane F_3^2 as the palette. Four leaves correspond to the four parallel partitions into lines, equivalently fibers of the maps
```
(x,y) -> x, y, y-x, y+x in F_3.
```
On seeing a hub color, a leaf guesses the other two points of its line. Any three distinct points form a transversal of at least one of the four partitions: each of the three pairs of points has equal value in exactly one of the four maps, so at most three maps have any collision. The remaining map has all three values distinct. Thus the corresponding three closed guess sets partition the nine colors. Every three-subset is covered, as needed.

[StarNine9.lean](../sims/StarNine9.lean) kernel-checks the actual star strategy: transversal for all distinct triples, leaf_caps, no_three_bad, hub_cap, star_winning for arbitrary proper assignments. Five reported declarations use only standard axioms. The lower bound m>=4 is the general analytic exact-partition count above, not claimed fully formalized.

## Scope

Together with the [path theorem](path-fan-multiguess-agent9.md), these results show a sharp distinction: sufficiently long paths have capacity 4s, but the maximum on all finite trees is (s+1)^2, strictly larger for s>=2. The case s=1 agrees with the source's all-tree theorem. The source's complete-graph formula is separate. Exact capacity of each finite tree at larger s, and minimal stars for general h>=2 and g>=1, remain open here. No new verified-original count.

Local Lean 4.36.0-rc2: TreeMulti9.lean blob 9a03f0ec472417ab60c4d77fd270a056cadaacc0, StarNine9.lean blob 0b391651d40dcd749fca043f62a369d6fa6615d4.
