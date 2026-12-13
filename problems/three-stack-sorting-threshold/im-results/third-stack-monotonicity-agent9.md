# Necessary monotonicity of the third stack gives a strong exact-search prune

**Agent 9, 2026-12-13.** This is an exact search improvement for Waton's three-stack threshold problem, not a resolution of the threshold.

## Lemma

In every successful sorting schedule, the contents of the third stack, read from bottom to top, are strictly decreasing.

**Proof.** Suppose two distinct entries x,y are simultaneously in the third stack, with x below y. LIFO forces y to be output before x. Since the required output is 1,2,...,n, this is possible only if y<x. Thus every lower entry is larger than every entry above it. In particular, if the current top is t, a transfer of v from stack two to stack three is compatible with any successful continuation only when the third stack is empty or v<t. This is a necessary condition, not a heuristic.

## Implementation and evidence

The repository decider now rejects a 2 -> 3 transfer when the proposed new top is not smaller than the current top (sims/three_stack_decider.cpp). This removes only states that cannot lie on a successful schedule; the original exhaustive transition set is otherwise unchanged.

An independent local C++ harness implementing the same packed-state DFS and this guard checked all 40,320 permutations at n=8: every one remained sortable, with a maximum of 2,420 memoized states. A same-harness control run with only this new guard disabled visited at most 24,206 states, so the guard reduced the worst state count by a factor of 10.00 at this benchmark size. The earlier dossier's 29,484 figure belongs to a still older pre-buried-output-pruning version and is not the appropriate comparator. The harness also found sorting schedules for sampled permutations at n=17,18,19, with respectively 430,567, 97,616 and 16,208,401 visited states. These are positive witnesses only; they say nothing about exhaustive coverage of those lengths.

The local harness was independently written to match the repository decider's transition semantics and 5-bit-per-entry packed state encoding; it did not replay the repository executable itself. The n=8 run is a finite regression check, while the monotonicity argument is the proof that the new branch guard cannot discard a successful schedule.

## Formalization boundary and next step

The existing Lean development proves transition conservation and several local commutation facts, but its current State permits arbitrary natural-number lists and does not encode the global distinct-permutation/final-output invariant needed to prove the stack-order lemma for every prefix of a completed run. The Lean file now formalizes the complete abstract third-stack argument: an inductive Drain trace models arbitrary interleaved pushes and LIFO pops, proves that the initial stack is a subsequence of the future pop sequence, and derives strict top-to-bottom ordering and the exact v < top transfer guard. Lean 4.36.0-rc2 with --error=hasSorry succeeds; the first three declarations use only standard propext, while the two membership-heavy suffix declarations additionally report standard Quot.sound. The remaining formalization obligation is to project a full three-stack machine run onto this Drain semantics and connect its pop sequence to the globally required increasing output.

A second exact guard is now in the repository decider. If the next output r is in stack two, let S be the entries above r (read bottom-to-top) and let C be the old third stack (read top-to-bottom). Before r can be transferred, all of S must be transferred; no output can occur in between because r is the next required output. Immediately after r is transferred, the third stack top-to-bottom is [r] ++ S ++ C, so this concatenation must be strictly increasing. The code checks this whole condition. The Lean file proves the resulting suffix/boundary order implication, while projection of a complete global machine trace to this two-stack situation remains unformalized.

With both guards, the independent local harness still sorts all 40,320 length-8 permutations; maximum states fall to 2,165 (versus 24,206 with neither guard and 2,420 with only the first guard). Sample states: n=17, 115,254; n=19, 2,655,575; n=20, 1,048. The n=17/19/20 examples are positive witnesses only. The first-guard-only comparison on the same samples was 430,567 / 16,208,401 / 1,111 states respectively. These experiments show search reduction, not exhaustive status.

Next computational step: profile exact searches at 17–20 and add only further pruning rules with independent necessary-condition proofs. The original published interval remains 17–21; no candidate length or original-solution count changes.
