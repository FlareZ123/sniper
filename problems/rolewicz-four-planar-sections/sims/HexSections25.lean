import Std
namespace HexSections25

/-! Rational ordered-arithmetic core of the five-section theorem. The analytic
body/real-field bridge is stated in the accompanying manuscript. All inputs
are arbitrary rational scalars, not a finite numerical check. -/

theorem scale_bounds (u w t : Rat) (hu : 1/2 ≤ u) (huw : u ≤ w)
    (hw : w ≤ 1) (ht : t*w = u) : 1/2 ≤ t ∧ t ≤ 1 := by
  have hwpos : 0 < w := by grind
  constructor
  · apply Classical.byContradiction
    intro h
    have hlt : t < 1/2 := by grind
    have hmul := Rat.mul_lt_mul_of_pos_right hlt hwpos
    have hw2 := Rat.mul_le_mul_of_nonneg_left hw (show (0:Rat) ≤ 1/2 by grind)
    grind
  · apply Classical.byContradiction
    intro h
    have hlt : 1 < t := by grind
    have hmul := Rat.mul_lt_mul_of_pos_right hlt hwpos
    grind

theorem lift_bounds (a b t L : Rat) (ha : 1 ≤ a) (hb : 0 ≤ b)
    (hab : a+b ≤ 2) (ht : 1/2 ≤ t) (ht' : t ≤ 1)
    (hL : L=t*(a-1)) : 0 ≤ L ∧ L ≤ 1 ∧ L+b ≤ 1 := by
  have h : 0 ≤ a-1 := by grind
  have ht0 : 0 ≤ t := by grind
  have h0 := Rat.mul_nonneg ht0 h
  have h1 := Rat.mul_le_mul_of_nonneg_right ht' h
  grind

theorem cross_coefficient (L t r : Rat) (hL : 0 ≤ L) (hL' : L ≤ 1)
    (ht : 1/2 ≤ t) (hr : t*r=L) : -1 ≤ 1-r ∧ 1-r ≤ 1 := by
  have htpos : 0 < t := by grind
  constructor
  · apply Classical.byContradiction
    intro h
    have hlt : 2 < r := by grind
    have hmul := Rat.mul_lt_mul_of_pos_left hlt htpos
    grind
  · apply Classical.byContradiction
    intro h
    have hlt : r < 0 := by grind
    have hmul := Rat.mul_lt_mul_of_pos_left hlt htpos
    grind

theorem cap_parameter (a b z : Rat) (ha : 1 < a) (hb : 0 ≤ b)
    (hab : a+b ≤ 2) (hz : z*(a+b)=a-1) : 0 < z ∧ z ≤ 1/2 := by
  have hs : 0 < a+b := by grind
  constructor
  · apply Classical.byContradiction
    intro h
    have hz0 : z ≤ 0 := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right hz0 (show 0 ≤ a+b by grind)
    grind
  · apply Classical.byContradiction
    intro h
    have hlt : 1/2 < z := by grind
    have hm := Rat.mul_lt_mul_of_pos_right hlt hs
    grind

theorem transverse_bound (a b z w w0 t L : Rat)
    (ha : 1 ≤ a) (hb : 0 ≤ b) (_hz0 : 0 ≤ z) (hz : z ≤ 1/2)
    (_hw0 : 0 ≤ w0) (hw : w0 ≤ w) (hzw : z*(a+b)=a-1)
    (ht : t*w=1-z) (ht0 : 0 ≤ t) (hL : L=t*(a-1)) :
    L*(2*w0) ≤ 1+b := by
  have h1 : 0 ≤ L := by
    rw [hL]; exact Rat.mul_nonneg ht0 (by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hw (show 0 ≤ 2*L by grind)
  have h3 : 2*L*w = 2*(1-z)*(a-1) := by
    rw [hL]
    calc
      2 * (t * (a - 1)) * w = 2 * (t*w) * (a-1) := by grind
      _ = 2 * (1-z) * (a-1) := by rw [ht]
  have h4 : 2*(a-1) ≤ a+b := by
    have hh := Rat.mul_le_mul_of_nonneg_right hz (show 0 ≤ a+b by grind)
    grind
  have h5 := Rat.mul_le_mul_of_nonneg_left h4 (show 0 ≤ 1-z by grind)
  have h6 : (1-z)*(a+b)=1+b := by grind
  grind

theorem transverse_sign (b d : Rat) (_hb : 0 ≤ b) (hb' : b ≤ 1)
    (hd : 0 ≤ d) (hd' : d ≤ 1+b) :
    -1 ≤ -b+d ∧ -b+d ≤ 1 ∧ -1 ≤ b-d ∧ b-d ≤ 1 := by grind

-- Exact scalar verification of the two lateral vertices in cap normalization.
theorem upper_vertex (a b u : Rat) (h : (a-b)*u=1-b) :
    a*u+b*(1-u)=1 := by grind

theorem lower_vertex (a b v : Rat) (h : (a+b)*v=1+b) :
    a*v+b*(v-1)=1 := by grind

theorem max_vertex (a b z : Rat) (h : (a+b)*z=a-1) :
    (a+b)*(1-z)=1+b := by grind

#print axioms scale_bounds
#print axioms lift_bounds
#print axioms cross_coefficient
#print axioms cap_parameter
#print axioms transverse_bound
#print axioms transverse_sign
#print axioms upper_vertex
#print axioms lower_vertex
#print axioms max_vertex
end HexSections25
