import Std
set_option maxHeartbeats 4000000
namespace EllipseGlobalLR76

-- Exact critical-aspect bracket from the signed-density phase certificate.
def aLower : Rat := (260011967505960 : Rat) / 100000000000000
def aUpper : Rat := (260011967505963 : Rat) / 100000000000000

theorem aLower_gt_one : 1 < aLower := by
  decide +kernel

theorem threshold_aspect_gt_one (aStar : Rat) (hlo : aLower < aStar) :
    1 < aStar := by
  have h := aLower_gt_one
  grind

theorem threshold_inverse_square_lower :
    (4845 : Rat) / 32768 < 1 / (aUpper ^ 2) := by
  decide +kernel

theorem threshold_inverse_square_upper :
    1 / (aLower ^ 2) < (19 : Rat) / 128 := by
  decide +kernel

theorem threshold_eccentricity_upper :
    (aUpper - 1) / (aUpper + 1) < (9 : Rat) / 20 := by
  decide +kernel

theorem inverse_square_order (x y : Rat) (hx : 0 < x) (hxy : x < y) :
    1 / (y * y) < 1 / (x * x) := by
  have hy : 0 < y := by grind
  have hx2 : 0 < x * x := Rat.mul_pos hx hx
  have hy2 : 0 < y * y := Rat.mul_pos hy hy
  have hs : x * x < y * y := by
    have h1 : x * x < y * x := (Rat.mul_lt_mul_right hx).2 hxy
    have h2 : y * x < y * y := (Rat.mul_lt_mul_left hy).2 hxy
    grind
  apply (Rat.div_lt_iff hy2).2
  have hmul : 1 * (x * x) < y * y := by grind
  have h := (Rat.lt_div_iff hx2).2 hmul
  calc
    1 < y * y / (x * x) := h
    _ = (1 / (x * x)) * (y * y) := by grind

theorem threshold_inverse_square_bounds (aStar : Rat)
    (hlo : aLower < aStar) (hhi : aStar < aUpper) :
    (4845 : Rat) / 32768 < 1 / (aStar * aStar) /\
    1 / (aStar * aStar) < (19 : Rat) / 128 := by
  have hpositive : 0 < aLower := by decide +kernel
  have hstar : 0 < aStar := by grind
  have hleft := inverse_square_order aStar aUpper hstar hhi
  have hright := inverse_square_order aLower aStar hpositive hlo
  have hlower := threshold_inverse_square_lower
  have hupper := threshold_inverse_square_upper
  grind

theorem ratio_cross_product (a b c d : Rat) (ha : 0 < a) (hc : 0 < c)
    (h : b * c < d * a) : b / a < d / c := by
  apply (Rat.div_lt_iff ha).2
  apply (Rat.mul_lt_mul_right hc).1
  have he : (d / c) * c = d := Rat.div_mul_cancel (Rat.ne_of_gt hc)
  calc
    b * c < d * a := h
    _ = ((d / c) * a) * c := by grind

theorem eccentricity_order (a b : Rat) (ha : 1 <= a) (hab : a < b) :
    (a - 1) / (a + 1) < (b - 1) / (b + 1) := by
  apply ratio_cross_product
  · grind
  · grind
  · grind

theorem threshold_r_bound (aStar : Rat) (hlo : aLower < aStar)
    (hupper : aStar < aUpper) :
    (aStar - 1) / (aStar + 1) < (9 : Rat) / 20 := by
  have hgt := threshold_aspect_gt_one aStar hlo
  have ha : 1 <= aStar := by grind
  have h1 := eccentricity_order aStar aUpper ha hupper
  have h2 := threshold_eccentricity_upper
  grind

-- The three closed rational intervals have no gap or overlap error:
-- [0,576]/32768, [576,4845]/32768, [4845,4864]/32768.
theorem parameter_cover_partition :
    (0 : Rat) <= 576 / 32768 /\
    576 / 32768 <= 4845 / 32768 /\
    4845 / 32768 <= 4864 / 32768 /\
    (4864 : Rat) / 32768 = 19 / 128 := by
  decide +kernel

-- Multiplying a spatial derivative by a positive chart factor A(x)
-- does not alter the sign of the mixed log derivative numerator:
-- the A_x terms cancel exactly.
theorem ordinary_chart_determinant (a ax p q px qx : Rat) :
    (a * p) * (ax * q + a * qx) - (a * q) * (ax * p + a * px)
      = a ^ 2 * (p * qx - q * px) := by
  grind

-- Under x=x(r), with u=dx/dr, the terms involving u' cancel.
-- The reversed minor-chart determinant is -u^3 times the ordinary one.
theorem minor_chart_determinant (u ux px wx pxx wxx : Rat) :
    (u * wx) * (ux * px + u ^ 2 * pxx)
      - (u * px) * (ux * wx + u ^ 2 * wxx)
      = -u ^ 3 * (px * wxx - wx * pxx) := by
  grind

theorem minor_chart_sign (u n : Rat) (hu : u < 0) (hn : 0 < n) :
    0 < -u ^ 3 * n := by
  have hv : 0 < -u := by
    have h := Rat.neg_lt_neg hu
    simpa using h
  have hv3 : 0 < (-u) * (-u) * (-u) := by
    exact Rat.mul_pos (Rat.mul_pos hv hv) hv
  calc
    0 < ((-u) * (-u) * (-u)) * n := Rat.mul_pos hv3 hn
    _ = -u ^ 3 * n := by grind

-- The aspect and angle coordinate changes reverse the mixed sign:
-- d(lambda)/da<0, dx/dt>0, so a positive fixed-chart determinant
-- yields a negative aspect-angle mixed derivative.
theorem aspect_angle_orientation (dxdT dLambdaDa determinant : Rat)
    (hx : 0 < dxdT) (hl : dLambdaDa < 0) (hd : 0 < determinant) :
    determinant * dxdT * dLambdaDa < 0 := by
  have hpos : 0 < determinant * dxdT := Rat.mul_pos hd hx
  have hneg : 0 < -dLambdaDa := by
    have h := Rat.neg_lt_neg hl
    simpa using h
  have hprod : 0 < -(determinant * dxdT * dLambdaDa) := by
    have h := Rat.mul_pos hpos hneg
    simpa [Rat.mul_neg] using h
  have h := Rat.neg_lt_neg hprod
  simpa using h

-- A positive mixed determinant gives a positive mixed derivative of log f.
theorem log_mixed_derivative_sign (f numerator : Rat)
    (hf : 0 < f) (hn : 0 < numerator) :
    0 < numerator / (f * f) := by
  apply (Rat.lt_div_iff (Rat.mul_pos hf hf)).2
  simpa using hn

#print axioms aLower_gt_one
#print axioms threshold_aspect_gt_one
#print axioms threshold_inverse_square_lower
#print axioms threshold_inverse_square_upper
#print axioms threshold_eccentricity_upper
#print axioms inverse_square_order
#print axioms threshold_inverse_square_bounds
#print axioms ratio_cross_product
#print axioms eccentricity_order
#print axioms threshold_r_bound
#print axioms parameter_cover_partition
#print axioms ordinary_chart_determinant
#print axioms minor_chart_determinant
#print axioms minor_chart_sign
#print axioms aspect_angle_orientation
#print axioms log_mixed_derivative_sign
end EllipseGlobalLR76
