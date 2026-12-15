import Std
set_option exponentiation.threshold 1024
namespace GrowingOrder104

theorem derivative_ratio_step (p : Nat) :
    (2*p+2)*(2*p+1) <= (2*p+3)*(2*p+1) := by
  exact Nat.mul_le_mul_right _ (by omega)

theorem contraction_power (P r : Nat) (h : P^200 <= r) :
    P^80 * P^120 <= r := by
  rw [← Nat.pow_add]
  exact h

theorem defect_floor_power (P r n : Nat) (hp : 1 <= P)
    (h : P^200 <= r) (hn : r^2 <= n) :
    (P^41*r)^8 <= n^5 := by
  have hP : P^328 <= P^400 := Nat.pow_le_pow_right hp (by decide)
  have h2 : (P^200)^2 <= r^2 := Nat.pow_le_pow_left h 2
  rw [← Nat.pow_mul] at h2
  have h3 : P^328 <= r^2 := Nat.le_trans hP h2
  have h4 : (r^2)^5 <= n^5 := Nat.pow_le_pow_left hn 5
  calc
    (P^41*r)^8 = P^328*r^8 := by rw [Nat.mul_pow, ← Nat.pow_mul]
    _ <= r^2*r^8 := Nat.mul_le_mul_right _ h3
    _ = (r^2)^5 := by rw [← Nat.pow_add, ← Nat.pow_mul]
    _ <= n^5 := h4

theorem trim_power (P r : Nat) (h : P^200 <= r) : P^12 * P^188 <= r := by
  rw [← Nat.pow_add]
  exact h

theorem analytic_contraction_power (P r : Nat) (h : P^200 <= r) :
    P^26*P^174 <= r := by
  rw [← Nat.pow_add]
  exact h

#print axioms derivative_ratio_step
#print axioms contraction_power
#print axioms defect_floor_power
#print axioms trim_power
#print axioms analytic_contraction_power
end GrowingOrder104
