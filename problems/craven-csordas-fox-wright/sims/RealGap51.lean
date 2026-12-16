import Std
/-! Scalar arithmetic behind the noninteger-gap Mittag-Leffler comparison.
The complex analysis, gamma kernel and Hankel contour are proved in prose. -/
namespace RealGap51

theorem lower_identity (a k : Rat) :
    3*a*k-(a+k-1) = (a-1/4)*(3*k-1)+(3-k)/4 := by grind

theorem lower_amplitude (a k : Rat) (ha : 1/4 ≤ a) (hk : 2 ≤ k) (hk3 : k ≤ 3) :
    a+k-1 ≤ 3*a*k := by
  have hp : 0 ≤ a-1/4 := by grind
  have hq : 0 ≤ 3*k-1 := by grind
  have hr := Rat.mul_nonneg hp hq
  have hd := lower_identity a k
  grind

theorem upper_identity (a k : Rat) :
    k*(a+k-1)-a*k=k*(k-1) := by grind

theorem e_lower : (1:Nat)*24+24+12+4+1>8*8 := by decide

theorem sqrt_three_margin : (9:Nat)^2*3 < 16^2 := by decide

theorem lower_at_quarter : (3:Nat)*1*4 = 4+4*3-4 := by decide

#print axioms lower_identity
#print axioms lower_amplitude
#print axioms upper_identity
#print axioms e_lower
#print axioms sqrt_three_margin
#print axioms lower_at_quarter
end RealGap51
