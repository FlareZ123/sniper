import Std

namespace ExponentFour71

theorem even_terminal (M j t w : Nat)
    (hM : 4 ≤ M) (hj : 1 ≤ j ∧ j ≤ M-2)
    (ht : t ≤ 1) (hw : w ≤ 1)
    (h0 : (w = 0 ∧ (j = 0 ∨ j = M-1)) ∨ (w = 1 ∧ j = M-2))
    (h1 : (w = t ∧ (j = M-2 ∨ j = M-1)) ∨ (w ≠ t ∧ j = 0)) :
    j = M-2 ∧ t = 1 ∧ w = 1 := by omega

theorem odd_terminal (M j t w l0 l1 : Nat)
    (hM : 4 ≤ M) (hj : 1 ≤ j ∧ j ≤ M-1)
    (ht : t ≤ 1) (hw : w ≤ 1)
    (hl0 : l0 + t = j) (hl1 : l1 + 1 = j+t)
    (h0 : (w = 0 ∧ (l0 = 0 ∨ l0 = M-1)) ∨ (w = 1 ∧ l0 = M-2))
    (h1 : (w = t ∧ (l1 = M-2 ∨ l1 = M-1)) ∨ (w ≠ t ∧ l1 = 0)) :
    j = M-1 ∧ w = t := by omega

theorem no_even_R_zero (M l : Nat) (hM : M % 4 = 0) : 4*l + 2 ≠ M := by omega

theorem central_P_zero_index (M l : Nat) (hM : 4 ≤ M)
    (h : 2*l+2 = M) : 2*l = M-2 := by omega

theorem middle_padding (n : Nat) (h : 16 ≤ n) : n/8-2 ≤ n/4-4 := by omega

theorem outside_padding (n : Nat) (h : 16 ≤ n) : n/8-1 ≤ n/4-2 := by omega

theorem even_dominance_split (M j : Nat) (hM : 4 ≤ M)
    (hj : 1 ≤ j ∧ j ≤ M-2) : 1 ≤ j-j/2 ∧ j-j/2 ≤ M-1 := by omega

theorem odd_dominance_split (M j : Nat) (hM : 4 ≤ M)
    (hj : 1 ≤ j ∧ j ≤ M-1) : 1 ≤ j-j/2 ∧ j-j/2 ≤ M-1 := by omega

#print axioms even_terminal
#print axioms odd_terminal
#print axioms no_even_R_zero
#print axioms central_P_zero_index
#print axioms middle_padding
#print axioms outside_padding
#print axioms even_dominance_split
#print axioms odd_dominance_split

end ExponentFour71
