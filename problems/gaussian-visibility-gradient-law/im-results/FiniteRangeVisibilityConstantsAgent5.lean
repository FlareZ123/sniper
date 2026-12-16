import Lean

/-!
Exact arithmetic certificates for the one-dimensional compact-kernel
specialization in finite-range-isotropic-visibility-agent5.md.
The polynomial antiderivatives reduce the three integrals to the displayed
integer numerators; Lean checks the resulting rational identities exactly.
-/

/-- Half-integral numerator for ∫_{-1}^1 (1-x^2)^6 dx with denominator 45045. -/
theorem phi3_covariance_zero_numerator :
    45045 + 3 * 45045 + 15 * (45045 / 9) + 45045 / 13
      - (2 * 45045 + 20 * (45045 / 7) + 6 * (45045 / 11)) = 15360 := by
  decide

theorem phi3_covariance_zero_fraction :
    2 * 15360 * 3003 = 2048 * 45045 := by
  decide

/-- Numerator of ∫_{-1}^0 phi3(x+1) phi3(x) dx with denominator 8580. -/
theorem phi3_covariance_one_numerator :
    (2 * 8580 + 5 * 8580 + 3 * (8580 / 4) + 8580
      + 9 * (8580 / 11) + 8580 / 13)
      - (12 * (8580 / 5) + 3 * 8580 + 11 * (8580 / 3) + 8580 / 2) = 673 := by
  decide

/-- Numerator of ∫_{-1}^1 |phi3'(x)|^2 dx with denominator 3465. -/
theorem phi3_gradient_energy_numerator :
    (3465 / 3 + 6 * (3465 / 7) + 3465 / 11)
      - (4 * (3465 / 5) + 4 * (3465 / 9)) = 128 := by
  decide

theorem phi3_gradient_energy_fraction :
    72 * 128 * 385 = 1024 * 3465 := by
  decide

/-- The covariance difference is exactly 12083/20020. -/
theorem phi3_increment_variance_numerator :
    (2048 * 8580 - 673 * 3003) * 20020 = 12083 * 3003 * 8580 := by
  decide

/-- The squared correlation of the two increments is exactly 10240/36249. -/
theorem phi3_increment_correlation_squared :
    2048 * 20020 * 36249 = 10240 * 4 * 12083 * 3003 := by
  decide

theorem phi3_increment_correlation_lt_one : 10240 < 36249 := by
  decide
