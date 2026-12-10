import Std

namespace VariationRadix43

/-- The nonmonotone weight is the absolute slope change. Its rounding
    cost is bounded by the current horizontal mesh plus the next variation
    budget times the vertical mesh. -/
theorem rounding_variation (r s w b a T : Rat)
    (hr : 0 ≤ r) (hs : 0 ≤ s) (hb : 0 ≤ b)
    (hw : w=r-s ∨ w=s-r) (ha : a=r*b) (hT : s ≤ T) :
    w*b ≤ a+b*T := by
  have hw' : w ≤ r+s := by rcases hw with h | h <;> grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hw' hb
  have h2 := Rat.mul_le_mul_of_nonneg_left hT hb
  grind

/-- Normalized residual step after choosing the signed endpoint. -/
theorem weighted_residual (T U w q q' u tau : Rat)
    (hU : 0 < U) (hT : T=U+w) (ht : U*tau=w)
    (hq : U*q'=T*q-w*u) :
    q'=q-tau*(u-q) := by
  have hh : U*(q'-(q-tau*(u-q)))=0 := by grind
  grind

/-- A positive or negative slope change may be treated as a nonnegative
    weight by flipping the sign of the desired vertical endpoint. -/
theorem sign_weight (d w z u : Rat)
    (h : (d=w ∧ u=z) ∨ (d= -w ∧ u= -z)) :
    d*z=w*u := by
  rcases h with h | h <;> grind

/-- Absolute variation, unlike monotone slopes, controls either direction
    of the Abel increment. -/
theorem variation_abel_bound (H V B r s w W : Rat)
    (hB : 0 ≤ B) (hw : 0 ≤ w)
    (hd : r-s=w ∨ r-s= -w)
    (hV : -B ≤ V ∧ V ≤ B) (hH : -(B*W) ≤ H ∧ H ≤ B*W) :
    -(B*(W+w)) ≤ H+(r-s)*V ∧ H+(r-s)*V ≤ B*(W+w) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hV.1 hw
  have h2 := Rat.mul_le_mul_of_nonneg_left hV.2 hw
  have h3 : -(B*w) ≤ (r-s)*V := by
    rcases hd with hd | hd
    · rw [hd]
      grind
    · rw [hd]
      grind
  have h4 : (r-s)*V ≤ B*w := by
    rcases hd with hd | hd
    · rw [hd]
      grind
    · rw [hd]
      grind
  constructor <;> grind

/-- The exact identity before taking the limit; the chosen endpoint
    can have either sign, even if slopes increase. -/
theorem weighted_abel_step (H v z z' r s : Rat) (hv : v=z'-z) :
    H+r*v-s*z' = (H-r*z)+(r-s)*z' := by grind

/-- Uniform normalized residual bounds imply the next actual vertical
    increment lies strictly inside the multiplicity budget. -/
theorem capacity_interior (r T Q z z' : Rat)
    (hr : 0 ≤ r) (hT : r ≤ T) (hQ : 0 ≤ Q)
    (hz : -(Q+3/2) ≤ z ∧ z ≤ Q+3/2)
    (hz' : -(Q+3/2) ≤ z' ∧ z' ≤ Q+3/2)
    (hbudget : 2*T*(Q+3/2) < 1) :
    -1 < r*(z'-z) ∧ r*(z'-z) < 1 := by
  have h0 : 0 ≤ Q+3/2 := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hT (show 0 ≤ 2*(Q+3/2) by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left (show z'-z ≤ 2*(Q+3/2) by grind) hr
  have h3 := Rat.mul_le_mul_of_nonneg_left (show -(2*(Q+3/2)) ≤ z'-z by grind) hr
  constructor <;> grind

/-- Initial step with a possibly large finite vertical target. -/
theorem capacity_initial (r T Q z y Y : Rat)
    (hr : 0 ≤ r) (hT : r ≤ T) (hQ : 0 ≤ Q) (hY : 0 ≤ Y)
    (hz : -(Q+3/2) ≤ z ∧ z ≤ Q+3/2)
    (hy : -Y ≤ y ∧ y ≤ Y)
    (hbudget : T*(Q+3/2+Y) < 1) :
    -1 < r*(z+y) ∧ r*(z+y) < 1 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hT (show 0 ≤ Q+3/2+Y by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left (show z+y ≤ Q+3/2+Y by grind) hr
  have h3 := Rat.mul_le_mul_of_nonneg_left (show -(Q+3/2+Y) ≤ z+y by grind) hr
  constructor <;> grind

#print axioms rounding_variation
#print axioms weighted_residual
#print axioms sign_weight
#print axioms variation_abel_bound
#print axioms weighted_abel_step
#print axioms capacity_interior
#print axioms capacity_initial

end VariationRadix43
