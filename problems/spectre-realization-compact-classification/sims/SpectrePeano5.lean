import Std

namespace SpectrePeano5

/-- The gap gadget in [-3q,3q], with both gaps open. -/
def gadget (q u v x : Int) : Prop :=
  (-3*q <= x ∧ x <= -v) ∨ (-u <= x ∧ x <= u) ∨ (v <= x ∧ x <= 3*q)

/-- All allowed shifts have a neighbor, including boundary values. -/
theorem gadget_central (q u v s x : Int)
    (hq : 0 <= q) (hu : 0 <= u) (huv : u <= v) (hv : v <= q)
    (hs : 0 <= s) (hsq : s <= q) (hallow : s <= u ∨ v <= s)
    (hx : gadget q u v x) : gadget q u v (x+s) ∨ gadget q u v (x-s) := by
  unfold gadget at *
  omega

/-- A forbidden positive shift fails at zero. -/
theorem gadget_gap (q u v s : Int) (hu : 0 <= u) (hus : u < s) (hsv : s < v) :
    gadget q u v 0 ∧ ¬ gadget q u v s ∧ ¬ gadget q u v (-s) := by
  unfold gadget
  omega

/-- The gadget grows monotonically as the gap shrinks. -/
theorem gadget_nested (q u v u' v' x : Int)
    (hu : u <= u') (hv : v' <= v) (hx : gadget q u v x) :
    gadget q u' v' x := by
  unfold gadget at *
  omega

/-- Closing the gap recovers the full interval. -/
theorem gadget_closed (q m x : Int) (hm : 0 <= m) (hmq : m <= q) :
    gadget q m m x ↔ -3*q <= x ∧ x <= 3*q := by
  unfold gadget
  omega

/-- The full interval of generator coefficients preserves small shifts. -/
theorem interval_central (q s x : Int) (hq : 0 <= q) (hs : 0 <= s)
    (hsq : s <= q) (hx : -q <= x ∧ x <= q) :
    (-q <= x+s ∧ x+s <= q) ∨ (-q <= x-s ∧ x-s <= q) := by omega

/-- A smaller marker support cannot repair a witness at larger support. -/
theorem support_gap (p c k : Int) (hp : 0 < p) (hc : c = 3*p) (hk : k <= p) : k < c := by omega

#print axioms gadget_central
#print axioms gadget_gap
#print axioms gadget_nested
#print axioms gadget_closed
#print axioms interval_central
#print axioms support_gap

end SpectrePeano5
