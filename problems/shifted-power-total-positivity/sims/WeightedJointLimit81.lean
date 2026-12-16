import Std

namespace WeightedJointLimit81

-- All statements concern exact rational algebra. Their polynomial proofs
-- also hold over the real field used in the analytic companion theorem.

theorem left_tangent (c : Rat) :
    1 - (1+2*c+3*c^2)*(1-c)^2 = c^3*(4-3*c) := by grind

theorem right_tangent (t : Rat) :
    1 - (1-2*t)*(1+t)^2 = t^2*(3+2*t) := by grind

-- For 0<a<=c^2, the reflected shift t=a+c has a smaller quadratic
-- collision ratio than the negative shift -c. Denominators are cleared.
theorem reflection_order (a c : Rat) (ha : 0 < a) (hc : 0 < c)
    (hc1 : c < 1/3) (hac : a <= c^2) :
    (a+c)*(2+a+c)*(1-c)^2 < c*(2-c)*(1+a+c)^2 := by
  let t := a+c
  have ht : 0 < t := by grind
  have hp : 0 < (1-c)^2 := Rat.pow_pos (by grind)
  have hq : 0 < (1+t)^2 := Rat.pow_pos (by grind)
  have hl := left_tangent c
  have hr := right_tangent t
  have hL : 0 < c^3*(4-3*c) := Rat.mul_pos (Rat.pow_pos hc) (by grind)
  have hR : 0 < t^2*(3+2*t) := Rat.mul_pos (Rat.pow_pos ht) (by grind)
  have h1 : (1+2*c+3*c^2)*(1-c)^2 < 1 := by grind
  have h2 : (1-2*t)*(1+t)^2 < 1 := by grind
  have h3 := Rat.mul_lt_mul_of_pos_right h1 hq
  have h4 := Rat.mul_lt_mul_of_pos_right h2 hp
  have h5 : 2 < (1+2*c+3*c^2)+(1-2*t) := by
    have hc2 : 0 < c^2 := Rat.pow_pos hc
    grind
  have h6 := Rat.mul_lt_mul_of_pos_right h5 (Rat.mul_pos hp hq)
  have ht1 : t = a+c := rfl
  grind

-- If the trial c is small, R_-(c)<=3c.
theorem small_c_ratio (c : Rat) (hc : 0 <= c) (h : c <= 1/10) :
    2-c < 3*(1-c)^2 := by
  have hp : 0 <= c^2 := Rat.pow_nonneg hc
  grind

-- Cubic and later terms in the two first-pair scalings are uniformly
-- small. s=-c for the left pair and s=a+c for the reflected pair.
theorem cubic_ratio_bound (s : Rat) (h1 : -3/10 <= s) (h2 : s <= 1/3) :
    6*(3+s)*(1+s) < 5*(2+s)^2 := by
  have hp : 0 < 2+s := by grind
  have h := Rat.mul_lt_mul_of_pos_right (show 2+s < (5/2:Rat) by grind) hp
  have hh := Rat.mul_le_mul_of_nonneg_left (show 2+s <= (7/3:Rat) by grind) (show 0 <= (5/2:Rat) by grind)
  grind

theorem later_ratio_bound (s k : Rat) (h1 : -3/10 <= s) (h2 : s <= 1/3)
    (hk : 3 <= k) :
    5*(k+1+s)*(1+s) < 4*(k+s)*(2+s) := by
  have hks : 27/10 <= k+s := by grind
  have h3s : 8/3 <= 3-s := by grind
  have hpos : 0 <= 3-s := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hks hpos
  have hmul2 := Rat.mul_le_mul_of_nonneg_left h3s (show 0 <= (27/10:Rat) by grind)
  grind

-- Bound the term k=0 relative to a tail sample with index j>=2.
theorem left_zero_ratio (c j : Rat) (hc : 0 <= c) (hc1 : c <= 3/10)
    (hj : 2 <= j) :
    2*j*(1-c)^2 <= (2-c)*(j-c) := by
  have h1 : j*(1-c) <= j-c := by
    have h := Rat.mul_nonneg hc (show 0 <= j-1 by grind)
    grind
  have h2 : 2*(1-c) <= 2-c := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right h1 (show 0 <= 2*(1-c) by grind)
  have h4 := Rat.mul_le_mul_of_nonneg_right h2 (show 0 <= j-c by grind)
  grind

theorem right_zero_ratio (t j : Rat) (ht : 0 <= t) (ht1 : t <= 1/3)
    (hj : 2 <= j) :
    49*(1+t)^2 <= 16*(2+t)*(j+t) := by
  have h1 : 7*(1+t) <= 4*(2+t) := by grind
  have h2 : 7*(1+t) <= 4*(j+t) := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right h1 (show 0 <= 7*(1+t) by grind)
  have h4 := Rat.mul_le_mul_of_nonneg_left h2 (show 0 <= 4*(2+t) by grind)
  grind

-- R(c)/c=(2-c)/(1-c)^2 is strictly increasing on (0,1).
theorem ratio_factor (c h : Rat) :
    (2-c)*(1-h)^2-(2-h)*(1-c)^2 =
      (c-h)*((1-c)*(1-h)+(1-c)+(1-h)) := by grind

theorem relative_endpoint (c h : Rat) (_hh : 0 < h) (hc : h < c)
    (hc1 : c < 1) :
    (2-h)*(1-c)^2 < (2-c)*(1-h)^2 := by
  have h1 : 0 < c-h := by grind
  have h2 : 0 < 1-c := by grind
  have h3 : 0 < 1-h := by grind
  have h4 := Rat.mul_pos h2 h3
  have h5 := Rat.mul_pos h1 (show 0 < (1-c)*(1-h)+(1-c)+(1-h) by grind)
  have h6 := ratio_factor c h
  grind

#print axioms left_tangent
#print axioms right_tangent
#print axioms reflection_order
#print axioms small_c_ratio
#print axioms cubic_ratio_bound
#print axioms later_ratio_bound
#print axioms left_zero_ratio
#print axioms right_zero_ratio
#print axioms ratio_factor
#print axioms relative_endpoint

end WeightedJointLimit81
