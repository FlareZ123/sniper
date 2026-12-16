import Std

namespace PrimeLandscape61

/-- For a positive discrepancy, removing an item strictly increases energy iff
    its weight is greater than twice the discrepancy. -/
theorem remove_iff (d a : Int) (hd : 0 < d) (ha : 0 < a) :
    d.natAbs < (d - a).natAbs ↔ 2 * d < a := by
  omega

theorem add_increases (d a : Int) (hd : 0 ≤ d) (ha : 0 < a) :
    d.natAbs < (d + a).natAbs := by
  omega

theorem add_negative_iff (d a : Int) (hd : d < 0) (ha : 0 < a) :
    d.natAbs < (d + a).natAbs ↔ -2 * d < a := by
  omega

theorem remove_decreases_negative (d a : Int) (hd : d ≤ 0) (ha : 0 < a) :
    d.natAbs < (d - a).natAbs := by
  omega

/-- Integer d such that p <= 2d < q forms exactly the gap interval
    [(p+1)/2,(q-1)/2] when p,q are odd. -/
theorem gap_interval (p q d : Nat) (hp : p % 2 = 1) (hq : q % 2 = 1) :
    p ≤ 2*d ∧ 2*d < q ↔ (p+1)/2 ≤ d ∧ d ≤ (q-1)/2 := by
  omega

theorem gap_card (p q : Nat) (hp : p % 2 = 1) (hq : q % 2 = 1)
    (h : p < q) : (q-1)/2 + 1 - (p+1)/2 = (q-p)/2 := by
  omega

#print axioms remove_iff
#print axioms add_increases
#print axioms add_negative_iff
#print axioms remove_decreases_negative
#print axioms gap_interval
#print axioms gap_card

end PrimeLandscape61
