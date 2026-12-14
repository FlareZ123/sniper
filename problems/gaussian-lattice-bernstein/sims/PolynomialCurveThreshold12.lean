import Std

namespace PolynomialCurveThreshold12

/-- Rational constant used to dominate the Hilbert-valued interpolation remainder. -/
theorem interpolation_ratio_strict : 3 * 3^16 * 1000 < 5^16 := by
  decide

/-- Exact denominator scaling for n = 16 H^2 and the degree-m monomial curve. -/
theorem lattice_scale_identity (H m : Nat) :
    16^m * (16 * H^2)^m = 16^(2*m) * H^(2*m) := by
  calc
    16^m * (16 * H^2)^m = 16^m * (16^m * (H^2)^m) := by rw [Nat.mul_pow]
    _ = (16^m * 16^m) * (H^2)^m := by rw [Nat.mul_assoc]
    _ = 16^(m + m) * (H^2)^m := by rw [← Nat.pow_add]
    _ = 16^(m + m) * H^(2*m) := by rw [← Nat.pow_mul]
    _ = 16^(2*m) * H^(2*m) := by rw [Nat.two_mul]

end PolynomialCurveThreshold12
