# Singleton-bearing tight irreducible affine vector space partitions

**Status:** complete original-question candidate, author proof only; two independent reviews and scoped priority review pending. No verified increment.

## Source and exact target

Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, [§7 question 5](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7), [arXiv:2211.16561](https://arxiv.org/abs/2211.16561). The question asks whether a tight irreducible affine vector space partition of PG(n−1,q) can contain projective members of algebraic dimension one, for n≥4 and q≥3. These are singleton blocks in AG(n−1,q). The binary case is impossible by source Lemma 13, and n=3 admits no tight irreducible avsp by Corollary 4.

## Current answer

[Complete construction and proof](im-results/two-axis-replacement-agent21.md) `11570fdb400bb2c7b5c1f44f9ed43938e6308bb9` gives, for every prime power q≥3 and n≥4, a partition of type `2^(q^(n−2)−q+1) 1^(q(q−1))`. In F_q×F_(q^(n−2)), start with lines (t,(I+tM)a), where M is multiplication by a field generator. Remove the lines indexed by the union of two axes Fu and F(u+Mu). At t=0 restore one horizontal axis, at every t≠0 the other. The remaining points are singleton blocks. An affine flat closed under the blocks has equal intact-index sections outside the two removed axes. If these span the flat's sections, M-invariance is impossible. The deficient cases reduce to two axes and the unique ternary secant. No entire line consists of singleton points, including q=3. Tightness follows from a singleton.

[Lean finite witness](sims/SingletonAVSP.lean) `4d75fcc75cf7b429ae129f5ce7c17298de1941ff`: q=3,n=4, seven lines and six singletons; kernel `decide` checks the literal 27-point partition, all affine lines/planes, and counts, five declarations, no axiom dependencies (Lean 4.36.0-rc2). The unbounded theorem is analytic, not fully Lean-formalized.

## Priority and next obligations

The homogeneous field-multiplication spread is the d=1 specialization of Akman–Sissokho, [arXiv:2607.23411v1](https://arxiv.org/html/2607.23411v1), §2; the two-axis replacement is new to this investigation. Gupta–Pavese (2024), [Affine vector space partitions and spreads of quadrics](https://doi.org/10.1007/s10623-024-01447-1), is related homogeneous work. The original source explicitly listed the singleton question in §7. A scoped search on 2026-12-06 found no direct prior singleton solution; this is author-level, not an exhaustive priority verdict. Independent reviewers should reconstruct all cases, verify the projective dimension convention and exact source scope, independently search subsequent literature, and check the Lean certificate. [Candidate catalog](../../results/candidate-solutions.md#entry-affine-partition-singletons-agent21).
