import Std

namespace MultiForkLeadingTerm57

theorem first_and_second_path_exponents (k L M R i : Nat)
    (hM : M = 2*k+L+1) (hR : M ≤ R) (hi : i < L) :
    0 < R - 2*k - i /\ 0 < R + 1 - 2*k - L := by omega

theorem j2_minus_j1_valuation (k L M R : Nat)
    (hM : M = 2*k+L+1) :
    (2*k+2*R-2) - (R+4*k+L-1) = R-M := by omega

theorem j0_minus_j1_valuation (D k L R : Nat) :
    (D+4*k+L+R+1) - (R+4*k+L-1) = D+2 := by omega

theorem rank_two_p3_no_tie (L f : Nat) (hL : 1 ≤ L) (hf : 1 ≤ f) :
    Not (f*(L+4) = L+7) := by
  by_cases h : f = 1
  · subst f
    omega
  · have hf2 : 2 ≤ f := by omega
    have hmul : 2*(L+4) ≤ f*(L+4) := Nat.mul_le_mul_right (L+4) hf2
    omega

theorem rank_three_D_gt_M (L D : Nat) (hL : 2 ≤ L)
    (hD : 2*D = 12*L + L*(L+1)) :
    L+7 < D := by
  have hprod : 6 ≤ L*(L+1) := Nat.mul_le_mul hL (by omega)
  have h2D : 12*L+6 ≤ 2*D := by omega
  have hcomp : 2*(L+7) < 12*L+6 := by omega
  omega

theorem rank_three_p3_no_tie (L f D : Nat) (hf : 1 ≤ f)
    (hD : 2*D = 12*L + L*(L+1)) :
    Not (f*D = L+7) := by
  by_cases hL : L = 1
  · subst L
    have hD' : D = 7 := by omega
    subst D
    intro heq
    omega
  · have hL2 : 2 ≤ L := by omega
    have hgt := rank_three_D_gt_M L D hL2 hD
    have hmul : D ≤ f*D := Nat.le_mul_of_pos_left D hf
    intro heq
    omega

#print axioms first_and_second_path_exponents
#print axioms j2_minus_j1_valuation
#print axioms j0_minus_j1_valuation
#print axioms rank_two_p3_no_tie
#print axioms rank_three_D_gt_M
#print axioms rank_three_p3_no_tie
end MultiForkLeadingTerm57
