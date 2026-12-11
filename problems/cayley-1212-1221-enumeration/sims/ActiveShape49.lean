import Std

namespace ActiveShape49

-- Use an arbitrary integral-domain-like ring via Rat for exact scalar identities.
-- The analytic ODE and concentration proof remains in the manuscript.

def tOf (y : Rat) : Rat := 3*y*y - 2*y*y*y
def xOf (y : Rat) : Rat := 6*y*y*(1-y)

theorem cumulative_loss (y : Rat) : 2*tOf y - xOf y = 2*y*y*y := by
  unfold tOf xOf
  -- Rat normalization by commutative-ring arithmetic.
  grind

theorem peak_time : tOf (2/3) = 20/27 := by grind [tOf, xOf]

theorem peak_height : xOf (2/3) = 8/9 := by grind [tOf, xOf]

theorem endpoints : tOf 0 = 0 ∧ tOf 1 = 1 ∧ xOf 0 = 0 ∧ xOf 1 = 0 := by grind [tOf, xOf]

theorem peak_factorization (y : Rat) :
    8/9 - xOf y = 6*(y-2/3)*(y-2/3)*(y+1/3) := by
  unfold xOf
  grind

#print axioms cumulative_loss
#print axioms peak_time
#print axioms peak_height
#print axioms endpoints
#print axioms peak_factorization

end ActiveShape49
