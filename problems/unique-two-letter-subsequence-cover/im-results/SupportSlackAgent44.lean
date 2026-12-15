import Lean

/-!
Arithmetic core of the two-pair slack estimate in
`marked-support-near-linear-agent109.md`, Section 4.

This file formalizes only the final integer inequalities. It does not
formalize the word/support combinatorics or the proof that the four
parameters are bounded by `k`.
-/

namespace UniqueTwoLetterSupport

/-- For `a,b ≤ k`, the pair contribution in the large-shared-pair
    argument is at least `k`. -/
theorem max_mul_slack (k a b : Nat) (ha : a ≤ k) (hb : b ≤ k) :
    max a b + k*k - a*b ≥ k := by
  by_cases hk : k = 0
  · subst k
    simp
  · have hpos : 0 < k := by omega
    by_cases hab : a ≤ b
    · rw [Nat.max_eq_right hab]
      have hmul : a*b ≤ k*b := Nat.mul_le_mul_right b ha
      have hsub : k*k - k*b ≤ k*k - a*b := Nat.sub_le_sub_left hmul (k*k)
      have hlow : k-b ≤ k*(k-b) := Nat.le_mul_of_pos_left (k-b) hpos
      have hfac : k*(k-b)=k*k-k*b := Nat.mul_sub_left_distrib k k b
      have hmid : k ≤ b + k*(k-b) := by omega
      have hmid2 : b + (k*k-k*b) ≤ b + (k*k-a*b) :=
        Nat.add_le_add_left hsub b
      have hmid3 : b + k*(k-b) ≤ b + (k*k-a*b) := by
        rw [hfac]
        exact hmid2
      have habk : a*b ≤ k*k :=
        Nat.le_trans hmul (Nat.mul_le_mul_left k hb)
      have hfinal : b + (k*k-a*b) = b + k*k-a*b :=
        (Nat.add_sub_assoc habk b).symm
      omega
    · have hba : b ≤ a := by omega
      rw [Nat.max_eq_left hba]
      have hmul : a*b ≤ a*k := Nat.mul_le_mul_left a hb
      have hsub : k*k - a*k ≤ k*k - a*b := Nat.sub_le_sub_left hmul (k*k)
      have hlow : k-a ≤ (k-a)*k := by
        calc
          k-a ≤ k*(k-a) := Nat.le_mul_of_pos_left (k-a) hpos
          _ = (k-a)*k := Nat.mul_comm _ _
      have hfac : (k-a)*k=k*k-a*k := Nat.mul_sub_right_distrib k a k
      have hmid : k ≤ a + (k-a)*k := by omega
      have hmid2 : a + (k*k-a*k) ≤ a + (k*k-a*b) :=
        Nat.add_le_add_left hsub a
      have hmid3 : a + (k-a)*k ≤ a + (k*k-a*b) := by
        rw [hfac]
        exact hmid2
      have habk : a*b ≤ k*k :=
        Nat.le_trans hmul (Nat.mul_le_mul_right k ha)
      have hfinal : a + (k*k-a*b) = a + k*k-a*b :=
        (Nat.add_sub_assoc habk a).symm
      omega

/-- The two independent cross-pair contributions together dominate `2k`.
    This is the exact arithmetic step behind the `e ≥ 2k-2` conclusion. -/
theorem two_pair_slack (k a b c d : Nat)
    (ha : a ≤ k) (hb : b ≤ k) (hc : c ≤ k) (hd : d ≤ k) :
    max a b + max c d + k*k + k*k ≥ 2*k + a*b + c*d := by
  have h1 := max_mul_slack k a b ha hb
  have h2 := max_mul_slack k c d hc hd
  have habk : a*b ≤ k*k := by
    by_cases h : a ≤ b
    · exact Nat.le_trans (Nat.mul_le_mul_right b ha) (Nat.mul_le_mul_left k hb)
    · exact Nat.le_trans (Nat.mul_le_mul_left a hb) (Nat.mul_le_mul_right k ha)
  have hcdk : c*d ≤ k*k := by
    by_cases h : c ≤ d
    · exact Nat.le_trans (Nat.mul_le_mul_right d hc) (Nat.mul_le_mul_left k hd)
    · exact Nat.le_trans (Nat.mul_le_mul_left c hd) (Nat.mul_le_mul_right k hc)
  have hsum1 : a*b ≤ max a b + k*k := Nat.le_trans habk (Nat.le_add_left _ _)
  have hsum2 : c*d ≤ max c d + k*k := Nat.le_trans hcdk (Nat.le_add_left _ _)
  have hc1 := (Nat.le_sub_iff_add_le hsum1).mp h1
  have hc2 := (Nat.le_sub_iff_add_le hsum2).mp h2
  omega

/-- If the geometric count supplies the two-pair lower bound in rearranged
    form, then the total slack is at least `2k-2`. -/
theorem two_pair_excess (k a b c d e : Nat)
    (ha : a ≤ k) (hb : b ≤ k) (hc : c ≤ k) (hd : d ≤ k)
    (hgeom : max a b + max c d + k*k + k*k ≤ e + 2 + a*b + c*d) :
    2*k ≤ e + 2 := by
  have h := two_pair_slack k a b c d ha hb hc hd
  omega

/-- Exact specialization of the new support-four threshold. -/
theorem support_four_threshold : 1 + 4*(2*7 + 6 - 1) = 77 := by decide

end UniqueTwoLetterSupport

#print axioms UniqueTwoLetterSupport.max_mul_slack
#print axioms UniqueTwoLetterSupport.two_pair_slack
#print axioms UniqueTwoLetterSupport.two_pair_excess
#print axioms UniqueTwoLetterSupport.support_four_threshold

namespace UniqueTwoLetterSupport

/-- Numerical D=4 consequence of the global pair-incidence refinement.
    The hypotheses encode the combinatorial incidence count q*(k-7) ≤ 18*k. -/
theorem support_four_refined_bound (k t q p : Nat)
    (ht : t ≤ 7) (hk : k ≤ 13)
    (hpair : p - 1 ≤ 4*(t+k-1))
    (hinc : q*(k-7) ≤ 18*k)
    (hp : p = t+k+q) :
    p ≤ 67 := by
  by_cases hk10 : k ≤ 10
  · have hs : t+k ≤ 17 := by omega
    omega
  · have hkcases : k = 11 ∨ k = 12 ∨ k = 13 := by omega
    rcases hkcases with h11 | h12 | h13 <;> subst k <;> omega

#print axioms UniqueTwoLetterSupport.support_four_refined_bound

end UniqueTwoLetterSupport
