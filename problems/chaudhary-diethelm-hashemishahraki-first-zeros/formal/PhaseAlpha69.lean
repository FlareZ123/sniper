import Std.Tactic

namespace PhaseAlpha69
-- Scalar majorants in the fixed-beta derivative estimate.
theorem geometricMargin : -(9/2 : Rat) + 3*(4/9+2/3) = -(7/6) := by decide +kernel

theorem derivativeMargin : (2/3 : Rat) - (3/4)*(7/6) = -(5/24) := by decide +kernel

theorem strictMargin : -(5/24 : Rat) < 0 := by decide +kernel

theorem alphaDerivativeBound (q r : Rat) (hq : 3/4 ≤ q) (hr : r ≤ -(7/6)) :
    2/3 + q*r ≤ -(5/24) := by
  have hq0 : 0 ≤ q := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hr hq0
  have h2 := Rat.mul_le_mul_of_nonneg_right hq (by decide +kernel : (0 : Rat) ≤ 7/6)
  grind

-- Algebra for the uniform Lambert approximation error once the
-- analytic derivative lower bound and residual bound are established.
theorem residualToRelative (T L eta E R C c : Rat)
    (_hT : 0 < T) (hL : 0 ≤ L) (_heta : 0 ≤ eta) (_hE : 0 ≤ E)
    (hC : 0 ≤ C) (hc : 0 < c)
    (hlower : c*eta*L ≤ E*T)
    (hres : R*T*T ≤ C*eta*L*L) :
    c*R*T*T ≤ C*E*T*L := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hres (by grind : 0 ≤ c)
  have hCL : 0 ≤ C*L := Rat.mul_nonneg hC hL
  have h2 := Rat.mul_le_mul_of_nonneg_left hlower hCL
  grind

#print axioms geometricMargin
#print axioms derivativeMargin
#print axioms strictMargin
#print axioms alphaDerivativeBound
#print axioms residualToRelative
end PhaseAlpha69
