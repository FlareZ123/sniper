import Std

/-! Independent Agent135 arithmetic bridges. Universal Nat inequalities after
positive-denominator clearing in §§3,5. This does not formalize spectral/log
analysis or the complete matrix theorem. -/
namespace ErdosGlobal135

theorem cubic_gap (n s r : Nat) (hn : 8 ≤ n) (hs : 2 ≤ s) (hr : 8 ≤ r) :
    6*n + 12 < (9*n-36)*s + 3*r := by
  have h := Nat.mul_le_mul_left (9*n-36) hs
  omega

theorem general_tail_gap (n : Nat) (hn : 100 ≤ n) :
    50*n < (n-2)*(n-5) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  have h2 : 100+k-2 = 98+k := by omega
  have h5 : 100+k-5 = 95+k := by omega
  rw [h2, h5]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem two_tree_tail_gap (n : Nat) (hn : 100 ≤ n) :
    140*n < 2*(n-4)*(n-5) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  have h4 : 100+k-4 = 96+k := by omega
  have h5 : 100+k-5 = 95+k := by omega
  rw [h4, h5]
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega

theorem two_tree_fourth_gap (n : Nat) (hn : 100 ≤ n) : 480 < 36*n := by
  omega

theorem support_cancellation_gap (n : Nat) (hn : 5 ≤ n) :
    2*n < (n-1)*(n-1) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  have h1 : 5+k-1 = 4+k := by omega
  rw [h1]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem fischer_gap (n : Nat) (hn : 18 ≤ n) :
    0 < (n-2)*(n-5)*n - 2*(n-2)*(n-5) - n*(n-5) - 10*n*(n-2) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  have h2 : 18+k-2 = 16+k := by omega
  have h5 : 18+k-5 = 13+k := by omega
  rw [h2, h5]
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega

#print axioms cubic_gap
#print axioms general_tail_gap
#print axioms two_tree_tail_gap
#print axioms two_tree_fourth_gap
#print axioms support_cancellation_gap
#print axioms fischer_gap
end ErdosGlobal135
