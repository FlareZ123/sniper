import Std

namespace ThinFlow98

-- Algebraic crossing-count identity behind the signed path-area inequality.
theorem crossing_count_balance (pplus pminus rplus rminus : Int)
    (h : pplus - pminus = rplus - rminus) :
    pplus + rminus = pminus + rplus := by omega

theorem crossing_count_sigma (pplus pminus rminus sigma : Int)
    (h : pplus - pminus = sigma) :
    pplus + rminus = sigma + pminus + rminus := by omega

theorem crossing_count_upper (pplus pminus rminus sigma : Int)
    (h : pplus - pminus = sigma) (hs : sigma <= 1) :
    pplus + rminus <= 1 + pminus + rminus := by omega

-- The exact rational consequences of the improved width-one lower bound.
theorem width_21_20 :
    (787/2000 : Rat) / (1 + 2*((21/20 : Rat)-1)*(2-21/20)/(21/20)^2)
       = 347067/958000 := by grind

theorem width_261_250 :
    (787/2000 : Rat) / (1 + 2*((261/250 : Rat)-1)*(2-261/250)/(261/250)^2)
       = 53611227/146758000 := by grind

theorem width_261_250_excludes : (53611227/146758000 : Rat) > 73/200 := by grind

-- The bound 2rM per edge follows from 0<=average ordinate<=M and
-- |delta x|<=2r. This is the scalar rational part, not continuum geometry.
theorem edge_change (d y r M : Rat)
    (hd : -2*r <= d) (hd' : d <= 2*r) (hy : 0 <= y) (hy' : y <= M)
    (hr : 0 <= r) : -2*r*M <= d*y ∧ d*y <= 2*r*M := by
  have hp : 0 <= (2:Rat)*r := Rat.mul_nonneg (by grind) hr
  have h1 := Rat.mul_le_mul_of_nonneg_right hd hy
  have h2 := Rat.mul_le_mul_of_nonneg_right hd' hy
  have h3 := Rat.mul_le_mul_of_nonneg_left hy' hp
  have h4 := Rat.neg_le_neg h3
  constructor
  · have H : -(2*r*M) <= -(2*r*y) := h4
    grind [Rat.neg_mul]
  · exact Rat.le_trans h2 h3

end ThinFlow98

#print axioms ThinFlow98.crossing_count_balance
#print axioms ThinFlow98.crossing_count_sigma
#print axioms ThinFlow98.crossing_count_upper
#print axioms ThinFlow98.width_21_20
#print axioms ThinFlow98.width_261_250
#print axioms ThinFlow98.width_261_250_excludes
#print axioms ThinFlow98.edge_change
