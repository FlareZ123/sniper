import Std

namespace GraphicRootReserve82

-- Uniform 2k-coordinate sign orbit and uniformly sampled k-subset.
-- The factors 1/2, (k-1)/(2(2k-1)), (k-2)/(4(2k-1))
-- are the one-, two-, three-coordinate inclusion probabilities.
theorem sign_pure (k : Rat) :
    15*k-(8-k) = 8*(2*k-1) := by grind

theorem sign_pair (k : Rat) :
    7*k-(8-k) = 8*(k-1) := by grind

theorem sign_triple (k : Rat) :
    3*k-(8-k) = 4*(k-2) := by grind

theorem sign_budget (k : Rat) :
    2*k*(15*k+15*(8-k)) = 16*15*k := by grind

-- Weighted differences: after centering, the first moment vanishes.
theorem centered_fourth (m0 m1 m2 m3 m4 : Rat) :
    (2*m0*m4-8*m1*m3+6*m2*m2)/2 =
      m0*m4-4*m1*m3+3*m2*m2 := by grind

-- The determinant condition from the three mixed radial coefficients.
theorem radial_determinant (r k : Rat) :
    15*(r+1)*k*(1+k)-(r-1)*(1+3*k)^2 =
      6*(r+4)*k^2+3*(3*r+7)*k-(r-1) := by grind

theorem radial_dimension_seven (k : Rat) :
    6*((7:Rat)+4)*k^2+3*(3*(7:Rat)+7)*k-((7:Rat)-1) =
      6*(11*k^2+14*k-1) := by grind

theorem radial_leftover (m k : Rat) :
    15*(1+k)*(m+4)-m*(1+3*k) =
      m*(14+12*k)+60*(1+k) := by grind

theorem radial_perfect_square (r t : Rat) :
    (r+8)^2*t^2-6*(r+8)*t+9 = ((r+8)*t-3)^2 := by grind

-- Integer lower bound 7+2 sqrt(15) > 14 gives a clean rational perturbation
-- condition sum_e delta_e <= 21/2 times the uniform baseline.
theorem rational_margin : (7:Nat)^2 < 4*15 := by decide

#print axioms sign_pure
#print axioms sign_pair
#print axioms sign_triple
#print axioms sign_budget
#print axioms centered_fourth
#print axioms radial_determinant
#print axioms radial_dimension_seven
#print axioms radial_leftover
#print axioms radial_perfect_square
#print axioms rational_margin

end GraphicRootReserve82
