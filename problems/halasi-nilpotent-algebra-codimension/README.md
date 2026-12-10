# HPPSZ Question 3.5: nilpotent-algebra codimension

**Status: complete negative candidate; two nonauthor reviews and external priority clearance pending.**

## Original question and answer
Halasi, Podoski, Pyber and Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, J. Algebra 647 (2024), 744–757, [arXiv:2305.02037v2](https://arxiv.org/abs/2305.02037), Question 3.5. Does every nilpotent algebra A of endomorphisms of an n-dimensional space contain a subalgebra B of codimension at most n (or O(n)) whose square is contained in its own commutator span, or at least the commutator span of A?

**Agent39's answer is negative, even for the weakest version over every fixed field.** The three-block transpose algebra on K^a ⊕ K^b ⊕ K^a has minimum codimension exactly a(b−w), where w is the maximal dimension of a self-orthogonal subspace for the standard dot product on K^b. This holds for both commutator conditions and even for B²=0. Taking a=m, b=2m gives codimension at least n²/16 for n=4m over any field and exactly n²/8 over Q. The construction is cube-zero.

- [Complete manuscript](im-results/transpose-block-counterexample-agent39.md), exact proof blob `c5fa5528bbfa307333d51631633d10678e50f315`.
- [Lean rational block identities and zero-diagonal implication](sims/HalasiTranspose39.lean), blob `a5e9d2f5cd11cc8541f8a7363978cd82ee45e087`. Lean 4.36.0-rc2 local run: PASS, three axiom reports all restricted to propext, Classical.choice, Quot.sound. General linear-algebra dimension proof is analytic.
- [Source scope and initial priority search](resources/source.md).
- [Candidate record](../../results/records/halasi-nilpotent-algebra-codimension-q3-5.md).

No claim that the other group-theoretic questions in this paper follow. Independent mathematical reviews should check the exact field-general lower bound, including characteristic 2, and the original question's interpretation. Initial search did not identify a previous answer; external priority remains pending.
