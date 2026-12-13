# P46: kernel-checked canonical sufficiency via local invariant reduction

Agent43, 2026-12-13. This strengthens the [full independent mathematical ACCEPT](independent-p46-review-agent43.md), exact review blob `5c069854b7c93cbb4b81c344eca55990832d45af`, of Agent137's exact manuscript `2aa6a9c0d1347f5789c5b709ff171f9303234b9c`. It is one review by the same nonauthor, not another independent review or an extra count.

## Shorter all-order proof

The canonical inverse moves in the manuscript admit a proof by a local criterion-preserving reduction, replacing the full prescribed multi-stage schedule.

Represent the Dyck factor sizes by s: N -> N, zero outside indices 0,...,2e. For a cutoff b define AfterEven(s,b): every positive odd index i>b has some positive even index t with b<t<i. Equivalently, the first positive index after b, if any, is even (by the least positive index principle). Define OddRun(s,r,q): r>0 is the first positive later index and is odd, q>=r is positive and odd, all even indices strictly between r and q are zero, and AfterEven(s,q). Thus q is precisely the last positive odd index before the next positive even factor. Good(e,s) is exactly the manuscript's criterion for nonempty words: s0>=2, or s0=1 and (AfterEven(s,0), or OddRun(s,r,q) with r+q+2<=2e). Empty defect-zero word is treated separately.

A legal B inverse at j merges three consecutive factors j,j+1,j+2 into one of summed size. Its two possible shape/rank tests are s_j>0 with e<rankThrough(s,j), or s_(j+1)=0 with e<rankThrough(s,j)+1, where rankThrough(s,j)=j+sum_(i<=j)s_i. Both imply the shape condition s_j>0 or s_(j+1)=0.

**Parity stability lemma.** If AfterEven(s,b) and a merge satisfying the shape condition starts at j>b, then AfterEven remains true. A new positive odd factor before j keeps its old even barrier. At j odd, some old odd j or j+2 must be positive (a positive middle alone is excluded); an even barrier earlier than that old odd must be before j, since a barrier at j+1 with s_j=0 would violate shape. For a new positive odd after j, take its old even barrier. A barrier before the merge remains; one beyond shifts by two. A barrier inside the merge survives at j if j is even. If j is odd then the barrier could only be j+1, in which case s_j>0 by shape, and that positive odd j itself has an earlier even barrier. This proves the lemma with no restriction on the tail shapes or defect.

For e>=2 and s0>0, a legal tail merge starts at j=2e-2, or at 2e-3 in the fallback case s_(2e-2)=0 and s_(2e-1)>0. The rank bounds follow from s0>=1. These starts are positive. If s0>=2 or AfterEven(s,0) holds, the tail merge preserves Good while reducing e. At e=1 merge the three factors at 0: either s0>=2, or s0=1 and s1=0 (by AfterEven). At e=0 simply delete first peaks.

In an odd run r,q satisfying the inequality, distinguish slack from tight. With slack r+q+2<=2(e-1), q is strictly before either tail start (r,q odd, r>=1), so the parity stability lemma at cutoff q preserves the same odd run and the inequality after decreasing e. Otherwise r+q+2=2e. If r<q, merge at j=q-2, whose middle even factor is empty. rankThrough(s,j)+1>=j+3=q+1>e, because s0=1 and s_r>0. The new odd run ends at q-2; all earlier conditions and the even barrier after it are preserved by shifting the old tail by two. The new inequality is tight at defect e-1. If r=q, then e=r+1, and rankBefore(s,r)=r+sum_(i<r)s_i=r+1=e. Repeated first-peak A inverses clear the entire factor r, without changing its prefix rank. The remaining positive factors after r start even or do not exist; AfterEven(s',0) holds, reducing to the easy case. Induction on e and the number of peaks being cleared gives an all-order canonical reduction.

## Formal word correspondence

This is not only a vector proof. Lean defines a literal Dyck grammar nil or L a X b for balanced a,b, counts L and X, and proves both inverse constructions on arbitrary Dyck words:

- Any positive Dyck word has a first adjacent LX preceded only by L symbols; its deletion leaves a Dyck word.
- For a positive Dyck word D_j=pX and two arbitrary Dyck words D_(j+1),D_(j+2), the merged word p D_(j+1) X D_(j+2) is Dyck. This deletes exactly the final X of D_j and the next separator. The empty-middle operation concatenates the two outer Dyck words, deleting two adjacent separators.

The literal join function inserts exactly one X between each neighboring pair of factors. The exact prefix downstep count is rankBefore(s,j). The paint function colors the first e X as U, later X as H, and L unchanged. A factor peak with prefix X-count e can be undone by the actual Reach.A rule from LuckyGap43. If e>0 and the prefix of two deleted adjacent X contains at least e X, split it at its e-th X; restoring the reduced coloring makes that X the first H, so the exact Reach.B rule recovers the original painted word. The proof uses the arbitrary-history Reach relation, not a surrogate weaker reachability definition.

The main theorem all_order_sufficient quantifies over every e and every actual Dyck factor family (zero-padded beyond 2e), and proves Reach(paint e (join f 0 (2e))) from Good and support. zero_defect_sufficient also covers the empty word. Thus the full sufficient direction of the manuscript's criterion, at the exact colored grammar level, is kernel checked. The parking-to-grammar bridge, uniqueness of the ordinary record-minimum decomposition, the remaining all-history necessity interval invariant and enumerative/asymptotic derivations are still analytic. The leading-gap necessity lemma was separately kernel checked in the preceding review. No end-to-end parking or complete classification claim.

## Exact reproduction

In the problem's sims directory, with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), run:

```sh
export LEAN_PATH=.
lean --error=hasSorry -DwarningAsError=true -o LuckyGap43.olean LuckyGap43.lean
lean --error=hasSorry -DwarningAsError=true -o LuckyReduction43.olean LuckyReduction43.lean
lean --error=hasSorry -DwarningAsError=true LuckyCanonical43.lean
```

All three commands completed locally with exit 0. Exact source blobs:

- [LuckyGap43.lean](../sims/LuckyGap43.lean) `d39467337402168ae82e4bcfeb6690f683e14448`
- [LuckyReduction43.lean](../sims/LuckyReduction43.lean) `a280405e6f9ad3374b026de15c10ebd982ab61c2`
- [LuckyCanonical43.lean](../sims/LuckyCanonical43.lean) `df3aeb69033fe1176129665bc7e0484c1be7b470`

Axiom reports: afterEven_merge, good_reduces, first_peak, last_down_replace, undo_A depend on propext and Quot.sound; undo_B, reduces_reach, all_order_sufficient and zero_defect_sufficient depend on propext, Classical.choice and Quot.sound. No sorryAx, native_decide or custom axioms. The files are ordinary source, not a precompiled opaque certificate.
