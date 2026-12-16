import Std

namespace StrictConnectivity70

-- Turan upper bound with one removed for an octahedral 2-cycle at equality.
def edgeCap (p : Nat) : Nat := p * p / 3 - (if p >= 6 then 1 else 0)

def sizeFiveChecks : Bool := [8,9].all fun d =>
  (List.range 18).all fun q =>
    if q >= 5 && 3 * (5+q) <= 7*(d-2) then
      2*(edgeCap 5+edgeCap q)+7*(d-2) < d*(5+q)
    else true

theorem size_five_closed : sizeFiveChecks = true := by decide

def largerChecks : Bool := [8,9].all fun d =>
  (List.range 18).all fun p => (List.range 18).all fun q =>
    if p >= 6 && p <= q && 3*(p+q) <= 7*(d-2)+4 &&
      d*(p+q) <= 2*(edgeCap p+edgeCap q)+7*(d-2)+4 then
      p == 6 && q == 2*d-7
    else true

theorem larger_residual_exact : largerChecks = true := by decide

-- In the two residual pairs, total edge capacity forces e(A)=s-2.
theorem residual_eight_edges (a : Int)
    (ha : a >= 4) (h : 8*(6+9) <= 2*(11+26)+9*6-2*a) : a = 4 := by omega
theorem residual_nine_edges (a : Int)
    (ha : a >= 5) (h : 9*(6+11) <= 2*(11+39)+9*7-2*a) : a = 5 := by omega

-- Positive beta forbids an internally universal vertex, so the small side
-- of size six has internal degree at most four and needs extra cut colors.
theorem residual_eight_capacity (m : Int) (hlo : m >= 3*(6+9)+6*(8-7))
    (hhi : m <= 9*6-2*4) : False := by omega
theorem residual_nine_capacity (m : Int) (hlo : m >= 3*(6+11)+6*(9-7))
    (hhi : m <= 9*7-2*5) : False := by omega

#print axioms size_five_closed
#print axioms larger_residual_exact
#print axioms residual_eight_edges
#print axioms residual_nine_edges
#print axioms residual_eight_capacity
#print axioms residual_nine_capacity
end StrictConnectivity70
