import Lean

/-- The incidence estimate, with all fractions cleared. -/
theorem incidence_gap (N m l h n nh : Nat)
    (partition : N = m + l + h + n)
    (high : 9 * (h + nh) <= N)
    (edges : 4 * m <= 9 * n + 18 * nh) :
    39 * (3 * m + l + 9 * h) <= 111 * N := by
  omega

/-- The weighted sum is strictly below the former critical envelope. -/
theorem incidence_strict (N m l h n nh : Nat) (positive : 0 < N)
    (partition : N = m + l + h + n)
    (high : 9 * (h + nh) <= N)
    (edges : 4 * m <= 9 * n + 18 * nh) :
    3 * m + l + 9 * h < 3 * N := by
  have hgap := incidence_gap N m l h n nh partition high edges
  omega

/-- The automorphism projection bound, with m = s + 3. -/
theorem odd_projection_exponent (s : Nat) :
    s * s + 2 * (s + 3) - 1 <= (s + 2) * (s + 2) + 1 := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm s 2]
  omega

#print axioms incidence_gap
#print axioms incidence_strict
#print axioms odd_projection_exponent
