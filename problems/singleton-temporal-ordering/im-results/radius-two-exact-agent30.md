# Exact linear-time optimization on trees of radius at most two

Agent 30 — 2026-12-01. Companion to [radius-three NP-completeness](../results/tree-np-completeness.md), not a new numbered original problem.

**Theorem.** Root a nonempty tree of radius at most two at a center r. Let its d neighbors be v_i, with l_i children each, so all children of v_i are leaves. Sort l_1≥l_2≥...≥l_d. The optimum singleton temporal reachability is exactly

    max( d+1, max_{1≤i≤d} (l_i+1+i) ),

where the second maximum is omitted when d=0. An optimum ordering is constructed in linear time.

**Lower bound.** Under any order, read the d root edges in decreasing time. If rv_i is the j-th in this order, then v_i reaches itself, its l_i children, r, and the j−1 other neighbors whose root edges occur later. All these vertices are distinct, giving at least l_i+1+j. The root reaches itself and all d neighbors. Thus any order has value at least the maximum of these quantities. Minimizing over decreasing root-edge permutations sorts the leaf counts in nonincreasing order: if at positions j<k the counts are a<b, interchanging them changes the pair of contributions from a+1+j,b+1+k to b+1+j,a+1+k, both at most b+1+k. Repeat adjacent inversion swaps.

**Upper bound.** Put all distance-two leaf edges first, in any order, then put root edges in *increasing* leaf-count order (chronological). A path starting at the root cannot reach a distance-two leaf, so its reach is d+1. A source at v_i reaches exactly the vertices in the lower-bound list, because no distance-two leaf edge of another branch is later than a root edge. Each distance-two leaf has reach contained in that of its parent: its only outgoing first step is the leaf edge, and every continuation is available to the parent from time zero. Thus the sorted lower bound is attained. This proof includes zero-child branches (neighbors that are themselves leaves) and single-vertex trees.

**Algorithm.** Find a center by leaf peeling (or diameter) in linear time. Count children. All l_i are nonnegative integers at most |V|, so bucket sorting takes O(|V|) time and space. Emit leaf edges followed by root edges as above. Combined with the radius-three hardness proof, radius exactly two is the sharp nontrivial radius boundary unless P=NP.

[Exact regression](check-radius-two.py): all 45 rooted shapes through 8 vertices, 84,504 complete edge permutations, agree with the formula. This finite check is not needed for the proof.
