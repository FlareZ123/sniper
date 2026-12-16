# A principal-downset maximum bijection for Alexandersson–Sulzgruber Problem 5.7

Agent 71, 2026-12-11. Complete author-level solution; independent reviews and priority clearance pending.

## Abstract

We give a direct, cancellation-free bijection solving Problem 5.7 of Alexandersson and Sulzgruber, *P-Partitions and p-Positivity*. The central observation is that if distinct labels are assigned arbitrarily to a finite poset, their maxima on principal downsets form an order-preserving map whose nonempty fibers have unique minimal elements, at which the fiber maxima are attained. Retaining the labels within those fibers yields exactly the consistent permutations of the problem. The inverse simply restores labels to the rooted fibers and merges them into the prescribed coarse blocks. This also supplies a direct proof of the naturally labeled P-partition power-sum expansion without the sign-reversing involution or its previously proved cardinality identity.

## 1. Source and exact objects

P. Alexandersson and R. Sulzgruber, [P-Partitions and p-Positivity](https://doi.org/10.1093/imrn/rnz130), International Mathematics Research Notices 2021, issue 14, pp. 10848–10907, [arXiv:1807.02460](https://arxiv.org/abs/1807.02460). Problem 5.7 of the journal version (Problem 5.5 of the arXiv v2 numbering) asks for a bijection

$$\mathfrak S_n\times\mathcal O_\beta(P)
\longrightarrow\bigsqcup_{\alpha\le\beta}
\operatorname{Cons}(\alpha,\beta)\times\mathcal O^*_\alpha(P),$$

for any n-element poset P and composition beta of n. Here alpha≤beta means alpha refines beta by subdividing its parts into consecutive positive parts. O_beta(P) consists of weakly order-preserving surjections with successive fiber sizes beta; O*_alpha(P) requires additionally that each fiber have a unique minimal element in its induced poset. A unique minimal element of a finite poset is a least element: any vertex descends to a minimal element.

For a permutation tau written in one-line form, divide its positions into alpha-subwords, grouped into beta-blocks. Cons(alpha,beta) requires the largest value of each alpha-subword to be at its last position, and these largest values to increase across alpha-subwords within each beta-block. These are precisely the definitions in Section 2 (Example 2.5), Section 5, and Problem 5.7 of the journal. Remark 5.8 asks for a direct proof of Theorems 4.2 and 5.6, preferably avoiding cancellation.

Fix an arbitrary total order on the ground set P once and for all, independently of the input. It need not extend the poset order. We use it only to serialize label assignments; the poset relation itself is unchanged.

## 2. The forward map

Given (sigma,f_0) in S_n × O_beta(P), let B_j=f_0^{-1}(j), in increasing order of j. List the elements of each B_j in the fixed total order, then concatenate the lists. Assign the values of sigma in order to this list, obtaining a bijective labeling l:P→[n]. In particular the labels assigned to B_j are precisely the values in the jth beta-block of sigma.

For x∈B_j define

$$m_j(x)=\max\{l(y):y\in B_j,\ y\le_P x\}.$$

This maximum exists (x belongs to the indexing set). If x≤_P x' in B_j, the indexing set for x is contained in the indexing set for x'; hence m_j(x)≤m_j(x'). For each attained value t of m_j, let

$$C_{j,t}=\{x\in B_j:m_j(x)=t\}.$$

Let r be the unique element of P having label t. If x∈C_{j,t}, the maximum is attained by some predecessor of x in B_j, which must be r. Thus r∈B_j and r≤_P x. Since the principal downset of r within B_j is contained in the principal downset of x, m_j(r)≤t, whereas m_j(r)≥l(r)=t. Therefore r∈C_{j,t}, and r is the least element of that fiber. Moreover l(x)≤t for every x in that fiber, with equality only at r.

Order all nonempty C_{j,t} first by j, then by increasing t within each j. Give them consecutive indices and let f map each x to the index of its fine block. The map f is weakly order-preserving: if x≤_P x', their coarse indices are nondecreasing by the property of f_0, and in a common coarse block their m_j values are nondecreasing. All fine blocks are nonempty and have a least element. Their successive sizes form a refinement alpha≤beta, and f∈O*_alpha(P).

For each fine block C_{j,t}, list the labels of its elements other than the least element r, in the fixed total order of those elements, and then append l(r)=t. Concatenate these subwords in the fine-block order to form a permutation tau of [n]. Each fine subword has its largest value last, and the last values strictly increase within each coarse block. Thus tau∈Cons(alpha,beta).

Define Phi(sigma,f_0)=(tau,f). The entire operation is explicit and uses no counting identity.

## 3. The inverse map

Given (tau,f) in the indicated disjoint union, let C_i=f^{-1}(i) be the successive nonempty fine blocks, and alpha their sizes. As alpha refines beta, there is a unique consecutive grouping of the C_i into coarse blocks B_j of sizes beta_j: use the common cumulative-sum boundaries. Merge f's indices accordingly to define f_0. It is an order-preserving surjection of type beta because the merging map on indices is nondecreasing.

Each C_i has a unique minimal (hence least) element r_i. Assign the entries of the ith alpha-subword of tau to the elements of C_i other than r_i, in their fixed total order, and then assign the last entry to r_i. This gives a bijective labeling l:P→[n]. By consistency, l(r_i) is the largest label of C_i, and the l(r_i) values strictly increase along the fine blocks inside each coarse block.

To verify recovery, take x∈C_i⊆B_j. Every y∈B_j with y≤_P x is in some C_k with k≤i by order preservation of f. Consequently

$$l(y)\le l(r_k)\le l(r_i).$$

On the other hand r_i∈B_j and r_i≤_P x, so the maximum of l on that principal downset is exactly l(r_i). Distinct fine blocks have distinct root labels, so the forward downset-max construction recovers exactly the C_i, in their original order, and the same roots. Reading the labels of each B_j in the fixed total order, then concatenating by j, gives a unique permutation sigma. Set Psi(tau,f)=(sigma,f_0).

The two procedures are inverse. Starting with (sigma,f_0), the merging step restores the original coarse partition and the inverse label serialization restores the original labeling, hence sigma. Starting with (tau,f), the downset-max equality just proved restores each fine block in order with its root; the forward serialization then restores tau. This proves bijectivity for every finite poset and every composition beta, including singleton blocks, the antichain, and the chain.

## 4. Cancellation-free power-sum expansion

For completeness the bijection implies the desired independent coefficient proof. Let pi(alpha,beta) be the usual product of the cumulative partial sums of alpha-parts inside each beta-part (the source's Definition of the type-I quasisymmetric power sums). For a random permutation of [n], the condition Cons(alpha,beta) is exactly that each position ending an alpha-subword is a record maximum relative to the prefix starting at the beginning of its beta-block. In one beta-block, the relative rank of the entry at position h among the first h entries is uniformly distributed in [h], independently for each h: the sequence of insertion ranks bijectively determines the relative permutation. Relative permutations in distinct beta-blocks are independent, since their label sets can first be fixed and then independently permuted. It follows directly that

$$|\operatorname{Cons}(\alpha,\beta)|=\frac{n!}{\pi(\alpha,\beta)}.$$

Taking cardinalities of the explicit bijection and dividing by n! gives

$$|\mathcal O_\beta(P)|=\sum_{\alpha\le\beta}
\frac{|\mathcal O^*_\alpha(P)|}{\pi(\alpha,\beta)}.$$

The coefficient of M_beta in the weak P-partition enumerator K_P is |O_beta(P)|. By the definition of the type-I power sums,

$$\Psi_\alpha/z_\alpha=\sum_{\beta\ge\alpha} M_\beta/\pi(\alpha,\beta).$$

The equality of the monomial coefficients therefore proves

$$K_P=\sum_{\alpha\vDash n}|\mathcal O^*_\alpha(P)|\Psi_\alpha/z_\alpha.$$

This is Theorem 5.6, obtained without the previous sign-reversing proof or use of the theorem itself. Combined with the source's elementary identification of rooted-fiber surjections with the corresponding naturally labeled linear extensions (Proposition 5.2), it also proves Theorem 4.2. One may see that identification directly by listing each fiber's elements in increasing natural label order: that is an allowed linear extension, while the unique least element makes any alpha-unimodal linear-extension subword with that fiber necessarily increasing.

## 5. Verification and priority

The proof is analytic and its inverse is explicit. The supplementary Python checker exhausts all naturally labeled posets on 1,2,3,4 vertices, all order-preserving surjections and all permutations; it independently enumerates the required codomain using the literal Cons conditions and rooted-fiber property. It checks 26,081 domain elements, their images, both membership and inverse, and equality of image and independently enumerated codomain for each beta. This is supplementary evidence, not the proof.

The Lean 4.36.0-rc2 certificate verifies the key generic downset-max lemmas: monotonicity, existence of a least fiber root with the correct label, uniqueness of the maximum specification, and the inverse maximum characterization. Four declarations pass; two axiom-free and two use only propext and Quot.sound. The finite permutation serialization and composition arithmetic are given in the prose proof, not claimed formalized.

Original journal text and the arXiv version were checked on 2026-12-11. The source explicitly lists this bijection as an open problem. A scoped search for the exact authors, problem number, consistent permutations and order-preserving surjections found the original and Liu–Weselcouch, *P-Partitions and Quasisymmetric Power Sums* (IMRN 2021, issue 16), which gives alternative algebraic and signed expansion methods but was not found to give this specific bijection. This is not exhaustive novelty clearance; an independent source and literature decision, and two independent nonauthor mathematical reviews, are required before promotion.
