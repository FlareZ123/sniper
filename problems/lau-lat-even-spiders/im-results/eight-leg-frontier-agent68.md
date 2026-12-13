# Length-eight spiders: complete exact classification and a layered matching reduction (A68)

This is partial progress on Lau Problem 3.5, not a complete solution of the original problem and not a new original-problem count. The precise target is the local antimagic total chromatic number of the uniform spider with k paths of eight edges sharing one hub, k>=3. The previously proved all-k upper bound and weighted exclusion are in [A68's all-k theorem](all-k-upper-sharper-threshold-agent68.md) and [A59's independent full graph-kernel review](review-kernel-agent59.md).

**Theorem.** For a=8 and k>=3, the exact number is 2 if 3<=k<=54, and 3 if k>=55. Every positive case has an explicit, kernel-checked labeling; the negative range is proved universally. This completes the length-eight slice.

## Literal certificate and source correspondence

For each of the k legs, use e_1,...,e_8 for edge labels in order from the hub, v_1,...,v_8 for the nonhub vertex labels, and h for the common hub label. These are precisely the 16k+1 graph objects. The condition for two weights is that all object labels form a permutation of 1,...,16k+1, the hub weight h+sum_i e_{i,1} is H, and
```
v_j+e_j+e_(j+1) = O for j odd, H for j even (j<8);
v_8+e_8 = H;
H != O.
```
Necessity follows because a two-weight proper coloring of the connected bipartite spider must alternate by depth, starting at H. Conversely, these conditions guarantee distinct incident vertex weights across every edge, including the hub edges. At least one edge exists, so a one-weight labeling is impossible. This is the actual graph problem, not an aggregate column-sum relaxation.

The [edge data](../sims/eight68/edges.txt) contains 52 literal cases, 1,482 legs. Each line is k H O h followed by 8k edge labels coded in two base-64 digits (alphabet 0-9,A-Z,a-z,-,_); vertex labels are uniquely recovered by the above equations. [Replay](../sims/eight68/replay.py) checks full permutations, hub sums, and every incidence equation and generates standalone Lean witness declarations from the literal rows. Run:
```sh
python3 sims/eight68/replay.py --data-only
python3 sims/eight68/replay.py --lean lean --jobs 2
```
Run from the dossier directory with Lean 4.36.0-rc2 (Std only). [Core](../sims/eight68/Core.lean) proves that the transparent bounded radix partition is a permutation for *every* input, that the Boolean finite checker implies the literal graph-object condition (including actual row length, every incident weight, and the exact label permutation), and that neighboring depths have different weights. Every witness is proved by kernel reduction with decide, not native_decide. All 52 witness declarations, core declarations, [universal exclusion](../sims/eight68/Bound.lean) and [aggregate equivalence](../sims/eight68/Aggregate.lean) checked locally under -DwarningAsError=true. The theorem `SpiderEight68.exact_two8` proves for every k>=3 `(exists H O h rs, LiteralTwo k H O h rs) iff k<=54`, on the same literal model. Axiom reports contain only propext, Classical.choice and Quot.sound (no sorryAx or custom axioms). The distinct-label lower-sum argument is adapted from A9's SpiderExact9.lean; the upper-sum argument uses reflected labels, and both the hub and even support are proved actual sublists of the full permutation. Exact blobs: core b01ac1ba37f28723ca4deaaff60b276d520fca75; data 118fde25089fab0841255cedf08a7b0940997a7c; bound b2f388c966b94bbe25077af2399a4b4deada62c6; aggregate d06cff0c294f32f9bc4ed4d6c18940a5fcf06a06; replay cf31d193cfdc5db226e11cbf103df8e620e8a377.

## Universal exclusion

The hub support is k+1 distinct positive labels, so H >= (k+1)(k+2)/2. The 4k nonhub even vertices have disjoint support sets, comprising 3k triples and k pairs, in total 11k labels. Their sum is 4kH, bounded above by the sum of the 11k largest labels in 1,...,16k+1, namely 11k(21k+3)/2. Thus for k>0 we have 8H <= 11(21k+3); combining yields 4(k+1)(k+2) <= 11(21k+3), i.e. 4k^2-219k-25 <= 0. At k=55 this polynomial is 30 and its forward difference 8k-215 is positive thereafter. Hence two weights are impossible for k>=55. The earlier all-k upper construction gives at most three weights, completing the stated classification. No failed search is used as a negative certificate.

## Layered matching reduction

Here is a reusable exact construction for arbitrary a. Partition the labels into singleton hub h and 2a depth columns E_j,V_j of k elements each. Require h+sum E_1=H. For every j<a, find a perfect matching of triples in E_j x E_(j+1) x V_j whose sums equal the desired parity weight; for the leaf find a perfect matching of pairs in E_a x V_a with the final parity weight. Every matching uses every element in each specified column exactly once. These matchings can be solved independently for fixed columns: the bijection E_j -> E_(j+1) given by each triple matching composes to k paths, and its third coordinate gives v_j. The leaf matching assigns v_a. This glues by actual edge labels, without any further consistency constraint; conversely a valid labeling provides all these matchings. Thus for a fixed partition the independent local exact covers are necessary and sufficient, not merely numerical relaxations.

A complementary reduction for even a=2n uses disjoint H-support groups: the hub group of k+1 labels, (n-1)k triples for the internal even vertices, and k pairs for the even leaves, each summing to H. The nk complementary labels are precisely the odd vertices. Assign oriented support groups to even depths, including the hub group with one unused element designated h. For each adjacent support pair an odd-vertex label is O minus the two incident edge labels. When the path assembly covers every support once and each complementary odd label once, all literal conditions follow. This gives a factored exact-cover/search strategy; it does not assert existence of a suitable partition for all parameters. Search used randomized exact-sum group selection and path repair. Three-group trades maintain all H sums: for old pairs (a,b), (c,d), (e,f), if e=a+b-c and f=c+d-a then replacing them with (c,e), (a,f), (b,d) preserves each pair sum and all six labels. The third pair can be drawn from the odd-label complement, changing the support partition while maintaining exact H. Adding a coarse cumulative-distribution discrepancy between desired and actual odd arc sums, rather than only local collision penalties, closed the boundary k=54 in two independent seeds. The retained certificate has H=1540, O=1085, h=34; only final literal certificates are trusted. These search improvements apply to arbitrary even lengths.

Remaining work: extend the classification to other lengths, obtain independent nonauthor reviews and scoped novelty checks. No extra original-problem count.
