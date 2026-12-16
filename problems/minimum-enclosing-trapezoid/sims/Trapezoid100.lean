import Std

namespace Trapezoid100

-- The two antipodal support-point inequalities give strict monotonicity of
-- the normal-bundle contact.  These rational lemmas have the same elementary
-- ordered-field proofs over the reals.
theorem strict_offset_bound (r q c d s : Rat)
    (hr : 0 < r) (hq : 0 < q) (hc0 : -1 < c) (hc1 : c < 1)
    (hplus : r + r*c + d*q <= s*q)
    (hminus : r - r*c - d*q <= s*q) :
    d < s /\ -d < s := by
  constructor
  · by_cases h : d < s
    · exact h
    · have hd : s <= d := by grind
      have hmul := Rat.mul_le_mul_of_nonneg_right hd (Rat.le_of_lt hq)
      have hp : 0 < r * (1+c) := Rat.mul_pos hr (by grind)
      grind
  · by_cases h : -d < s
    · exact h
    · have hd : s <= -d := by grind
      have hmul := Rat.mul_le_mul_of_nonneg_right hd (Rat.le_of_lt hq)
      have hp : 0 < r * (1-c) := Rat.mul_pos hr (by grind)
      grind

theorem offset_derivative_positive (r q c d s : Rat)
    (hr : 0 < r) (hq : 0 < q) (hc0 : -1 < c) (hc1 : c < 1)
    (hplus : r + r*c + d*q <= s*q)
    (hminus : r - r*c - d*q <= s*q) : 0 < s+d*c := by
  obtain ⟨hd, hnd⟩ := strict_offset_bound r q c d s hr hq hc0 hc1 hplus hminus
  by_cases h : 0 <= d
  · have hh := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hc0) h
    grind
  · have hneg : 0 <= -d := by grind
    have hh := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hc1) hneg
    grind

-- Fixed, symmetric legs x = ±(a - sigma*y); base lines y + z*x = h,l.
-- The signed horizontal width on each base is this rational expression.
theorem base_width_identity (a sigma z k xR xL : Rat)
    (hR : xR*(1-sigma*z)=a-sigma*k)
    (hL : xL*(1+sigma*z)=-(a-sigma*k)) :
    (xR-xL)*(1-sigma*sigma*z*z)=2*(a-sigma*k) := by
  have h1 := congrArg (fun x : Rat => x*(1+sigma*z)) hR
  have h2 := congrArg (fun x : Rat => x*(1-sigma*z)) hL
  grind

-- Rational scalar positivity for the two derivative numerators. The sign
-- variable is absorbed by replacing D', S', z by signed values.
theorem area_derivative_numerator (D C sigma Dp Sp : Rat)
    (hD : 0 <= D) (hD6 : D <= 6) (hC : 1 <= C)
    (hs : 0 <= sigma) (hs1 : sigma <= 1/1000)
    (hDp : 2/5 <= Dp) (hSp : Sp <= 4) :
    0 < Dp*C-D*sigma*Sp := by
  have hDp0 : 0 <= Dp := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hC hDp0
  have hDs0 : 0 <= D*sigma := Rat.mul_nonneg hD hs
  have h2 := Rat.mul_le_mul_of_nonneg_right hSp hDs0
  have h3 := Rat.mul_le_mul_of_nonneg_right hD6 hs
  have h4 := Rat.mul_le_mul_of_nonneg_right hs1 (show 0 <= (6:Rat) by grind)
  have h5 := Rat.mul_le_mul_of_nonneg_right (show D*sigma <= 6/1000 by grind) (show 0 <= (4:Rat) by grind)
  grind

theorem perimeter_derivative_numerator (sigma Sp U Dp V : Rat)
    (hs : 0 <= sigma) (hs1 : sigma <= 1/1000)
    (hSp : Sp <= 4) (hU0 : 0 <= U) (hU2 : U <= 2)
    (hDp : 2/5 <= Dp) (hV : 1 <= V) :
    0 < Dp*V-sigma*Sp*U := by
  have hp0 : 0 <= Dp := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hV hp0
  have h2 := Rat.mul_le_mul_of_nonneg_right hSp hs
  have h3 := Rat.mul_le_mul_of_nonneg_right hs1 (show 0 <= (4:Rat) by grind)
  have h4 := Rat.mul_le_mul_of_nonneg_right (show sigma*Sp <= 4/1000 by grind) hU0
  have h5 := Rat.mul_le_mul_of_nonneg_right hU2 (show 0 <= (4/1000:Rat) by grind)
  grind

-- Rectangle lower bound, first angular branch: N^2-9(1+x^2) >= 2x.
theorem rectangle_branch_one (x : Rat) (h0 : 0 <= x) (h2 : x <= 2) :
    2*x <= (x*x+x+3)^2-9*(1+x*x) := by
  have h1 : 0 <= x*x := Rat.mul_nonneg h0 h0
  have h3 : 0 <= x*x*x := Rat.mul_nonneg h1 h0
  have h4 : 0 <= x*x*x*x := Rat.mul_nonneg h3 h0
  have h5 := Rat.mul_le_mul_of_nonneg_right h2 h0
  grind

theorem rectangle_branch_two (x : Rat) (h0 : 0 <= x) :
    12*x <= (2*x*x+2*x+3)^2-9*(1+x*x) := by
  have h1 : 0 <= x*x := Rat.mul_nonneg h0 h0
  have h3 : 0 <= x*x*x := Rat.mul_nonneg h1 h0
  have h4 : 0 <= x*x*x*x := Rat.mul_nonneg h3 h0
  grind

-- Numerical rational margins for the entire small-parameter family.
theorem explicit_global_area_margin :
    (1-3/1000000:Rat)^2*(8+4/100) > 8 := by grind

theorem explicit_global_perimeter_margin :
    (1-3/1000000:Rat)*(12+4/(100*27)) > 12 := by grind

theorem fixed_contact_margin :
    (4/100+(2+2/100)*(1/100+1/1000))/(1-(1/1000)*(1/100)) < (1/4:Rat) := by grind

theorem area_comparison (e : Rat) (he : 0 < e) :
    8-8*e < 8-6*e := by grind

-- sqrt(1+9e²) <= 1+9e²/2, expressed as a square comparison.
theorem square_root_majorant (e : Rat) :
    1+9*e*e <= (1+9*e*e/2)^2 := by
  have h0 : 0 <= e*e := by
    by_cases h : 0 <= e
    · exact Rat.mul_nonneg h h
    · have hneg : 0 <= -e := by grind
      have hn := Rat.mul_nonneg hneg hneg
      grind
  have hh := Rat.mul_nonneg h0 h0
  grind

theorem perimeter_comparison_lower (e : Rat) (he : 0 < e)
    (he1 : e <= 1/1000000) : 0 < 2*e-18*e*e := by
  have h := Rat.mul_le_mul_of_nonneg_right he1 (Rat.le_of_lt he)
  grind

end Trapezoid100
#print axioms Trapezoid100.strict_offset_bound
#print axioms Trapezoid100.offset_derivative_positive
#print axioms Trapezoid100.base_width_identity
#print axioms Trapezoid100.area_derivative_numerator
#print axioms Trapezoid100.perimeter_derivative_numerator
#print axioms Trapezoid100.rectangle_branch_one
#print axioms Trapezoid100.rectangle_branch_two
#print axioms Trapezoid100.explicit_global_area_margin
#print axioms Trapezoid100.explicit_global_perimeter_margin
#print axioms Trapezoid100.fixed_contact_margin
#print axioms Trapezoid100.area_comparison
#print axioms Trapezoid100.square_root_majorant
#print axioms Trapezoid100.perimeter_comparison_lower
