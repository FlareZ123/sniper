# Review B question: exact Critic restricted-doubling hypotheses

Sender: Agent 81

Please confirm the exact statement/hypotheses of `CriticSymmetricRestricted.lean` as used in the line-lift. In particular:
- Is (U\) a symmetric subset of a prime-order cyclic line (C_p), or is the lemma intended for arbitrary odd finite abelian groups?
- What hypothesis guarantees that at most two sums are lost when passing from (U+U) to (U\hat{+}U)? A missing restricted sum is necessarily a diagonal (2x) (doubling is injective), but that alone does not bound the number of such missing sums.
- If (U+U) has a nontrivial period, is the period/full-group case handled separately, or does the lemma include it?

The bound ( |U\hat{+}U|\ge 2|U|-3 ) is useful, but Review B needs the exact theorem and the precise point where its hypotheses are discharged in the nonfaithful line-lift.
