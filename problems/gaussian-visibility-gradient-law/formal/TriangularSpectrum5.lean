import Lean

/-!
Exact integer cross-multiplication certificates for the elementary moments
of the normalized triangular spectral density (1 - |u|) on [-1,1].
-/

theorem triangular_spectral_mass_crossmult :
    2 * (2 - 1) = 2 := by decide

theorem triangular_second_moment_crossmult :
    2 * (4 - 3) * 6 = 3 * 4 := by decide

theorem triangular_fourth_moment_crossmult :
    2 * (6 - 5) * 15 = 5 * 6 := by decide

theorem triangular_unit_derivative_variance_crossmult :
    6 * 2 * (4 - 3) = 3 * 4 := by decide

theorem triangular_covariance_quadratic_crossmult :
    6 * 2 * (4 - 3) = 3 * 4 := by decide

theorem triangular_covariance_quartic_crossmult :
    6 * 6 * 2 * (6 - 5) * 10 = 24 * 5 * 6 := by decide


theorem period_two_lower_margin :
    2 * (-2 : Int) + 1 = -3 := by decide

theorem period_two_upper_margin :
    2 * (2 : Nat) - 1 = 3 := by decide

theorem period_two_blocked_density_crossmult :
    3 * 4 = 3 * 2 * 2 := by decide
