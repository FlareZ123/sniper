# Literal permutation minimum-split and rank bridge (A53)

This module addresses the still-open *formalization* obligation in the internally verified Lin–Fu 4.2 / Beaton–Britt 1.4 proof, not another original solution count.

[Perm2314.lean.gz](../sims/Perm2314.lean.gz) compressed Git blob 92ae344b4c8e75460169f4af727499b5ced86a6d; decompressed e36d205320f6d536b6b702c4dc4d5fb682fa872d. Lean 4.36.0-rc2 b35cb10, Std only. Reproduce:

    gzip -dc Perm2314.lean.gz > Perm2314.lean
    lean --error=hasSorry -DwarningAsError=true Perm2314.lean

All 14 printed axiom reports contain only propext, Quot.sound, and (where used) Classical.choice.

## Literal semantics and verified obligations

* Avoid uses zero-based bounded indices i, i+1, j, k, i+1<j<k<length, and forbids P_j<P_i<P_(i+1)<P_k: exactly the source vincular pattern 23-1-4. Cross states that every ascent top in L exceeds every value of R. avoid_split proves equivalence for L ++ m :: R with literal smallest value m, disjoint value sets and both blocks above m, not a pattern production rule taken as a hypothesis.
* rmin counts positions strictly below all later entries, lmin uses reverse, rmaxAbove counts strict right maxima exceeding a threshold, and asc counts adjacent strict increases. rmin_split, lmin_split, rmax_split_nonempty, rmax_split_empty, asc_split prove all four exact changes. Right maxima for L use max of R and the ambient cutoff; empty R contributes the new minimum exactly when above cutoff.
* standardize replaces each value x by 1+#values<x. standardize_rank_perm proves that any distinct list becomes a permutation of the exact range 1..length, no hidden bounded-n assumption. avoid_standardize and stats_standardize preserve the pattern and record/ascent counts. rmax_standardize_absent and tops_standardize transport the dummy-max cutoff to t=#L labels below that maximum; rmax_standardize also covers arbitrary ambient cutoffs including equality. cross_iff_tops equates Cross with the literal ascent-top bound when R has a maximum.
* relabel maps each rank x to the x-th sorted label; standardize_relabel and relabel_standardize prove both inverse directions on exact label sets. Hence standardization is a bijection of permutations on each fixed label set, not just preservation of comparisons.

The module is independent of the inversion modules and the abstract recurrence kernel. It checks the pointwise permutation identities and standardization, but not yet the actual duplicate-free weighted permutation enumeration or the A/B dummy interleaving sums and Callan-tree realization. Those remain analytic in the complete proof; the candidate's internally verified status is unchanged.
