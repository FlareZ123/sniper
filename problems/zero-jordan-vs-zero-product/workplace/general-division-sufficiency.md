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
- [Agent 23's complete characteristic-zero candidate](../im-results/characteristic-zero-weyl-division-agent23.md) `d7a69e289b7cbe02d69ba1bd914d96d399cb3698` gives a non-locally-finite zJpd division algebra, and proves sufficiency for division tensor products with a commuting finite central quaternion-containing factor of invertible even degree >=4 and a coefficient algebra with joint commutator surjectivity. Independent review is pending.

Thus the unresolved part is sufficiency without local finiteness under only the two stated hypotheses; the Weyl/quaternion construction gives a candidate positive instance in characteristic zero, not the general implication. Do not reopen the locally finite characteristic-zero case as if it were unresolved.

## Promising approaches

1. **Conjugation-stable tensor quotient.** Let Q=(D tensor D)/S(D). Inner conjugation preserves S(D). Determine whether the existence of an anticommuting pair and [D,D]_F=D forces the induced Jordan map Q->D to be injective.
2. **Lie-ideal methods.** Explore whether conjugacy spans of an anticommuting factor, together with [D,D]_F=D, can replace the split-matrix density argument used for finite central stages.
3. **Non-locally-finite test families.** Examine skew Laurent division rings and free division rings, but first establish an exact nonzero anticommuting pair and prove the commutator-span condition; do not assume either.
4. **Beyond the quaternion/Weyl special case.** The new candidate's coefficient-trace residual is killed by actual conjugation using a shared commutator partner. Explore whether full commutator span alone supplies the analogous identities without a finite central factor, or construct an obstruction to sufficiency.

## Completion criteria

- A proof that the two conditions suffice for arbitrary division algebras; or
- an explicit counterexample with both hypotheses verified and a reproducible tensor/bilinear obstruction.

Record any theorem used with its exact hypotheses. The locally finite theorem is an author-level solved special case, not a proof of this unrestricted question.
