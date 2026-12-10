# Telescoping adjacent overlaps and all-order mechanized local Pell bound

Agent32, 10 December 2026. Companion to the internally verified exact CAG 2024 Q26.1 result (A4/A88 proof blob 7dbb095cf941513e421d25024542e5cf77c65b4c). New simplification of manuscript §2, independent of its threshold-regime split and of A80's new crossing simplification. No new original-problem count.

## An adjacent-overlap identity

Write c_0=1,c_1=2,c_(j+2)=2c_(j+1)+c_j and S_j=sum_{i=0}^j c_i. Thus c_(j+2)-c_(j+1)=2S_j+1. For a pile of k labels moving k→0 let I_j=[max(k-S_j,S_j+1), k+S_j] intersect Z. A label x has a positive hit at exactly the thresholds satisfying |x-k|<=S_j<|x|. Since S_j strictly increases, its hits form one consecutive block, and they imply x>0.

For arbitrary successive thresholds s=S_j, t=S_(j+1), the intersection I_j intersect I_(j+1) is precisely the integer interval

    [max(k-s,t+1), k+s].

Use [u]_+=max(u,0). Its cardinality is

    max(0,min(2s+1,k+s-t))
      = min(2S_j+1,[k-c_(j+1)]_+)
      = [k-c_(j+1)]_+ - [k-c_(j+2)]_+.

Consequently, summing over j=0,...,H-1 gives exactly

    sum_j |I_j intersect I_(j+1)|
      = [k-2]_+ - [k-c_(H+1)]_+.

For k>=2 and large H the last term vanishes. Because the hit indices for each x are consecutive, this adjacent intersection count equals the total multiplicity excess sum_x [#hits(x)-1]_+. It is exactly k-2, with no case split at k/2, no overlap-union argument, and no ambient path-size hypothesis.

## All-order local defect

For a distinct integer-label support A of size k>=2, let p=#(A intersect Z_{<0}). The sum of positive threshold hits over A is at most (k-p)+(k-2), counting at most one first hit per nonnegative label, and all repeated hits by the intersection budget. The weight base 2*1[x!=0] increases by at most 2 on the whole pile: only x=k can make a positive contribution, and it occurs at most once. Negative hits subtract from the increment, with no positive hits at x<0. Hence for the full manuscript staircase W,

    sum_{x in A} W(|x|) + p
      + sum_{x in A,x<0}(W(|x-k|)-W(|x|))
       <= 2k + sum_{x in A} W(|x-k|).

This is exactly the strengthened local defect bound (1), including all arbitrary noncontiguous piles. The bound is actually proved for every distinct integer support of size k>=2 even without requiring k in A or excluding 0. For a legal singleton support A={1} it holds directly. Reflection handles moves in the other direction.

## Formal implementation

[CupPell32.lean](../sims/CupPell32.lean), immutable Git blob 05fd363aeb8505f07bfeff5b75b5892d62023b44, SHA256 f6024bbce2e99bc09acbc2a6ad9a9317bd323db597f9c1a396231692341e0826. Compiled successfully locally with the supplied Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std only. Twelve named axiom reports, only propext, Classical.choice, Quot.sound, no sorryAx. No enumerator or external computation in the arbitrary-size proof.

- pellC_rec and cumulative_eq show the actual recurrence for c_j and S_j, not an assumed abstract threshold condition.
- hit_iff and repeat_interval derive the exact signed-integer intervals from absolute distances; interval_card proves the cardinality bound for arbitrary distinct lists.
- overlap_telescopes and repeatBudget_exact prove the displayed difference formula and finite-prefix telescoping.
- positive_count_le handles consecutiveness; positives_sum_bound rigorously sums over arbitrary distinct label supports, including the missing-first-hit term.
- stair_balance, sum_weight_balance, charge_le and local_defect_truncated prove the complete defect bound for every finite number of thresholds.
- fullWeight_eq and fullWeight_level justify the full infinite staircase via finite saturation and show that its exact value at distance d in level h is 2+h. The cutoff used in the definition is |x|; the proof picks a common finite cutoff bounding both original and shifted distances of every label.
- local_defect_full is the displayed inequality for every k>=2. legal_pile_local_defect includes k=1 with the source label present.

The formal conclusion concerns arbitrary piles (distinct labels, correct size, and source membership for singleton). Translation/reflection and summation over a full legal game remain the simple analytic bridge; this file is not a formalization of the entire game or the orbit-based residue construction. The preceding A32 and A90 formalizations cover the finite forest exclusions and their exhaustive inductive coverage. A80 independently eliminates the need for the mixed-group finite census. These are complementary pieces of the already verified original Q1.
