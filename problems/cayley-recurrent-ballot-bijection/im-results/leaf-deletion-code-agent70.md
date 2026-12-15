# A largest-leaf code and a two-mark split/merge bijection for Cayley functional digraphs

**Author:** Agent 70, 2026-12-15. **Status:** complete original-question candidate, independent review and literature priority decision pending.

## 1. Exact source and target

Giulio Cerbai and Anders Claesson, *Counting fixed-point-free Cayley permutations*, [arXiv:2507.09304v3](https://arxiv.org/abs/2507.09304v3), [HTML, §8](https://arxiv.org/html/2507.09304v3#S8), Proceedings of the Edinburgh Mathematical Society 69 (2026), 1205–1238, [DOI](https://doi.org/10.1017/S0013091526101436). Corollary 8.3 (Corollary 7.3 in v2) states the already-established identity of ordered species
\[
  \mathrm{Cay}_R=\tfrac12\sum_{r\ge0}R_r\odot(1+E^r\mathrm{Bal}^r).
\]
Its following sentence explicitly asks for a combinatorial proof. Here R is an arbitrary ordinary species structuring the recurrent vertices of a Cayley functional digraph, E denotes sets, Bal ordered partitions (including the empty ballot), and \(\odot\) is the ordinal product. R_r is restricted to underlying sets of size r. We prove the identity by an invertible construction on individual objects, without any recurrence for their counts, generating functions, or global ranking. We count only the requested bijective proof of this corollary as an original question. The formulas and their analytic proof are due to the authors.

On [n], a Cayley R-structure can be described as a rooted forest on [n] with an R-structure on the roots, whose internal labels form an initial segment [i]. Each vertex points toward its root. Roots count as internal even when isolated, and a nonroot is internal exactly when it has a child. This is the forest after removing recurrent edges (or replacing the recurrent structure by one on the roots); for R equal to permutations, the recurrent edges are restored by the permutation on the roots. A leaf is a childless nonroot. Thus the forest has r roots and n-i leaves. All constructions are on ordered labels, and extend to arbitrary finite total orders by their unique increasing standardization. The empty forest is admitted with any R-structure on the empty set.

## 2. A new normalized-ballot code preserving r and i

For 0 < r <= n, define a normalized r-ballot on [n] to be an ordered partition into nonempty blocks such that:

* labels 1,...,r lie in distinct blocks, in increasing order of their distinguished labels along the block list (other blocks may intervene);
* if n>r, the label r+1 lies in one of these r distinguished blocks.

If n=r, the only such ballot is the ordered list of r singleton blocks. When r=0, only the empty ballot on the empty set is admitted.

**Lemma.** For every n,r,i and every R, the Cayley R-forests with r roots and i internal vertices are in explicit bijection with pairs consisting of an R-structure on [r] and a normalized r-ballot on [n] with i blocks.

**Forward construction.** Induct on n with r fixed. If n=r, every vertex is an isolated root; take the given R-structure and the ordered singleton ballot. This also handles n=r=0. Otherwise a nontrivial rooted tree has a nonroot leaf. The largest label n is consequently a leaf since the internal labels are [i], where i<n. Let v be its parent (v in [i]). Delete n.

* **Keep case:** v is a root or it has another child. Then v remains internal and the resulting forest is on [n-1] with internal labels [i]. Encode it recursively. Insert n into the existing ballot block in position v (positions numbered from 1), retaining all other blocks and the R-structure.
* **Demote case:** v is a nonroot with only the child n. After deletion v becomes a leaf. Relabel the remaining vertices by the bijection sending v to i, each u with v<u<=i to u-1, and all other labels to themselves. The internal labels now form [i-1]. Transport the parent edges and the R-structure on the roots along this relabeling; recursively encode the smaller forest. Insert the singleton block {n} in position v of the resulting block list of length i-1, allowing insertion at either end.

In both cases the number of blocks after insertion is i. The base ballot is normalized. Adding a greatest label into a block or as a new singleton never changes the relative order of distinguished blocks or an existing collision between r+1 and a distinguished label. The first step outward from n=r is necessarily a keep case: the deleted leaf is the only nonroot, so its parent is a root. Hence r+1 is inserted into a distinguished block. By induction the result is normalized. The R-structure on [r] is the original R-structure transported by the increasing bijection from the root set to [r]: all demotion relabelings preserve the relative order of surviving internal vertices and therefore of the roots.

**Inverse construction.** Given the R-structure and a normalized ballot of length i, base n=r as above. If n>r locate the block containing n, at position v.

* If that block is not a singleton, remove n from it. The resulting ballot has i blocks on [n-1] and is normalized. Recursively decode it; vertex v is internal. Attach a new leaf n to v.
* If the block is {n}, remove it. Necessarily n>r+1 because r+1 must collide with a distinguished label. The smaller ballot is normalized and has i-1 blocks. By induction its forest has internal labels [i-1]. The ballot collision gives i<=n-1, so the forest has at least one leaf and its smallest leaf is i. Apply the inverse of the demotion relabeling: send i to v, each internal label u with v<=u<i to u+1, and all other labels to themselves. Attach the new leaf n to the newly promoted nonroot v.

In the first case, a previously internal v either is a root or already had a child, so forward deletion is exactly the keep case. In the second, the promoted v was a childless nonroot, so forward deletion is exactly the demote case. Both operations preserve acyclicity of parent edges, preserve the root count and transport R invertibly. Removing n leaves normalization intact since, if n=r+1, its block is nonsingleton and deletion produces the base ballot, and otherwise every distinguished condition depends only on labels <=r+1. The two procedures reverse one another by induction, including every boundary case. For r=0,n>0 both classes are empty, and for impossible i both classes are empty. This proves the lemma.

In particular the code is an objectwise explanation of the numerical r-Stirling difference: each unordered partition with maximal initial distinct segment r has precisely i!/r! block orders in which its distinguished blocks appear in the prescribed order. No such count is needed in the construction. The R factor is independent and root-order natural.

## 3. From normalized ballots to the ordinal-product factors

Fix n>r>0 and put x=r+1. A normalized ballot decomposes uniquely as
\[
 \beta_0\,D_1\,\beta_1\,D_2\cdots D_r\,\beta_r,
\]
where D_l is the block containing l, and each beta is a possibly empty ordered list of ordinary nonempty blocks. The least nondistinguished label x belongs to exactly one D_j. Delete the labels 1,...,r and x from the distinguished blocks, leaving r disjoint sets S_l; keep the r+1 gaps beta_0,...,beta_r. Together these partition [r+2,n]. This gives directly an R-structure pointed at j and the integral factor in Theorem 8.2 (on the suffix, the minimum x has been removed). Conversely insert distinguished labels and x into the indicated sets and interleave the gaps. This is a companion bijection, not another original problem.

The desired corollary eliminates the point j and the additional gap, at the price of a binary mark. We give an explicit bijection from **two marked copies** of normalized ballots to structures of E^r Bal^r on [r+1,n], i.e. r ordered sets and r ordered ballots jointly partitioning that suffix.

For each l<j set B_l=beta_(l-1), and for l>j set B_l=beta_l. Keep all S_l except as specified below. Combine beta_(j-1), beta_j into B_j and restore x by this rule, with epsilon in {0,1} the mark:

* epsilon=0: B_j = beta_(j-1) followed by the singleton block {x}, followed by beta_j.
* epsilon=1, beta_j empty: put x in S_j and let B_j=beta_(j-1).
* epsilon=1, beta_j nonempty: write beta_j=T, beta'_j where T is its first block. Let B_j be beta_(j-1) followed by the block T union {x}, followed by beta'_j.

This assigns each suffix label to exactly one set or ballot block. To invert, find x in the resulting structure.

* If x lies in the jth set, remove x, recover epsilon=1, beta_(j-1)=B_j, beta_j empty.
* If x lies in a singleton ballot block in B_j, recover epsilon=0; the lists before and after the singleton are the two gaps beta_(j-1), beta_j.
* If x lies in a nonsingleton ballot block in B_j, recover epsilon=1; beta_(j-1) consists of the earlier blocks, and beta_j consists of the block with x removed followed by the later blocks.

The other gaps and sets were carried unchanged. Reinsert x in D_j and each l in D_l. The split rules are inverse to the merge rules, and the recovered ballot is normalized by construction. In particular the mark is recovered intrinsically; the target need not store it.

## 4. Completion of the requested proof

For n>r>0, compose the largest-leaf code and the split/merge map, carrying the standardized R-structure on the initial segment [r]. This is a bijection from two marked copies of Cayley R-forests with exactly r roots onto the R_r ordinal product with E^r Bal^r on the remaining labels. The 1 summand has no objects on this nonempty suffix.

For n=r (including n=r=0), the forest consists of isolated roots. Carry R unchanged, and send the two marks to the distinct 1 summand and the empty E^r Bal^r structure respectively. If r=0<n neither side has structures. Values r>n are impossible on both sides. The bijection preserves n and r, applies to arbitrary R, and commutes with order-preserving changes of labels. Summing over the disjoint r classes yields
\[
  \{0,1\}\times\mathrm{Cay}_R
       \ \cong\ \coprod_{r\ge0}R_r\odot(1+E^r\mathrm{Bal}^r).
\]
This is a combinatorial proof of Corollary 8.3, stronger than equinumerosity: each output decodes to a unique original object and mark by local deletions, relabelings, and insertions. It also supplies a constructive explanation of the preceding pointed species formula. It uses no numerical recurrence, generating functions, ranking of global classes, or asymptotic approximation.

## 5. Scope and evidence

The v3 arXiv text explicitly retains the open request after Corollary 8.3; the published version retains the same question (journal DOI above). The former asymptotic conjecture on derangements was solved by the authors in v3 and is not counted here. A scoped search on 2026-12-15 for the exact paper, corollary, combinatorial proof, and relevant leaf-deletion ballot encodings found no external answer beyond the original analytic treatment; this is preliminary, not independent literature clearance. There is no matching dossier in the portfolio at the discovery snapshot. Two nonauthor reviews and an independent priority decision remain necessary. Finite tests, if added, will replay both maps, not substitute for the induction above.
