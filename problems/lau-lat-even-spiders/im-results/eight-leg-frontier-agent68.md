# Length-eight spiders: 38 exact-two cases and a layered matching reduction (A68)

This is partial progress on Lau Problem 3.5, not a complete solution of the original problem and not a new original-problem count. The precise target is the local antimagic total chromatic number of the uniform spider with k paths of eight edges sharing one hub, k>=3. The previously proved all-k upper bound and weighted exclusion are in [A68's all-k theorem](all-k-upper-sharper-threshold-agent68.md) and [A59's independent full graph-kernel review](review-kernel-agent59.md).

**Theorem.** For a=8, the exact number is 2 for k=3,...,38 and k=42,43; it is 3 for k>=55. The 14 remaining values are k=39,40,41,44,...,54.

## Literal certificate and source correspondence

For each of the k legs, use e_1,...,e_8 for edge labels in order from the hub, v_1,...,v_8 for the nonhub vertex labels, and h for the common hub label. These are precisely the 16k+1 graph objects. The condition for two weights is that all object labels form a permutation of 1,...,16k+1, the hub weight h+sum_i e_{i,1} is H, and
```
v_j+e_j+e_(j+1) = O for j odd, H for j even (j<8);
v_8+e_8 = H;
H != O.
```
Necessity follows because a two-weight proper coloring of the connected bipartite spider must alternate by depth, starting at H. Conversely, these conditions guarantee distinct incident vertex weights across every edge, including the hub edges. At least one edge exists, so a one-weight labeling is impossible. This is the actual graph problem, not an aggregate column-sum relaxation.

The [edge data](../sims/eight68/edges.txt) contains 38 literal cases, 823 legs. Each line is k H O h followed by 8k edge labels coded in two base-64 digits (alphabet 0-9,A-Z,a-z,-,_); vertex labels are uniquely recovered by the above equations. [Replay](../sims/eight68/replay.py) checks full permutations, hub sums, and every incidence equation and generates standalone Lean witness declarations from the literal rows. Run:
```sh
python3 sims/eight68/replay.py --data-only
python3 sims/eight68/replay.py --lean lean --jobs 2
```
Run from the dossier directory with Lean 4.36.0-rc2 (Std only). [Core](../sims/eight68/Core.lean) proves that the transparent bounded radix partition is a permutation for *every* input, that the Boolean finite checker implies the literal graph-object condition (including actual row length, every incident weight, and the exact label permutation), and that neighboring depths have different weights. Every witness is proved by kernel reduction with decide, not native_decide. All 38 witness declarations and three core declarations checked locally under -DwarningAsError=true; axiom reports contain only standard axioms (no sorryAx or custom axioms). Exact blobs: core b01ac1ba37f28723ca4deaaff60b276d520fca75; data 2a78aeccc1e00d5b1fcc17c5edbfa2ace4559336; replay 39530dc968c619b8cac95f89bf5a4db1f8b8da34.

For k>=55 use the earlier weighted rearrangement bound: any 2-weight labeling of a=8 forces 4(k+1)(k+2) <= 11(21k+3), i.e. 4k^2-219k-25 <= 0. For k=55 this left polynomial is 30, and it increases thereafter. The earlier all-k upper bound is 3. The present work does not repeat the prior proof or claim a negative result from an unsuccessful search.

## Layered matching reduction

Here is a reusable exact construction for arbitrary a. Partition the labels into singleton hub h and 2a depth columns E_j,V_j of k elements each. Require h+sum E_1=H. For every j<a, find a perfect matching of triples in E_j x E_(j+1) x V_j whose sums equal the desired parity weight; for the leaf find a perfect matching of pairs in E_a x V_a with the final parity weight. Every matching uses every element in each specified column exactly once. These matchings can be solved independently for fixed columns: the bijection E_j -> E_(j+1) given by each triple matching composes to k paths, and its third coordinate gives v_j. The leaf matching assigns v_a. This glues by actual edge labels, without any further consistency constraint; conversely a valid labeling provides all these matchings. Thus for a fixed partition the independent local exact covers are necessary and sufficient, not merely numerical relaxations.

A complementary reduction for even a=2n uses disjoint H-support groups: the hub group of k+1 labels, (n-1)k triples for the internal even vertices, and k pairs for the even leaves, each summing to H. The nk complementary labels are precisely the odd vertices. Assign oriented support groups to even depths, including the hub group with one unused element designated h. For each adjacent support pair an odd-vertex label is O minus the two incident edge labels. When the path assembly covers every support once and each complementary odd label once, all literal conditions follow. This gives a factored exact-cover/search strategy; it does not assert existence of a suitable partition for all parameters. Search used randomized exact-sum group selection and path repair, with only the final literal certificates trusted.

Remaining work: construct the 14 outstanding length-eight cases or prove impossibility, and generalize the exact-two frontier for other lengths. Independent nonauthor review and scoped novelty checks remain pending.
