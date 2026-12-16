import Std

/- Exact denominator-cleared potential comparisons. `a/b` is the
excluded alphabet fraction; `r` is the (possibly penalized) arity. -/

theorem half_drift_scaled (a b r : Nat) (hr : 1 <= r)
    (h : 2 * r * a <= b) :
    2 * (r - 1) * b + (b - a) <= 2 * r * (b - a) := by
  have hab : a <= b := by
    have h1 : a <= r * a := by
      simpa using Nat.mul_le_mul_right a hr
    have h2 : r * a <= 2 * r * a := by
      rw [Nat.mul_assoc]
      omega
    exact Nat.le_trans h1 (Nat.le_trans h2 h)
  have hb : b = (b - a) + a := by omega
  have h2 : r = (r - 1) + 1 := by omega
  rw [h2] at h
  have hh : 2 * (r - 1) * a + 2 * a <= b := by
    simpa [Nat.mul_add, Nat.add_mul, Nat.mul_assoc] using h
  calc
    2 * (r - 1) * b + (b - a)
      = 2 * (r - 1) * (b - a) + 2 * (r - 1) * a + (b - a) := by
        conv => lhs; rw [hb]
        -- Rewrite only the occurrence outside subtraction by arithmetic.
        simp only [Nat.mul_add]
        omega
    _ <= 2 * (r - 1) * (b - a) + 2 * (b - a) := by omega
    _ = 2 * r * (b - a) := by
      rw [h2]
      simp [Nat.mul_add, Nat.add_mul]

#print axioms half_drift_scaled
