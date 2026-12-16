import Std
/-! Scalar certificate for the two-layer Bessel moment theorem. The
    analytic hypergeometric, Bessel, gamma and contour arguments are in prose. -/
namespace TwoLayerBessel51
-- The upper large-node bound is 59/28, strictly below (3/4)*sqrt(8).
theorem large_node_margin : (2 : Nat)*59^2 < 9*28^2 := by decide
-- The second-node one-sided bound 187/140 is less than 3/2.
theorem second_node_margin : (2 : Nat)*187 < 3*140 := by decide
-- For x>=2 the Bessel potential <=17/16; pi>157/50 implies gap>3.
theorem spacing_margin : (16 : Nat)*157^2 > 9*17*50^2 := by decide
-- 2/pi > (3/4)^2 from pi<22/7.
theorem bessel_amplitude_margin : (7 : Nat)*16 > 9*11 := by decide
-- J0>=-3/5 follows from its negative lobe bound 1/sqrt(pi), pi>3.
theorem negative_lobe_margin : (3 : Nat)*9 > 25 := by decide
-- e^2>7 from first six Taylor terms: 15+30+30+20+10+4 > 7*15.
theorem exponential_margin : (15 : Nat)+30+30+20+10+4 > 7*15 := by decide
-- The Newton diagram midpoint of (5/2,4),(4,5/2) is (13/4,13/4).
theorem newton_midpoint : (2 : Nat)*13 = 2*5+4*4 := by decide
-- Finite double resolvent partial fraction identity after clearing denominators.
theorem double_resolvent (b c q : Rat) :
    -(b-q)*(c-b)+(b-q)*(c-q)=(b-q)*(b-q) ∧
    -(c-q)*(c-b)-(b-q)*(c-q)=-(c-q)*(c-q) := by
  constructor <;> grind
-- Shifted basis monotonicity factor 1-nu/b, cleared denominators.
theorem shifted_factor (b c nu : Rat) (hbc : b ≤ c) (hn : 0 ≤ nu) :
    (b-nu)*c ≤ (c-nu)*b := by
  have hh : 0 ≤ c-b := by grind
  have h := Rat.mul_nonneg hn hh
  have he : (c-nu)*b-(b-nu)*c=nu*(c-b) := by grind
  grind
-- nu>=1/2, beta>=nu+1 is inside the numerator-2 Newton diagram.
theorem shifted_newton (b nu : Rat) (hn : 1/2 ≤ nu) (hb : nu+1 ≤ b) :
    5/2 ≤ b+2 ∧ 5/2 ≤ b-nu+2 ∧ 13/2 ≤ 2*b-nu+4 := by
  constructor
  · grind
  · constructor <;> grind
#print axioms large_node_margin
#print axioms second_node_margin
#print axioms spacing_margin
#print axioms bessel_amplitude_margin
#print axioms negative_lobe_margin
#print axioms exponential_margin
#print axioms newton_midpoint
#print axioms double_resolvent
#print axioms shifted_factor
#print axioms shifted_newton
end TwoLayerBessel51
