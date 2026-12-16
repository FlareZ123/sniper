import Std
set_option maxHeartbeats 0
namespace TerminalHeavyActualCost64

-- Homogenized scalar certificate for alpha=5/18 (coefficient 9/16).
theorem scalar_identity (x y : Int) :
    (1974456*x-321868*y)^2 + 3317782976*y^2 =
      3948912*(987228*x^2-321868*x*y+27075*y^2) := by grind

theorem scalar_positive (x y : Int) (hy : y > 0) :
    987228*x^2-321868*x*y+27075*y^2 > 0 := by
  have hs : 0 <= (1974456*x-321868*y)^2 := Int.sq_nonneg _
  have hy2 : 0 < y^2 := by
    rw [Int.pow_succ, Int.pow_one]
    exact Int.mul_pos hy hy
  have h := scalar_identity x y
  omega

-- Rational endpoints used for the two affine score coefficients.
theorem endpoint_lower : 4*(8650:Int)^2 <= 3*10000^2 := by decide
theorem endpoint_upper : 3*(10000:Int)^2 <= 4*8677^2 := by decide

#print axioms scalar_identity
#print axioms scalar_positive
#print axioms endpoint_lower
#print axioms endpoint_upper
end TerminalHeavyActualCost64
