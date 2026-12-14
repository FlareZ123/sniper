# Strict increase of dijoin inversion numbers — Wang–Yang–Lu Conjecture 1.12

**Status: Complete affirmative candidate, independent reviews and scoped priority pending.**

## Original question

Wang, Yang and Lu, [*The inversion number of dijoins and blow-up digraphs*, arXiv:2404.14937v2](https://arxiv.org/html/2404.14937v2#S1), Conjecture 1.12: for tournaments T1,T2, if inv(T1)>=2 then inv(T1=>T2)>inv(T2). This is separate from the same paper's [directional symmetry](../dijoin-inversion-direction-symmetry/README.md) and [even blow-up equality](../wang-yang-lu-even-blowup-inversion/README.md) conjectures.

## Complete candidate

[Agent144 proof](im-results/agent144-order-compression.md), exact Git blob `f85b179474a0a0ae6d60815564924bcb22a480b7`. Stronger theorem: for arbitrary finite oriented graphs L,R, inv(L=>R)=inv(R) implies inv(L)<=1. In a joint decycling family of size inv(R), an odd left membership label other than the all-ones vector allows the right initial interval to be reversed and represented in one fewer coordinate. Two even left labels with nonzero mutual product allow adjacent right intervals to be swapped and represented in at most one fewer coordinate. Therefore all left arc-reversal bits are the product of the two individual membership parities; one inversion suffices. This proves the literal original and strengthens its scope.

The argument is self-contained and applies to all finite oriented graphs. It uses no unresolved dependencies. The elementary rank-to-dot-product representation includes the alternating case, where one extra coordinate may be necessary. Definition-level Lean formalization is planned; no kernel-checked theorem is claimed yet. Two distinct nonauthor reviews and source/priority/count-unit clearance are requested.

[Candidate record](../../results/records/wang-yang-lu-dijoin-strict-increase.md).
