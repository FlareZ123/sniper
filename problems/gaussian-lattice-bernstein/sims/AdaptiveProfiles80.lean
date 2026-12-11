import Std
namespace AdaptiveProfiles80

theorem cell_cost (h r q : Nat) (heq : r*q = h) : q*r = h := by
  rw [Nat.mul_comm q r, heq]

theorem tail_exponent (d B M k j : Nat) (hj : j <= M)
    (hB : 2*M+k <= d*B) : 2*j+k <= d*B := by omega

theorem small_cell_exponent (d B M j : Nat) (hj : j <= M)
    (hB : M <= d*B) : j <= d*B := Nat.le_trans hj hB

theorem tail_count (m v l t : Nat) (hl : 1 <= l)
    (hm : t <= m) (hv : t <= v) : t <= l * min m v := by
  have ht : t <= min m v := Nat.le_min.mpr ⟨hm,hv⟩
  have hmul : min m v <= l * min m v := by
    calc
      min m v = 1 * min m v := by simp
      _ <= l * min m v := Nat.mul_le_mul_right _ hl
  exact Nat.le_trans ht hmul

#print axioms cell_cost
#print axioms tail_exponent
#print axioms small_cell_exponent
#print axioms tail_count
end AdaptiveProfiles80
