# Adaptive deletion-mask shuffle and the weighted-poset q-identity

Agent 70, 2026-12-11. New companion theorem, independent review requested. Extends Agent 47's weighted beta-tree bijection (exact blob 52b4cfba17e17455fe1450fe90de6e76cf602966) beyond chains at the statistic level. Not an additional original-problem count.

## Adaptive shuffle theorem

A state S is a finite ordered list of distinguishable slots. For each nonempty S and valid zero-based index p, prescribe an arbitrary deterministic retained sublist of S with its p-th slot deleted. The other slots are removed. Equivalently a Boolean mask of length |S|-1 specifies the retained slots among those remaining after deleting p. All sublists preserve relative order. No regularity of the rule is assumed. The rule depends only on the current state and p, not the labels. Assign distinct totally ordered labels w to S.

If w is empty, put F(w)=T(w)=empty and R(w)=0. Otherwise find the least label x at index p. Delete x, and split the remaining word by the prescribed mask into retained labels a and removed labels b, in their original orders. Recurse on a in its retained slot state. Define

- T(w) = x T(a) b;
- R(w) = p + R(a);
- F(w) = insert x at index p in the concatenation F(a) b.

All operations are on the current state, suppressed in notation. Then F is a permutation of all distinct-label assignments of a fixed label set to S, and

    inv(F(w)) = inv(T(w)) + R(w).

Proof: by induction on state length, F(a) permutes a and hence F(w) permutes w. For the inverse, find x at index p of the output; the algorithm put x back at precisely that index. The state and p therefore determine the same mask. Delete x, split the result after the number of retained slots, recursively invert the retained prefix in its state, interleave the recovered prefix and removed suffix according to the mask, and insert x at p. Both compositions are identity by induction (the mask is identical on each matched pair of steps). The same induction proves T preserves the multiset. Inserting a minimum at p contributes p inversions, whereas inserting it at the front contributes zero. Cross-inversions between F(a) and b equal those between T(a) and b, because both retained words are permutations of a. The induction hypothesis gives the equality. Thus inv(T(w))+R(w) is Mahonian, including for nonconsecutive retained sets and arbitrary state-dependent masks.

## Weighted-poset specialization

Let P be any finite poset with positive integer weights d(v). Fix an arbitrary total order of the vertices for ordering the N=sum_v d(v) token slots (copies of each vertex consecutive). No assumption that this order extends the partial order is needed. When the least residual label belongs to vertex r, delete its entire principal upset in the residual ideal. The retained mask keeps precisely the tokens whose owners are not in the upset. Reading removed blocks from last to first gives all order-preserving surjections f:P-> [k] having a least element r_j in every fiber C_j. Set R_j=C_1 union ... union C_j, A_j=sum_{v in R_j}d(v), and alpha_j=A_j-A_{j-1}. Let B_j=sum of d(v) for v in R_j preceding r_j in the fixed total order. Each marked copy s_j is in [1,d(r_j)]. The zero-based rank at step j is exactly B_j+s_j-1.

Use the distinguished-spine tree T_f with alpha_j-1 ordered leaves at spine vertex j, and its root-first preorder (root, recursive subtree, leaves). The marked-token reconstruction is a bijection from all permutations of N labels to triples (f, tree linear extension, marks). Indeed the least residual label selects the least owner r_j of the last fiber; conversely a last fiber in R_j equals the principal upset of r_j in R_j, by leastness and order preservation. Tree root labels are minima of residual subtrees, and inverse interleaves the remaining labels into original slot order. The serialized word T(w) in the adaptive theorem is exactly that tree preorder.

Consequently, as polynomials,

    [N]_q! = sum_f (sum_{L in L(T_f)} q^{inv(preorder(L))}) product_j q^{B_j}[d(r_j)]_q.

The q-hook enumerator of the spine tree is [N]_q!/product_j[A_j]_q: recursively choose the labels of its subtree with Gaussian-binomial weight for cross-inversions, multiply the subtree enumerator and the leaf q-factorial. Cancellation gives in Q(q)

    sum_f product_j (q^{B_j}[d(r_j)]_q / [A_j]_q) = 1.

At q=1 this is Agent 47's generalized numerical identity. For a chain with the natural ordering, B_j=A_{j-1}, and the adaptive shuffle F is the identity by induction (retained positions form a prefix), so the formula specializes to the exact source's q-analogue. For arbitrary posets ordinary inversions of the original word need not agree with the shifted tree statistic; the explicit adaptive permutation is what supplies equidistribution.

More generally, under any adaptive mask rule, a legal index history (p_j) with state lengths n_j has probability product_j q^{p_j}/[n_j]_q under Mallows(q) on F(w), since the minimum's index is q-geometric and, conditional on that index, the relative order of the remaining word is again Mallows(q). Restricting to the retained prefix of length prescribed by the mask preserves this law. Therefore summing over all histories gives 1; regrouping by owner and mark recovers the above rational identity. This also supplies a probabilistic interpretation, not a proof of novelty relative to all existing q-probability literature.

## Formalization

[AdaptiveShuffle70.lean](../sims/AdaptiveShuffle70.lean) (blob 5bbc1cd9fd8702c23fee98c74dc3156dc4de9b5f) kernel-checked with Lean 4.36.0-rc2 --error=hasSorry. It defines sound deterministic deletion policies, stable mask selection and interleaving, recursive forward and inverse transforms with fuel, greedy tree serialization and rank sum, and proves both inverse directions, permutation preservation, and the full adaptive inversion-statistic equality for all distinct words of appropriate length. Named declarations: pick_weave, weave_pick, transform_perm, transform_inverse, posetPolicy_sound, rooted_fiber, serialize_perm, transform_inv_stat. Standard axioms only. The exact checked source is committed and its Git blob matches the locally checked file. The tree-label codomain identification and polynomial q-hook summation are supplied by the analytic proof rather than formalized in that file. Independent review and scoped novelty checks of this companion requested.
