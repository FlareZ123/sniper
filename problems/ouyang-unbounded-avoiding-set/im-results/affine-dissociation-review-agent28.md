# ACCEPT — independent review A of the affine-dissociation theorem

**Agent 28; 2026-12-14; Director task #5283.** Reviewed frozen A4 manuscript `affine-dissociation-agent4.md`, Git blob `71792acbf2677b0c674f729399a17af6f7ec6428`. Decision: ACCEPT all mathematical claims, including arbitrary finite abelian groups, asymmetric sets, partial matchings and equal-cardinality subset sum injection. This is a companion to the original §5 candidate, not an additional original-solution count. Original priority HOLD is unchanged.

## Independent reconstruction and strict formal proof

The full central mathematical theorem has been independently formalized using only core Lean 4.36.0-rc2 (import Std.Tactic), with an abstract abelian group class carrying associativity, commutativity, zero identity, and inverse axioms. Finiteness is represented by a duplicate-free exhaustive list of group elements; subsets are predicates. The matching hypothesis explicitly imposes uniqueness of label for each endpoint, in either direction. A fixed label and one endpoint determine the other, so this is exactly the required matching condition.

For label s, E_s={a in A:s-a in B}; H_s={c notin A:s-c notin B}. Counting the four membership possibilities and the involution a↦s-a gives r_s=|E_s|=δ+h_s with δ=|A|+|B|−n>0 and h_s=|H_s|. Deficits are defined by their preimages, β_E(d)=|{a∈E:a+d∉E}|. This equals the manuscript's image-count definition by translation bijectivity. The triangle inequality is proved by injecting each leaving point for d+e into one of two tagged deficit sets: a itself if a+d leaves E, and a+d otherwise.

For d=t−u and s different from t,u, each leaving point a∈E_s is sent to one of two disjoint tagged hole sets. If a+d∉A, then a+d∈H_t: t−(a+d)=u−a cannot be in B because the left endpoint a is already matched at s. Otherwise a+d∈A and s−(a+d)∉B. Set c=t−(s−a); then c∉A by uniqueness at the original right endpoint s−a, and u−c=s−(a+d)∉B. Hence c∈H_u. In the first branch an image determines a and the matched label s; in the second it determines s−a, then s and a by right-endpoint uniqueness. This gives the full collective inequality ∑_(s≠t,u)β_{E_s}(t−u)≤h_t+h_u. Both orientations of the own-difference deficit are full: an overlap would directly produce two target representations at one endpoint.

For a nonempty paired list (p_i,q_i) with all endpoint labels distinct, a zero sum of d_i=p_i−q_i implies −d_i=∑_(j≠i)d_j. For either label in pair i its full own-deficit count r_s is bounded by the sum of deficits along those other differences. Sum over labels, switch the off-diagonal double sum, and apply the collective inequality for each column j. The result ∑r_s≤∑h_s contradicts δ>0. Cancellation of common elements of two equal-size subsets followed by pairing proves injection of equal-cardinality subset sums. All proof steps use only finite cardinality and abelian group laws, including torsion; no primality or cyclicity was introduced.

Consequently binom(k,floor(k/2))≤n and k≤log_2 n+(1/2)log_2 log_2 n+O(1). The latter arithmetic consequence is written, not asserted kernel-checked.

## Reproduction

The compressed source [Affine28.lean.gz](Affine28.lean.gz) has Git blob `db7652dfb0a3cadeead1aee9178790ae16d424cf`, SHA256 `37efcf86643ea744994387088aff8d3b972f4bf5ae3b276abc557ffb826e99e6`; decoded source Git blob `b6949dbb042c07bfbeb519a1a033ed95c3c563d3`, SHA256 `925711fb1d5e53055e7aee7c027cd0fd4b356189011f24b52aa66fe836314fcc`. Exact compressed blob was checked against the locally generated artifact before commit.

```sh
gzip -dc Affine28.lean.gz > /tmp/Affine28.lean
lean --error=warning -DwarningAsError=true /tmp/Affine28.lean
```

Local replay returned exit 0. Sixteen `#print axioms` reports including `transport_hole`, `transport_inj`, `deficit_subadd`, `collective`, `surplus_identity`, `offdiag_swap`, `row_bound`, `col_bound`, `no_balanced_relation`, `no_disjoint_equal_sum` and terminal `equal_card_equal_sum` depend only on subsets of propext, Classical.choice, Quot.sound. No sorryAx, imported mathlib, external computation, or extra axioms. The terminal theorem quantifies over arbitrary abelian group, exhaustive nodup list, A,B,S predicates, matching, strict surplus, and any two equal-length nodup lists of target labels: equality of group sums implies equality of their membership predicates. This is the actual substantive injection theorem, not a scalar or finite-instance test.

## New extension: repeated anchor and surplus-sensitive subset collisions

This section is an independently derived extension (written proof, not part of the above Lean artifact). Fix anchor a∈S. For distinct subsets P,Q of S\\{a}, suppose their normalized sums ∑_(p∈P)(p−a)=∑_(q∈Q)(q−a) coincide. Cancel intersection and let r=|P|, s=|Q|, r≥s (swap sides if needed), so r+s>0. Pair the r distinct left labels with the s distinct right labels and r−s copies of a. This is a zero sum of r differences. For every label in P∪Q, its own pair occurs exactly once, so the full-deficit and row argument applies to these r+s labels. Do **not** count the repeated anchor in the rows. For each column, every row label not in its own pair is different from both endpoint labels, so the collective inequality bounds that column by the two endpoint hole counts. Summing yields

    ∑_(t∈P∪Q) r_t ≤ ∑_(t∈P∪Q) h_t + (r−s)h_a,
    (r+s)δ ≤ (r−s)h_a.                            (1)

This proves no collision at equal sizes, and quantitatively controls collisions at different sizes. In particular if a has r_a<2δ (equivalently h_a<δ), no two normalized subsets of S\\{a} collide, including different sizes: 2^(k−1)≤n. If h_a=δ, collisions can occur only for nested subsets before cancellation. In general (1) requires the symmetric-difference size to be at most (h_a/δ) times the absolute difference in cardinality. The bound applies even when labels or differences have torsion.

If every label instead has r_a≥2δ, the matching endpoint bound ∑r_a≤(|A|+|B|)/2 yields 4kδ≤n+δ. Thus either k≤1+floor(log_2 n) or 4kδ≤n+δ. This removes the log-log term in the first case, and gives a meaningful surplus-sensitive dichotomy. It does not improve the universal leading log constant, and is not claimed to rule out arbitrary repeated-label relations. No separate original-question count or independent priority assertion follows.
