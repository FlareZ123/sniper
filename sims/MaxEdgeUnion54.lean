import Std

namespace MaxEdgeUnion54

/-- Coarea plus edge-connectivity gives lambda <= alpha; the endpoint
    product bound gives alpha <= floor((d+delta)/2). -/
theorem endpoint_gap_bound (d lambda alpha delta : Nat)
    (hLower : lambda <= alpha)
    (hUpper : alpha <= (d + delta) / 2) :
    2 * lambda <= d + delta := by
  omega

/-- At maximal edge-connectivity, the scalar bounds force saturation. -/
theorem maximal_connectivity_saturates (d alpha delta : Nat)
    (hLower : d <= alpha)
    (hUpper : alpha <= (d + delta) / 2)
    (hDelta : delta <= d) :
    alpha = d /\ delta = d := by
  omega

/-- A degree gap equal to the full d-regular degree range pins the endpoints. -/
theorem endpoint_degrees_extreme (d bu bv : Nat)
    (hBu : bu <= d) (hBv : bv <= d)
    (hGap : bu - bv = d) :
    bu = d /\ bv = 0 := by
  omega

/-- If the exceptional count is d and the reverse count is zero, the
    exceptional entry itself has magnitude d. -/
theorem exceptional_entry_magnitude (d p q : Nat)
    (hp : p = d) (hq : q = 0) :
    p - q = d := by
  omega

/-- The general endpoint-gap inequality obtained by combining the
    coarea lower bound with the endpoint product upper bound. -/
theorem endpoint_gap_bound_exact (d lambda delta : Nat)
    (hCoarea : lambda <= (d + delta) / 2) :
    2 * lambda <= d + delta := by
  omega

/-- If the two extreme cuts and all intermediate cuts give the coarea
    lower bound for lambda >= d-1, integrality forces alpha >= d. -/
theorem near_max_connectivity_lower (d alpha delta : Nat)
    (hD : 1 <= d) (hDelta : 2 <= delta)
    (hCoarea : (d - 1) * delta + 2 <= alpha * delta) :
    d <= alpha := by
  by_contra h
  have hAlpha : alpha <= d - 1 := by omega
  have hMul := Nat.mul_le_mul_right delta hAlpha
  omega

/-- Cubic delta=2 is incompatible with the endpoint product bound. -/
theorem cubic_delta_two_impossible (alpha : Nat)
    (hCoarea : 6 <= 2 * alpha)
    (hUpper : alpha <= 2) : False := by
  omega

/-- Cubic delta=3 saturates the endpoint product bound. -/
theorem cubic_delta_three_saturates (alpha : Nat)
    (hCoarea : 7 <= 3 * alpha)
    (hUpper : alpha <= 3) : alpha = 3 := by
  omega

#print axioms endpoint_gap_bound
#print axioms maximal_connectivity_saturates
#print axioms endpoint_degrees_extreme
#print axioms exceptional_entry_magnitude
#print axioms endpoint_gap_bound_exact
#print axioms near_max_connectivity_lower
#print axioms cubic_delta_two_impossible
#print axioms cubic_delta_three_saturates

end MaxEdgeUnion54
