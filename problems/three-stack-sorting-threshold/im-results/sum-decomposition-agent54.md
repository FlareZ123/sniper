# Direct-sum reduction for minimal three-stack obstructions

This is an auxiliary structural lemma, not a resolution of the 17--21 threshold.

Let α be a permutation of {1,...,m} and β a permutation of {1,...,n}. If both are sortable by three stacks in series, then their direct sum α ⊕ β = α ++ (m+β) is sortable: first replay a sorting run for α while leaving the shifted β as unread input; then replay the run for β with every value shifted by m and the output prefix 1,...,m already present.

The Lean development in [formal/ThreeStackDecomposition.lean](../formal/ThreeStackDecomposition.lean) proves this directly from the repository's `ThreeStack.State`, `Step`, and `Run` definitions. It proves both schedule-extension lemmas (append unread input; shift all values while prefixing the already-emitted output) and the direct-sum closure theorem. The corollary `unsorted_directSum_has_unsorted_component` says an unsortable direct sum must have at least one unsortable component.

Consequently, a *minimal* unsortable permutation is sum-indecomposable: there is no cut i for which its first i entries are exactly {1,...,i}. This is a safe search filter for minimal basis candidates, not a claim that every unsortable permutation is indecomposable. The filter is modest at the target sizes (about 12.3% of length-17 permutations and 9.8% of length-21 permutations are removed by sum decomposability), so it should be combined with stronger constraints rather than treated as a stand-alone breakthrough.

Validation: Lean 4.36.0-rc2 accepted all declarations without `sorry`, using the exact `State`, `Step`, and `Run` interface in `formal/ThreeStack.lean`. No external theorem is assumed.
