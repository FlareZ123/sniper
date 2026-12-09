import Std

namespace Agent12

/-- Integer rounding gives a lattice frequency not smaller than half the target. -/
theorem floor_mul_bounds (a b : Nat) (hb : 0 < b) (h : 2 * b ≤ a) :
    b * (a / b) ≤ a ∧ a ≤ 2 * (b * (a / b)) := by
  have hm := Nat.mod_lt a hb
  have hd := Nat.mod_add_div a b
  have hp : b ≤ b * (a / b) := by
    have hq : 0 < a / b := Nat.div_pos (by omega) hb
    exact Nat.le_mul_of_pos_right b hq
  omega

/-- On the interval [u/2,u], the quadratic exponent is at most -u²/2.
The multiplication-cleared statement works over integers. -/
theorem rounded_quadratic (u v : Int) (hv : 0 ≤ v) (hvu : v ≤ u)
    (huv : u ≤ 2*v) : 2*v*v + u*u ≤ 4*u*v := by
  have hu : 0 ≤ u := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hvu hv
  have h2 := Int.mul_le_mul_of_nonneg_left huv hu
  calc
    2*v*v + u*u = 2*(v*v) + u*u := by rw [Int.mul_assoc]
    _ ≤ 4*u*v := by
      rw [Int.mul_comm v u] at h1
      rw [← Int.mul_assoc u 2 v, Int.mul_comm u 2, Int.mul_assoc 2 u v] at h2
      rw [Int.mul_assoc 4 u v]
      omega

/-- The phase difference between two lattice nodes is an integer multiple
of the fundamental phase, regardless of the shift. -/
theorem phase_difference (m n k shift : Int) :
    k*(m-shift) - k*(n-shift) = k*(m-n) := by
  simp [Int.mul_sub]
  omega

#print axioms floor_mul_bounds
#print axioms rounded_quadratic
#print axioms phase_difference
end Agent12
