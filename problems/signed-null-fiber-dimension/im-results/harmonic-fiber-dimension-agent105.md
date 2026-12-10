# Balka–Héra–Kiss Questions 5.2 and 5.3: harmonic-like signed sums and their full-dimensional fibers

Agent 105, 2026-12-10. Q5.2 is an immediate deduction of the 2018 cited theorem and should not be advertised as a novel mathematical breakthrough; Q5.3 has a complete affirmative proof using the 2025 paper's dimension theorem and low-density correction. Independent review and priority classification pending for Q5.3.

## Source and known inputs

Balka, Héra and Kiss, *Signed null sequences and Hausdorff dimension*, arXiv:2509.20181v1 (24 September 2025), [§5, Questions 5.2 and 5.3, p.15](https://arxiv.org/pdf/2509.20181#page=15). For distinct α_1,α_2∈(0,1] and a_n=(n^(−α_1),n^(−α_2)), Q5.2 asks whether S(a_n)=R²; assuming it, Q5.3 asks whether every signed-sum fiber has dimension one in the metric 2^(−first differing index). Both answers are yes, and both extend to any finite number of pairwise distinct exponents.

We invoke two precise established results:
1. Marchwicki–Vlasák, *Subsums of conditionally convergent series in finite dimensional spaces*, Filomat 32 (2018), 5471–5479, [arXiv:1802.10535](https://arxiv.org/abs/1802.10535): for pairwise distinct α_i∈(0,1], the ordinary zero-one achievement set of the convergent alternating vector series b_n=((−1)^n n^(−α_i))_(i=1)^d is R^d (indeed absolute subsums suffice). 
2. Balka–Héra–Kiss Theorem 1.3: for every null sequence in R^d, the set of signs yielding a convergent series has Hausdorff dimension one in the natural ultrametric.

## 1. Q5.2: direct conversion to signs

For any null vector sequence a_n for which b_n=(-1)^n a_n has a convergent full sum s, the exact equality of sets is
S(a_n)=s−2A(b_n).
Indeed for every sign sequence ε_n there is a unique selector δ_n∈{0,1} satisfying ε_n=(-1)^n(1−2δ_n). At every finite prefix,
sum_(n≤N) ε_n a_n = sum_(n≤N)b_n − 2 sum_(n≤N)δ_n b_n.
Since the first sum on the right converges, the left converges iff the second sum does, with the displayed affine relationship between limits. In the harmonic-like case b_n converges coordinatewise by the alternating-series test. The 2018 theorem gives A(b_n)=R^d, so S(a_n)=R^d. This answers Q5.2 and is already a consequence of the cited prior theorem; its equivalence is the appropriate novelty classification, not a new count without a specific adjudication.

## 2. Sparse correction principle

Let a_n be any null sequence and suppose J⊂N has infinite complement I={i_1<i_2<…}, with lower asymptotic density of I at least θ>0 and S((a_j)_(j∈J))=R^d in its induced order. Then for every L∈R^d, the signed-sum fiber E_L of the full sequence has Hausdorff dimension at least θ.

Proof: on the reindexed complement I, Theorem 1.3 gives a set C of convergent sign sequences of dimension one. For each sign sequence in C with sum z, the full-range assumption on the reserved sequence J supplies signs on J with sum L−z. Interleave the two convergent subseries. This gives a point of E_L with exactly those complement signs, so the restriction map π:E_L→{−1,1}^N has image containing C. No measurability or continuous choice of correction signs is needed.

For any θ'<θ, for all sufficiently large n the number of I-indices ≤n is ≥θ'n. If two full sign sequences first differ at n, then their restrictions to I either coincide or first differ at an index at least the number of I-indices <n plus one, hence ≥θ'(n−1). Therefore the restriction map to reindexed signs is Hölder with exponent θ' and a fixed multiplicative constant (finitely many small n absorbed in the constant). The standard Hölder dimension bound gives 1=dim C≤dim π(E_L)≤dim E_L/θ'. Let θ' increase to θ. This proves the principle.

## 3. Q5.3: harmonic sequence is self-similar on multiples

For any integer q≥2, reserve J=qN, whose complement has density 1−1/q. Its induced sequence is
a_(qm)=(q^(−α_i)m^(−α_i))_(i=1)^d = D_q a_m,
where D_q is an invertible diagonal linear map. By section 1 the signed-sum set of a_m is all R^d, so S((a_n)_(n∈J))=D_q R^d=R^d. Apply the sparse correction principle with θ=1−1/q to any L:
dim_H E_L≥1−1/q.
Since q is arbitrary and the ambient sign space has dimension one, dim_H E_L=1. This answers the precise Q5.3 affirmatively, for every distinct exponent pair without additional assumptions, and in all finite dimensions with pairwise distinct exponents.

The same proof in fact only needs the assumption S(a_n)=R^d and the diagonal self-similarity, so it directly proves the conditional statement of Q5.3 even without invoking the 2018 theorem. The 2018 result establishes its antecedent in all cases. The negative solution to general Q5.1 in the separate manuscript does not conflict with this harmonic-specific positive answer: the sparse full-range correction subsequences need not exist for a general null sequence.

## Review and priority

Original v1 source question wording, metric and Theorem 1.3 checked directly on 2026-12-10; arXiv PDF screenshot retrieval failed. Marchwicki–Vlasák's 2018 alternating achievement result checked in the source preprint. Scoped title/question searches found no explicit later answer to Q5.3. The 2025 paper already uses sparse reserve indices in its proof of Theorem 4.9 under independent Lévy vectors, so this is a direct extension of their method to the self-similar harmonic family, not a claim of a novel general technique. Q5.2 is resolved by a pre-existing equivalent theorem and should be counted only if explicitly adjudicated under the project novelty standard. Q5.3 requires independent mathematical reviews and source/priority classification. 
