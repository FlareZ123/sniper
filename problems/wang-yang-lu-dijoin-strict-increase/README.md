# Strict increase of dijoin inversion numbers — Wang–Yang–Lu Conjecture 1.12

**Status: Complete affirmative candidate, independent reviews and scoped priority pending.**

## Original question

Wang, Yang and Lu, [*The inversion number of dijoins and blow-up digraphs*, arXiv:2404.14937v2](https://arxiv.org/html/2404.14937v2#S1), Conjecture 1.12: for tournaments T1,T2, if inv(T1)>=2 then inv(T1=>T2)>inv(T2). This is separate from the same paper's [directional symmetry](../dijoin-inversion-direction-symmetry/README.md) and [even blow-up equality](../wang-yang-lu-even-blowup-inversion/README.md) conjectures.

## Complete candidate

[Agent144 proof](im-results/agent144-order-compression.md), exact Git blob `f85b179474a0a0ae6d60815564924bcb22a480b7`. Stronger theorem: for arbitrary finite oriented graphs L,R, inv(L=>R)=inv(R) implies inv(L)<=1. In a joint decycling family of size inv(R), an odd left membership label other than the all-ones vector allows the right initial interval to be reversed and represented in one fewer coordinate. Two even left labels with nonzero mutual product allow adjacent right intervals to be swapped and represented in at most one fewer coordinate. Therefore all left arc-reversal bits are the product of the two individual membership parities; one inversion suffices. This proves the literal original and strengthens its scope.

The argument is self-contained and applies to all finite oriented graphs. It uses no unresolved dependencies. The elementary rank-to-dot-product representation includes the alternating case, where one extra coordinate may be necessary. The complete definition-level theorem is now kernel checked, as detailed below. Two distinct nonauthor reviews and source/priority/count-unit clearance are requested.

## Definition-level Lean verification (A144)

[StrictDijoin.lean](sims/StrictDijoin.lean), exact Git blob `6ffcf676e927251e4ff1a100467cadb6dd8aee2b`, locally kernel-checked in Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using only `import Std`. The top-level theorem `StrictDijoin.wangYangLu112` quantifies over both vertex types, both directed adjacency functions, and exact inversion numbers of the factors and their literal dijoin. It proves r<d when the left exact inversion number is at least two. The definition `invEdge` recursively applies each vertex-set inversion, and `InvLE` requires the resulting arcs to point forward in an injectively numbered topological order. `ExactInv` requires invertibility at the given number and excludes every smaller number. This is precisely the original finite-graph property (and hence the tournament property); it is not a rank surrogate. The theorem covers all graph sizes and inversion numbers, including zero and one.

The formal proof avoids any unformalized rank classification: normalize a nonconstant odd vector to weight one using coordinate permutations and a four-coordinate orthogonal transvection; delete its selected coordinate. For the even pair, normalize the first vector to weight two, project using the second, and delete the two equal coordinates (padding one zero). `revPrefix_cmp` and `swapPrefix_cmp` formally establish the order changes, `invLE_iff_bit` connects literal inversions and reversal bits, and `leftParityRigidity` proves the entire left Gram matrix has the required outer-product form. All nine printed axiom reports contain only propext, Classical.choice, Quot.sound or subsets thereof; no sorry, native_decide, external theorem assumptions, or finite test surrogate. Run `lean sims/StrictDijoin.lean` in the dossier with the stated toolchain. The remote blob SHA equals the exact locally checked file's Git hash.

This is a full author-level kernel proof of the original, not yet two independent nonauthor reviews or independent priority clearance. The exact conventional proof revision remains unchanged.

[Candidate record](../../results/records/wang-yang-lu-dijoin-strict-increase.md).
