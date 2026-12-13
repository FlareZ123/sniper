# Full literal inversion-sequence weighted enumeration bridge (A53)

This strengthens the already internally verified Lin–Fu Conj. 4.2 / Beaton–Britt Conj. 1.4, proof blob 17227c982f2f7d05c6354c8d715a80316a191e4c. Independent review A53 and A115 satisfied the promotion gate; no new count. A36 and A117 concurrently certified the pointwise inversion-side generation/weight lemmas. The new advance is a duplicate-free exhaustive all-length enumeration, and the complete derivation of the exact weighted row production and support for those *literal* objects, not a further abstract recurrence or only a local mask lemma.

## Reproduction

[Inv110.lean.gz](../sims/Inv110.lean.gz) compressed Git blob 6b471a32f83bc29c94ab86fe18ca0e84c0a8719b, decoded e10b5360984c9ca88ddb88a65f8a6b4b77f9c669. [InvEnumeration53.lean.gz](../sims/InvEnumeration53.lean.gz) compressed 3f9615303e94c2ee1758f87a538c1cd60b1b04a2, decoded 7661ac0b843a17d136f04de199b0a3893badccd6. Imports the earlier [FourStatRecurrence53](../sims/FourStatRecurrence53.lean.gz), compressed 81473bad07ea1f5bf7b89364bbd05aeccb0142b4, decoded 7cc50ce76a3d84f2de2fdd703afd09b82c4b1d7f. Lean 4.36.0-rc2 b35cb10, Std only. In a clean directory containing the three compressed sources:

    for f in FourStatRecurrence53 Inv110 InvEnumeration53; do gzip -dc "$f.lean.gz" > "$f.lean"; done
    export LEAN_PATH=.
    lean --error=hasSorry -DwarningAsError=true -o FourStatRecurrence53.olean FourStatRecurrence53.lean
    lean --error=hasSorry -DwarningAsError=true -o Inv110.olean Inv110.lean
    lean --error=hasSorry -DwarningAsError=true -o InvEnumeration53.olean InvEnumeration53.lean

Strict local run succeeded, 11 new printed axiom reports all exactly [propext, Classical.choice, Quot.sound], no warnings or sorryAx. The earlier algebraic recurrence kernel was also checked.

## Literal semantics and mathematical bridge

Inv110.Bounds uses zero-based indexing: each value is at most its index (the source 1-based inequality 0<=e_i<i). Inv110.Avoid quantifies ordered indices i<j<k in bounds with equal first two values and requires the third at least as large, i.e. absence of 110. Inv110.Good is their conjunction. The prepend-0/delete-decrement inverse, characterization of forbidden 110 masks, and exact binary-mask normal form are proved for arbitrary lists. The nonempty selection mask with child zero count j and distinguished position p is 0^p 1 0^(j-1-p) 1^(k-j), 1<=j<=k, p<j, with k=parent zero count; empty selection is 0^k. Theorems literal_child_classification, literal_child_unique, literal_child_distinct_empty prove exhaustive reversible unique generation. Theorems empty_lift_stats and selected_lift_stats prove all four statistic changes. maxStat counts positions whose value equals the zero-based index, rmin uses strict comparison with every suffix value, repeatStat counts all but the last occurrence of each distinct value. repeat_append_one proves this agrees with the literal earlier-occurrence count (each repeated append contributes one); zero is List.count 0.

InvEnumeration53 defines selectedCodes, children, and the recursively constructed enumerate n. enumerate_exact states, with no premise or finite n bound, that membership is equivalent to Good and length=n. enumerate_nodup proves every object is present exactly once. F(a,b,c)(n,j) is the sum of a^max b^rmin c^rep over this enumeration with j zeros for positive n, and zero at n=0 for the algebraic recurrence convention. The actual empty sequence is separately enumerated once with all statistics zero. F_support, F_base and F_production prove the exact hypotheses required by FourStat.equidistribution_from_combinatorial_bridges for *this* F, not a table defined by recurrence. All integer evaluations are covered, no division by weights. The local mask sum is ab at j=1, a+b+j-2 at j=k>=2, b(a+j-1) at 1<j<k; the unselected mask contributes c at j=k+1. The proof sums over the literal duplicate-free children and parents, groups by the true zero label, and derives the entire row recursion at every positive size.

The remaining formal obligations on the permutation side, dummy-label interleavings, weighted Callan-tree enumeration, and conversion of all integer evaluations to histogram equality are not asserted as kernel-checked by this module. The complete mathematical result remains internally verified.