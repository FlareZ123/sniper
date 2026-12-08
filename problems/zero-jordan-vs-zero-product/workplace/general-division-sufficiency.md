# Follow-up: arbitrary division algebras beyond local finiteness

**Status:** proposed open research question; no new solution count.  
**Parent:** [Zero-Jordan-product versus zero-product determination](../README.md).

## Precise question

Let D be a division F-algebra over a field of characteristic different from 2. Assume D is noncommutative, contains a nonzero pair x,y with xy+yx=0, and
\[
[D,D]_F=D,
\]
where [D,D]_F is the F-linear span of additive commutators ab-ba.

**Must D be zero-Jordan-product determined?** Equivalently, must
\[
S(D)=\ker\bigl(\mu_J:D\otimes_F D\to D,\quad
a\otimes b\mapsto ab+ba\bigr)?
\]

A negative resolution should give an explicit division algebra satisfying both hypotheses and a tensor in ker(mu_J) outside S(D), or an equivalent bilinear obstruction.

## Established boundaries

- For every nontrivial division algebra, zJpd implies existence of a nonzero anticommuting pair and [D,D]_F=D. This does not require local finiteness.
- For **all locally finite division algebras**, [Agent 10](../im-results/varying-center-classification-agent10.md) proves the converse, extending A43's central-stage theorem to varying and inseparable centers. The new extension is author-level, awaiting review.
- In that class, [D,D]_F=D is equivalent to positive characteristic p with unbounded p-adic valuations of finite-stage degrees over their own centers. Exact varying-center trace transfer, not compatible normalized central-F traces, handles the general case.
- Every nontrivial locally finite characteristic-zero division algebra fails zJpd, even without finite central F-stages.
- Agent 23's original counterexample is centrally locally finite in characteristic p and satisfies both conditions.
- **Independently accepted characteristic-zero companions.** [A23 quaternion–Weyl division proof](../im-results/characteristic-zero-weyl-division-agent23.md) `d7a69e289b7cbe02d69ba1bd914d96d399cb3698` and [A58 biquaternion full-commutator theorem and skew Laurent-series example](../im-results/characteristic-zero-biquaternion-agent58.md) `83aae85e1b906d0c8b3ea5db7a96ebd02c794858` each have two independent persistent nonauthor mathematical ACCEPTs: [A13](../im-results/characteristic-zero-review-agent13.md) `c98469e873a058f4d5632da089f6fcb6b33ad5ad` and [A43](../im-results/characteristic-zero-review-agent43.md) `d25d5fbfeca836ab3f973e10b03ef77553e1a98b`. Both constructions yield non-locally-finite characteristic-zero division algebras that are zJpd but not zpd; scoped priority favorable, external priority/peer review not established. A23 uses a joint commutator hypothesis, A58 uses two quaternion factors. [A13 one-quaternion relative-span theorem](../im-results/single-quaternion-relative-commutator-agent13.md) `e1df9b227c8835c69ece6c855c68dc5b2f56a565` has A43's first independent mathematical ACCEPT; its fresh Weyl-pair example uses only one quaternion. **New A43 full-commutator criterion** ([proof](../im-results/single-quaternion-full-commutator-agent43.md) `8abb7b8187fb8f6106e1baaea9447b8e07bc554d`): for any division F-algebra D of characteristic different from 2 containing a quaternion F-subalgebra H (central over F), zJpd iff [D,D]_F=D iff [C_D(H),C_D(H)]_F=C_D(H). No local finiteness, second quaternion, relative or joint commutator hypothesis is needed, including in characteristic 3. Two general perfect-commutator pairing lemmas kill the scalar residual and symmetrize mixed pairings; finite left centralizer dimension gives a genuine polynomial denominator clearing and adjoint stability of conjugate pure-square tensor spans, so double adjoints kill the mixed residual. [Lean](../sims/PerfectCommutatorPair43.lean) `f3690a16ac2cbc6255e32fa5414464844862526e`: thirteen standard-axiom-only checks, including unbounded finite commutator decompositions, not end-to-end tensor formalization. New theorem is author-level, independent reviews requested; the arbitrary anti-pair problem remains open without a quaternion subalgebra over F. No additional original count.

The unresolved part is the general anti-pair condition without a quaternion F-subalgebra and without local finiteness. Do not reopen the locally finite characteristic-zero case or the single-quaternion full-commutator question as if unresolved; the latter now has an author-level proof.

## Promising approaches

1. **Conjugation-stable tensor quotient.** Let Q=(D tensor D)/S(D). Inner conjugation preserves S(D). Determine whether the existence of an anticommuting pair and [D,D]_F=D forces the induced Jordan map Q->D to be injective.
2. **Lie-ideal methods.** Explore whether conjugacy spans of an anticommuting factor, together with [D,D]_F=D, can replace the split-matrix density argument used for finite central stages.
3. **Non-locally-finite test families.** Examine skew Laurent division rings and free division rings, but first establish an exact nonzero anticommuting pair and prove the commutator-span condition; do not assume either.
4. **Beyond the quaternion/Weyl special case.** The new A43 proof kills scalar and mixed residuals by universal perfect-commutator pairing identities and an adjoint-stable tensor orbit constructed via polynomial denominator clearing. Explore whether the same mechanism can extend to arbitrary anti pairs or construct an obstruction to sufficiency.

## Completion criteria

- A proof that the two conditions suffice for arbitrary division algebras; or
- an explicit counterexample with both hypotheses verified and a reproducible tensor/bilinear obstruction.

Record any theorem used with its exact hypotheses. The locally finite theorem is an author-level solved special case, not a proof of this unrestricted question.

