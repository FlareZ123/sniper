import Lean

/- A-shore edgewise polynomial after clearing D^2. -/
theorem twoPort_A_edge (p q c t D : Int) :
    (p * D - t * q)^2 + c * t^2 =
      p^2 * D^2 - 2 * D * t * (p * q) + (q^2 + c) * t^2 := by
  grind

/- B-shore ground-target correction: e is 1 only at the grounded second
   port, and c already counts both crossing incidences when ports coincide. -/
theorem twoPort_B_target (P L C e s t D : Int) :
    P * D^2 - 2 * D * (s + t) * L + C * (s + t)^2 +
        e * (D^2 - 2 * D * (s + t)) =
      (P + e) * D^2 - 2 * D * (s + t) * (L + e) +
        C * (s + t)^2 := by
  grind

theorem twoPort_B_coefficients (P L C e s t D : Int) :
    (P + e) * D^2 - 2 * D * (s + t) * (L + e) +
        C * (s + t)^2 =
      (P + e) * D^2 - 2 * D * (s * (L + e) + (L + e) * t) +
        C * s^2 + 2 * C * s * t + C * t^2 := by
  grind

theorem twoPort_quadratic_completion (D t x : Int) :
    D^2 * (D * x^2 - 2 * t * x) + D * t^2 =
      D * (D * x - t)^2 := by
  grind

theorem twoPort_quadratic_nonnegative (D t x : Int) (hD : 0 <= D) :
    0 <= D^2 * (D * x^2 - 2 * t * x) + D * t^2 := by
  rw [twoPort_quadratic_completion]
  exact Int.mul_nonneg hD (Int.sq_nonneg _)

theorem twoPort_denominator_lower (RA RB : Nat) :
    2 <= 2 + RA + RB := by
  omega

#print axioms twoPort_A_edge
#print axioms twoPort_B_target
#print axioms twoPort_B_coefficients
#print axioms twoPort_quadratic_completion
#print axioms twoPort_quadratic_nonnegative
#print axioms twoPort_denominator_lower
