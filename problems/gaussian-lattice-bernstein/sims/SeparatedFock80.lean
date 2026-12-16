import Std

namespace SeparatedFock80

-- Multiplying Young's/completing-the-square bound by 4*a removes divisions.
-- The sum of squares is exactly the slack in the bound.
theorem global_completion_identity (a h u t : Int) :
    28*a*a*u*u + 2*t*t -
      4*a*(-3*a*h*h + 6*a*h*u + a*u*u + t*(h+u)) =
    (2*a*h-t)^2 + (2*a*u-t)^2 + 2*(2*a*h-3*a*u)^2 + 2*a*a*u*u := by
  grind

theorem global_completion_bound (a h u t : Int) :
    4*a*(-3*a*h*h + 6*a*h*u + a*u*u + t*(h+u)) <=
      28*a*a*u*u + 2*t*t := by
  have h1 : 0 <= (2*a*h-t)^2 := Int.sq_nonneg _
  have h2 : 0 <= (2*a*u-t)^2 := Int.sq_nonneg _
  have h3 : 0 <= (2*a*h-3*a*u)^2 := Int.sq_nonneg _
  have h4 : 0 <= (a*u)^2 := Int.sq_nonneg _
  have hid := global_completion_identity a h u t
  grind

theorem allocation_lower (B T Tj A : Nat) :
    A*T <= A*(T+B*Tj) := by
  exact Nat.mul_le_mul_left A (Nat.le_add_right T (B*Tj))

theorem allocation_ratio (B T Tj A : Nat) :
    A*B*Tj <= A*(T+B*Tj) := by
  rw [Nat.mul_assoc]
  exact Nat.mul_le_mul_left A (Nat.le_add_left (B*Tj) T)

-- A cutoff R >= 1, sqrt(B), and the sum of inverse separations
-- implies the two-dimensional local packing estimate B+R^2 T^2 <= 2 R^4.
theorem planar_packing_bound (B R T : Nat) (hR : 1 <= R)
    (hB : B <= R^2) (hT : T <= R) : B + R^2 * T^2 <= 2 * R^4 := by
  have hRT : R^2 * T^2 <= R^2 * R^2 :=
    Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hT _)
  have hRp : R^2 <= R^4 := by
    have hR2 : 1 <= R^2 := Nat.one_le_pow _ _ hR
    calc
      R^2 = R^2 * 1 := by simp
      _ <= R^2 * R^2 := Nat.mul_le_mul_left _ hR2
      _ = R^4 := by grind
  have hEq : R^2 * R^2 = R^4 := by grind
  omega

#print axioms global_completion_identity
#print axioms global_completion_bound
#print axioms allocation_lower
#print axioms allocation_ratio
#print axioms planar_packing_bound

end SeparatedFock80
