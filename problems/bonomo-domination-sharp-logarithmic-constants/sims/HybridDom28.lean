import Std

namespace HybridDom28

-- The hybrid integer row (k,t)=(3,2) is precisely double Italian
-- domination, not the weak k=3 predicate nor ordinary double Roman.
theorem double_italian_equiv (a b : Nat) :
    ((a = 0 -> 3 <= b) /\ (a = 1 -> 2 <= b)) <-> 6 <= 3*a+2*b := by
  omega

-- General row: k*self + t*neighbors >= k*t, 1 <= t <= k.
-- If scaled self is below t (uncapped deterministic row fails),
-- subtract at most k-t from the scaled mass lower bound.
theorem scaled_mass (k t a b lam : Rat)
    (ht : 0 < t) (htk : t <= k) (hlam : 0 <= lam)
    (row : k*t <= k*a+t*b) (hs : lam*a <= t) :
    k*lam-(k-t) <= lam*(a+b) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left row hlam
  have h2 := Rat.mul_nonneg (show 0 <= k-t by grind) (show 0 <= t-lam*a by grind)
  apply Rat.le_of_mul_le_mul_right (c:=t) _ ht
  grind

-- Failed hybrid row implies total (unweighted) rounded mass below k.
theorem failure_total (k t a b : Rat) (ht : 0 < t) (htk : t <= k)
    (ha : 0 <= a) (hf : k*a+t*b < k*t) : a+b < k := by
  have h1 := Rat.mul_nonneg (show 0 <= k-t by grind) ha
  have h2 : (a+b)*t < k*t := by grind
  exact Rat.lt_of_mul_lt_mul_right h2 (Rat.le_of_lt ht)

-- A row can be repaired either by t self units or k units of one
-- neighbor. Bound the minimum repair cost by the fractional row cost.
-- b is aggregate neighbor mass; cn is the cheapest neighbor unit cost.
theorem repair_charge (k t a b cs cn r : Rat)
    (hk : 0 < k) (ht : 0 < t) (ha : 0 <= a) (hb : 0 <= b) (hr : 0 <= r)
    (row : k*t <= k*a+t*b) (self : r <= t*cs) (nbr : r <= k*cn) :
    r <= cs*a+cn*b := by
  have h1 := Rat.mul_nonneg (show 0 <= t*cs-r by grind) (Rat.mul_nonneg (Rat.le_of_lt hk) ha)
  have h2 := Rat.mul_nonneg (show 0 <= k*cn-r by grind) (Rat.mul_nonneg (Rat.le_of_lt ht) hb)
  have h3 := Rat.mul_nonneg hr (show 0 <= k*a+t*b-k*t by grind)
  apply Rat.le_of_mul_le_mul_right (c:=k*t) _ (Rat.mul_pos hk ht)
  grind

-- A rational upper bound for the quadratic Chernoff offset:
-- s=2h+r, r^2>=2kh implies s^2>=2h(k+s).
theorem chernoff_offset (k h r : Rat) (hh : 0 <= h) (hr : 0 <= r)
    (hs : 2*k*h <= r*r) :
    2*h*(k+(2*h+r)) <= (2*h+r)*(2*h+r) := by
  have h1 := Rat.mul_nonneg hh hr
  grind

-- Fixed-demand and variable-demand rounding use these exact offsets.
theorem shift_identity (k t A lam : Rat) (hl : k*lam=A+k-t) :
    k*lam-(k-t)=A := by grind

#print axioms double_italian_equiv
#print axioms scaled_mass
#print axioms failure_total
#print axioms repair_charge
#print axioms chernoff_offset
#print axioms shift_identity

end HybridDom28
