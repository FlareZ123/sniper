import Std

namespace BoundaryLower37

-- Algebra for the Jacobsthal lower bound. If c = Re z and d = |z|^2,
-- this is the difference |1-lambda*z|^2 - lambda^2 |1-z|^2.
theorem lower_identity (lam c d : Int) :
  (1-2*lam*c+lam^2*d)-lam^2*(1-2*c+d) =
    (1-lam)*(1+lam-2*lam*c) := by grind

-- Exact homogeneous rational variant, without any real-analysis library.
theorem scaled_lower (a b c d e : Int)
  (_hb : 0 < b) (ha : 0 <= a) (hab : a <= b)
  (hd : 0 < d) (hc : c <= d) :
  b^2*d-2*a*b*c+a^2*e-a^2*(d-2*c+e) >= 0 := by
  have hid : b^2*d-2*a*b*c+a^2*e-a^2*(d-2*c+e) =
      (b-a)*((b-a)*d+2*a*(d-c)) := by grind
  rw [hid]
  apply Int.mul_nonneg (by omega)
  apply Int.add_nonneg
  · exact Int.mul_nonneg (by omega) (by omega)
  · exact Int.mul_nonneg (by omega) (by omega)

-- A second exact identity verifies the lower bound used in the
-- critical inward-perturbation argument (plus sign).
theorem plus_identity (lam c d : Int) :
  (1+2*lam*c+lam^2*d)-lam^2*(1+2*c+d) =
    (1-lam)*(1+lam+2*lam*c) := by grind

-- For 0 <= r <= 1 and -1 <= c <= 1, the inequality
-- 4|1-r z|^2 >= |1-z|^2 (unit z, Re z = c) is rationally homogeneous.
-- Here r=a/b, c=c/d. Split at r=1/4 to avoid nonlinear solvers.
theorem radial_bound (a b c d : Int)
  (ha : 0 <= a) (hab : a <= b) (hb : 0 < b)
  (hd : 0 < d) (hc : -d <= c) (hcd : c <= d) :
  4*(b^2*d-2*a*b*c+a^2*d) >= b^2*(2*d-2*c) := by
  have h : b^2*(2*d-2*c) <= 4*(b^2*d-2*a*b*c+a^2*d) := by
    by_cases h4 : b <= 4*a
    · have hEq : 4*(b^2*d-2*a*b*c+a^2*d)-b^2*(2*d-2*c) =
        4*(b-a)^2*d+2*b*(4*a-b)*(d-c) := by grind
      have hh : 0 <= 4*(b-a)^2*d+2*b*(4*a-b)*(d-c) := by
        apply Int.add_nonneg
        · have hs : 0 <= (b-a)^2 := by
            have he : (b-a)^2 = (b-a)*(b-a) := by grind
            rw [he]
            exact Int.mul_nonneg (by omega) (by omega)
          exact Int.mul_nonneg (Int.mul_nonneg (by omega) hs) (by omega)
        · exact Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
      omega
    · have hEq : 4*(b^2*d-2*a*b*c+a^2*d)-b^2*(2*d-2*c) =
        4*a*(2*b+a)*d+2*b*(b-4*a)*(d+c) := by grind
      have hh : 0 <= 4*a*(2*b+a)*d+2*b*(b-4*a)*(d+c) := by
        apply Int.add_nonneg
        · exact Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
        · exact Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
      omega
  exact h

#print axioms lower_identity
#print axioms scaled_lower
#print axioms plus_identity
#print axioms radial_bound

end BoundaryLower37
