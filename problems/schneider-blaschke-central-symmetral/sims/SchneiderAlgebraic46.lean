import Std
namespace Algebraic46
theorem null_tangent_square (q0 cross qv t : Int) (h0 : q0 = 0) (hc : cross = 0) :
  q0 + 2*t*cross + t*t*qv = t*t*qv := by simp [h0,hc]
theorem double_zero (a b : Nat) (h : b <= 2*a) : b <= a+a := by omega
theorem mixed_loss (a b hB hC : Nat) (hb : 0 < b) (hc : 1 <= hC)
    (ht : 2 <= hB+hC) : 0 < hB*(a+b)+2*b*(hC-1) := by
  by_cases h : hB = 0
  · have h2 : 1 <= hC-1 := by omega
    have h3 := Nat.mul_pos (show 0 < 2*b by omega) (show 0 < hC-1 by omega)
    omega
  · have h2 := Nat.mul_pos (show 0 < hB by omega) (show 0 < a+b by omega)
    omega
theorem fractional_coeff (m j a b : Nat) (hm : 0 < m) (hb : 0 < b)
    (h : a < b) : 0 < m*b+j*a ∧ 0 < b-a := by
  exact ⟨by have hh := Nat.mul_pos hm hb; omega, by omega⟩
theorem degree_sum (xs : List Nat) (h : ∀ a ∈ xs, a <= 1) : xs.sum <= xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ xs, b <= 1 := by intro b hb; exact h b (by simp [hb])
    simp only [List.sum_cons, List.length_cons]
    have hh := ih ht
    omega
theorem kernel_line (Bxx Bxw Bww : Int) (h1 : Bxx=0) (h2 : Bxw=0) :
  Bxx-2*Bxw+Bww=Bww := by simp [h1,h2]
theorem null_pair (a b c : Int) (hr : a-c=0) (hi : 2*b=0) : a=c ∧ b=0 := by omega
#print axioms null_tangent_square
#print axioms double_zero
#print axioms mixed_loss
#print axioms fractional_coeff
#print axioms degree_sum
#print axioms kernel_line
#print axioms null_pair
end Algebraic46
