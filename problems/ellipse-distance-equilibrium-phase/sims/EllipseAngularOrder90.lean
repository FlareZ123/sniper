import Std
set_option maxHeartbeats 4000000
namespace EllipseAngularOrder90

-- Exact weight and high-row constants, common to the subcritical order
-- and strict likelihood-ratio companion certificates.
theorem threshold_cover : (260011967505963 : Rat)/100000000000000 < 29/11 := by decide +kernel

theorem high_row_weight_three_fourths :
    let r : Rat := 9/20
    let rho : Rat := 3/4
    let u := r/rho
    let v := r*rho
    1+r*r/(4*(1-r*r)) < 11/10 ∧
    (1-u)*(1-v)>1/4 ∧
    (16*40*40 : Rat)/(4*(2*40-8)^2-1)<5/4 ∧
    ((41:Rat)^2/40^2)*u<1 ∧
    7/20-2*(u^9/(1-u)+v^9/(1-v))-(8/3)*40^2*u^40*v/(1-v)>1/10 := by decide +kernel

theorem high_row_weight_four_fifths :
    let r : Rat := 9/20
    let rho : Rat := 4/5
    let u := r/rho
    let v := r*rho
    1+r*r/(4*(1-r*r)) < 11/10 ∧
    (1-u)*(1-v)>1/4 ∧
    (16*40*40 : Rat)/(4*(2*40-8)^2-1)<5/4 ∧
    ((41:Rat)^2/40^2)*u<1 ∧
    7/20-2*(u^9/(1-u)+v^9/(1-v))-(8/3)*40^2*u^40*v/(1-v)>1/10 := by decide +kernel

-- Ratio comparison is equivalent to the cross-product comparison.
theorem ratio_cross_product (a b c d : Rat) (ha : 0 < a) (hc : 0 < c)
    (h : b*c < d*a) : b/a < d/c := by
  apply (Rat.div_lt_iff ha).2
  apply (Rat.mul_lt_mul_right hc).1
  have he : (d/c)*c = d := Rat.div_mul_cancel (Rat.ne_of_gt hc)
  calc
    b*c < d*a := h
    _ = ((d/c)*a)*c := by grind

-- Strict monotonicity of the eccentricity parameter.
theorem eccentricity_order (a b : Rat) (ha : 1 <= a) (hab : a < b) :
    (a-1)/(a+1) < (b-1)/(b+1) := by
  apply ratio_cross_product
  · grind
  · grind
  · grind

-- Exact derivative numerator after dividing by sin(2t).
theorem cdf_positive_transfer (pi s v der : Rat) (hp : 0 < pi)
    (hs : 0 < s) (hv : 0 < v) (heq : der = 2*s*v/pi) : 0 < der := by
  rw [heq]
  apply (Rat.lt_div_iff hp).2
  have h := Rat.mul_pos hs hv
  have h2 := Rat.mul_pos (show (0:Rat)<2 by decide +kernel) h
  grind

-- Product determinant expansion: the interval error estimate uses six terms.
theorem determinant_error_expansion (h r z rz eh er ez erz : Rat) :
    (h+eh)*(rz+erz)-(r+er)*(z+ez)-(h*rz-r*z) =
      h*erz+rz*eh+eh*erz-r*ez-z*er-er*ez := by grind

-- Positivity of the exact determinant gives a positive mixed log derivative
-- wherever the signed density itself is positive.
theorem determinant_transfer (h hr hz hrz : Rat) (hh : 0 < h)
    (hd : 0 < h*hrz-hr*hz) : 0 < (h*hrz-hr*hz)/(h*h) := by
  apply (Rat.lt_div_iff (Rat.mul_pos hh hh)).2
  grind

#print axioms threshold_cover
#print axioms high_row_weight_three_fourths
#print axioms high_row_weight_four_fifths
#print axioms eccentricity_order
#print axioms cdf_positive_transfer
#print axioms determinant_error_expansion
#print axioms ratio_cross_product
#print axioms determinant_transfer
end EllipseAngularOrder90
