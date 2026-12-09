import Std

set_option maxHeartbeats 4000000

namespace EllipseStochastic90

-- A larger nonnegative target drift can only lower the derivative on an
-- active cell, where P_x is negative.  No assertion about exterior P_x.
theorem active_direction_transfer (w dx d upper : Rat)
    (hd : d <= upper) (hx : dx <= 0) (hpos : 0 < w + upper * dx) :
    0 < w + d * dx := by
  have ha : 0 <= upper - d := by grind
  have hb : 0 <= -dx := by grind
  have hp := Rat.mul_nonneg ha hb
  grind

-- The endpoint values are exact, not enclosed by the floating checker.
-- These are the scalar mean-value-theorem implications used on the tips.
theorem major_endpoint (x v slope : Rat) (hx : 0 < x)
    (hm : 0 < slope) (h : v = x * slope) : 0 < v := by
  have hp := Rat.mul_pos hx hm
  grind

theorem minor_endpoint (x v boundary slope : Rat) (hx : x < 1)
    (hb : 0 <= boundary) (hm : slope < 0)
    (h : v = boundary + (x-1)*slope) : 0 < v := by
  have ha : 0 < 1-x := by grind
  have hh : 0 < -slope := by grind
  have hp := Rat.mul_pos ha hh
  grind

-- Affine subcell endpoint lower and upper enclosures imply the pointwise
-- enclosures used for positive-part mass and active-length integration.
theorem affine_endpoint_order (a b c d t : Rat)
    (ha : a <= c) (hb : b <= d) (ht : 0 <= t) (ht' : t <= 1) :
    (1-t)*a+t*b <= (1-t)*c+t*d := by
  have h1 : 0 <= 1-t := by grind
  have h2 : 0 <= c-a := by grind
  have h3 : 0 <= d-b := by grind
  have hp := Rat.mul_nonneg h1 h2
  have hq := Rat.mul_nonneg ht h3
  grind

-- At the major tip, the branch-1 scaled derivative has an additional
-- factor sqrt(ell); its derivative is exactly the drift-slope term.
theorem branch1_tip_derivative (ell root px wx : Rat)
    (he : 0 < ell) (hr : 0 < root) (hs : root*root = ell) :
    root*wx/2 + px/(4*root) = root/2 * (wx + px/(2*ell)) := by
  have hne : root != 0 := by grind
  have hel : ell != 0 := by grind
  grind

-- The conservative upper drift in branch 0 has derivative B^2*x^2;
-- the factor B^2 in the absolute-value cusp comes from the source
-- Jacobian and the coordinate difference, once each.
theorem branch0_cusp_scale (B x y b : Rat) :
    B * (b * (B*x-B*y)) = (B*B*b)*(x-y) := by grind

-- Quantile coupling gives strict shrinkage of both nonnegative physical
-- coordinate displacements. The Euclidean chord distance shrinks too.
theorem squared_chord_order (xsmall xlarge ysmall ylarge : Rat)
    (hx : 0 <= xsmall) (hxx : xsmall < xlarge)
    (hy : 0 <= ysmall) (hyy : ysmall <= ylarge) :
    xsmall*xsmall + ysmall*ysmall < xlarge*xlarge + ylarge*ylarge := by
  have ha : 0 < xlarge-xsmall := by grind
  have hb : 0 < xlarge+xsmall := by grind
  have hc : 0 <= ylarge-ysmall := by grind
  have hd : 0 <= ylarge+ysmall := by grind
  have hp := Rat.mul_pos ha hb
  have hq := Rat.mul_nonneg hc hd
  grind

-- Exact cover of the supercritical ell-range, inherited from A90.
theorem parameter_cover (ell : Rat) (h0 : 0 <= ell) (h1 : ell <= 606/4096) :
    (0 <= ell ∧ ell <= 264/2048) ∨ (528/4096 <= ell ∧ ell <= 606/4096) := by grind

#print axioms active_direction_transfer
#print axioms major_endpoint
#print axioms minor_endpoint
#print axioms affine_endpoint_order
#print axioms branch1_tip_derivative
#print axioms branch0_cusp_scale
#print axioms squared_chord_order
#print axioms parameter_cover
end EllipseStochastic90
