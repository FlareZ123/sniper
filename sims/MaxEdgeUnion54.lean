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

#print axioms endpoint_gap_bound
#print axioms maximal_connectivity_saturates
#print axioms endpoint_degrees_extreme
#print axioms exceptional_entry_magnitude

end MaxEdgeUnion54
