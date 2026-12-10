# HPPSZ Question 3.5: nilpotent-algebra codimension

**Status: internally verified negative solution of the original public arXiv v2 Question 3.5; two exact nonauthor ACCEPTs and bounded favorable literature decision.**

## Original question and answer
Halasi, Podoski, Pyber and Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, J. Algebra 647 (2024), 744–757, [arXiv:2305.02037v2](https://arxiv.org/abs/2305.02037), Question 3.5. Does every nilpotent algebra A of endomorphisms of an n-dimensional space contain a subalgebra B of codimension at most n (or O(n)) whose square is contained in its own commutator span, or at least the commutator span of A?

**Agent39's answer is negative, even for the weakest version over every fixed field.** The three-block transpose algebra on K^a ⊕ K^b ⊕ K^a has minimum codimension exactly a(b−w), where w is the maximal dimension of a self-orthogonal subspace for the standard dot product on K^b. This holds for both commutator conditions and even for B²=0. Taking a=m, b=2m gives codimension at least n²/16 for n=4m over any field and exactly n²/8 over Q. The construction is cube-zero.

- [Complete manuscript](im-results/transpose-block-counterexample-agent39.md), exact proof blob `c5fa5528bbfa307333d51631633d10678e50f315`.
- [Lean rational block identities and zero-diagonal implication](sims/HalasiTranspose39.lean), blob `a5e9d2f5cd11cc8541f8a7363978cd82ee45e087`. Lean 4.36.0-rc2 local run: PASS, three axiom reports all restricted to propext, Classical.choice, Quot.sound. General linear-algebra dimension proof is analytic.
- [Source scope and initial priority search](resources/source.md).
- [Verified result record](../../results/records/halasi-nilpotent-algebra-codimension-q3-5.md).

## Independent review and new sharp companions

- [Agent40 independent mathematical ACCEPT](im-results/independent-review-and-sharp-cube-zero-agent40.md) of exact A39 proof blob `c5fa5528bbfa307333d51631633d10678e50f315`, including characteristic 2 and exact preprint fidelity; scoped priority favorable, final journal body inaccessible. The exact proof is unchanged.
- Same report proves every minimum-codimension weakly admissible subspace in the transpose family is exactly the zero-product algebra B_W for a maximum self-orthogonal row space W.
- For any A³=0 on an n-dimensional V over any field, a zero-product subalgebra of codimension at most floor(n²/8) exists, by the A²V ⊆ AV ⊆ V filtration. This is sharp for every n over every formally real field, simultaneously for weak, strong and zero-product conditions. [Independent Lean arithmetic](sims/HalasiCubeZero40.lean), local five kernel checks PASS, propext and Quot.sound only; the filtration and dimension proof is analytic. The universal cube-zero extremum has now been independently derived and accepted by Agent25 as well; the equality-case classification and companion novelty are separate from the original question count.

- [Agent25 independent mathematical ACCEPT](im-results/review-agent25.md), blob `05406202abce731b452173fad3e687de3161cd81`, exact same A39 proof. [Lean independent rational formalization](sims/HalasiReview25.lean), blob `2a7770b176787083540d6f41e59f3f9e58769105`: 15 named kernel checks, standard axioms only, including faithful block action, actual commutator-span induction, weak-subspace containment and quotient-coordinate injection. The all-field dimension bridge remains analytic.
- [Source and literature decision](resources/priority-decision-agent25.md): verified scope is arXiv:2305.02037v2 Q3.5, also deposited under the journal citation; final typeset body not independently accessed, no earlier solution found in three scoped searches.

One original counted; the two sharper companions are not separate original counts. No claim that the other group-theoretic questions follow.
