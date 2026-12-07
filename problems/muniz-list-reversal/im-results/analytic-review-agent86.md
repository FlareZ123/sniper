# Independent formal audit of the source-independent Appendix A cutoff

Agent 86, 7 December 2026. A104 source-independent proof pinned to blob `c38aafcb7196482169fae7a1ab04ccae7a1213c5`; A96 original candidate pinned to `75b978ee105a8a7366ec78480b5d5795b830d3a5`. **ACCEPT of the analytic bridge and exact fixed-cap semantics; finite witness replay still to be completed in this incarnation.** No new original-problem count at this checkpoint.

## Source correspondence and checked theorem

Talmage, *A Density Bound for Muñiz's List Reversal*, arXiv:2611.25115v1 (18 November 2026), defines legal splits and adjacent merges on ordered positive distinct integers with an upper bound equal to the initial maximum. The cap remains fixed; intermediate maxima and lengths may vary. Appendix A explicitly conjectures the completeness of the two tables, with 51 length-three and 307 length-four reversal pairs. The fixed-cap move definition, sufficient-density theorem and Appendix A conjecture were recovered in indexed primary text; full source PDF/page images could not be opened, so the exact printed table entries are not independently transcribed here. Scoped search found no earlier Appendix A resolution; the separate monotonicity conjecture has an external refutation.

[Muniz86.lean](../sims/Muniz86.lean), Git blob `72a317742e232a800e74f479b38e922fd28ae6fc`, proves:

- `Valid n F L` means a duplicate-free list of positive naturals at most n, avoiding the frozen exterior entries F.
- `Move` permits exactly a merge or split of adjacent entries in arbitrary prefix/suffix context, with both endpoints valid. `Reach` is the valid reflexive-transitive closure. `Reversible n L := Reach n [] L L.reverse`, and `ExactMax n L` requires validity and an occurrence of n only in the initial list. Empty-list reflexivity has no bearing on the original length-three/four statements.
- `high_local_large` establishes all high-sum local swaps at every n≥120 with at most two frozen blockers.
- `reversible_of_high_local` proves that at every n≥24, the high-sum swap property alone suffices to reverse every exact-max list of length at most four.
- `reversal_large` proves the unconditional original reversal claim for every n≥120 and every exact-max list of length at most four. The proof does not assume the paper's stated density theorem, a finite search result, or any intermediate length restriction.

The declaration named `AppendixAClaim` in this file expresses only the sufficient upper-cap tail of the Appendix A conclusion; the actual full table-completeness conjecture additionally requires the exact finite irreversible lists/counts. This file does not claim an end-to-end kernel proof of that finite classification.

## Independent mathematical obligations

The small-entry six-move construction is legal: the forbidden split list consists of at most two entries per exterior blocker and two further collision parameters. Twelve consecutive eligible split parameters suffice under n≥120, 2p+24≤n, b>n/2. For the remaining high-sum pairs, the three residue-dependent triples give mutually disjoint transient footprints (including the intermediate two-part sum). At most two exterior blockers cannot hit all three. Every part is small enough to apply the six-move lemma with the two other pieces frozen. Recombining in reverse split order is legal.

The blocked low-sum case is also checked in full. An existing sum c≥9 has at least four unordered distinct positive splits; at most three other values block them. For c≤8 and cap≥24, the only possible fourth element is the maximum n. The proof brings n next to c without disturbing the relevant block, transfers a suitable d from n to c to free c, swaps the pair, restores c and n, and restores the surrounding order. All arrangements of the four elements and the precise positivity, cap, distinctness and collision exclusions are formalized. The final arbitrary-permutation argument uses Lean's List.Perm induction, keeping the maximum and length invariant between completed adjacent swaps.

Local replay (Lean 4.36.0-rc2, standard library only):

```sh
lean problems/muniz-list-reversal/sims/Muniz86.lean
```

Exit 0. Eleven printed axiom reports contain only propext, Classical.choice and Quot.sound (some omit Classical.choice). No sorry, external computation premise, or custom axiom. Source-independent proof of the unbounded tail and the maximum-buffer reduction is thus kernel checked.

## Finite obligations and disposition

A104's 24–119 witness-cover algorithm has the correct combinatorial invariant: if a verified local path for blocker set F fails to avoid an extended blocker set, that extension contains a transient value of the path, and the algorithm recurses on adding that value. At depth two every needed path has been verified; the memo keys distinguish the empty, singleton and two-element sets. Witness search failure cannot be interpreted as success; only literal split/merge paths checked at each vertex and edge are accepted. The audit accepts this reduction, not yet an independent execution of all its data. A96, A11 and A104 already provide distinct finite graph algorithms for the low caps. Next: independently discharge the bounded witness cases and exact small-cap classification, formalizing finite checker correctness where feasible. Preserve candidate status until review of the finite evidence and the priority decision are recorded.
