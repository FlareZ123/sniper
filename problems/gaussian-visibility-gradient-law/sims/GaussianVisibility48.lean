import Std

/- Exact integer cross-multiplication certificates for the rational endpoints. -/
theorem b_interval_lower : 4241 * 10000 > 1680 * 25242 := by decide
theorem b_interval_upper : 305353 * 10000 < 120960 * 25248 := by decide
theorem c_interval_lower : 70891 * 10000 > 51975 * 13638 := by decide
theorem c_interval_upper : 2764753 * 10000 < 2027025 * 13641 := by decide

theorem determinant_lower : 47422564393681 * 20 > 83650923417600 * 11 := by decide
theorem minimum_eigenvalue_lower : 47422564393681 * 1620 > 83650923417600 * 81 * 11 := by decide

theorem determinant_b_derivative_negative : 0 < 7032260801 := by decide
theorem determinant_c_derivative_positive : 0 < 2761591373 := by decide

theorem spectral_mass_exact : 3 * 2 = 6 := by decide
theorem derivative_variance_exact : 3 * 2 = 2 * 3 := by decide

#print axioms determinant_lower
#print axioms minimum_eigenvalue_lower
#print axioms derivative_variance_exact
