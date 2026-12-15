import Std
open Lean.Grind
open Lean.Grind.OrderedRing
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

namespace TriBorsukUpper50
variable {F : Type} [Field F] [LE F] [LT F]
  [Std.LawfulOrderLT F] [Std.IsLinearOrder F] [OrderedRing F]

-- Removing a least-weight contact from an enclosing sphere.
theorem contact (j l : F) (hj : 1 ≤ j) (hl : 0 ≤ l)
    (hw : (j+1)*l ≤ 1) : j*j*l*l ≤ (1-l)*(1-l) := by
  have h1 : 0 ≤ 1-l-j*l := by grind
  have hjl := mul_nonneg (show 0 ≤ j by grind) hl
  have h2 : 0 ≤ 1-l+j*l := by grind
  have h3 := mul_nonneg h1 h2
  grind

-- The coefficient of the smaller enclosing squared radius telescopes.
theorem telescope (j k : F) (hj : j ≠ 0) (hj1 : j-1 ≠ 0)
    (hk : k ≠ 0) :
    ((j-1)*(j+1)) * ((k-1)*j) * (k*j) =
      ((k-1)*(j+1)) * (j*j) * (k*(j-1)) := by
  grind

-- Nonnegative excesses can only increase the sum of squares upon merging.
theorem merge_excess (x y : F) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    x*x+y*y ≤ (x+y)*(x+y) := by
  have := mul_nonneg hx hy
  grind

-- Equality-case spherical contact restriction for every d >= 4.
-- All denominators are cleared using u=d*t; the two roots bound the
-- convex upper envelope for the sum of squared simplex inner products.
theorem boundary_factor (d u : F) :
    u*u+(d-1)*(u-2)*(u-2)+(u-(d-1)*(u-2))*(u-(d-1)*(u-2))
        -d*(d+1) =
      (u-1)*((d*d-3*d+4)*u-d*(3*d-5)) := by
  grind

theorem boundary_strict (d u : F) (hd : 4 ≤ d) (hu : 1 < u)
    (hup : (d-1)*u ≤ 2*d) :
    u*u+(d-1)*(u-2)*(u-2)+(u-(d-1)*(u-2))*(u-(d-1)*(u-2)) < d*(d+1) := by
  have hd1 : 0 < d-1 := by grind
  have hA : 0 ≤ d*d-3*d+4 := by
    have := mul_nonneg (show 0 ≤ d by grind) (show 0 ≤ d-3 by grind)
    grind
  have hB := mul_le_mul_of_nonneg_left hup hA
  have hC : 0 < d*(d-3)*(d+1) := by
    have h := mul_pos (show 0 < d by grind) (show 0 < d-3 by grind)
    exact mul_pos h (show 0 < d+1 by grind)
  have hD : (d-1)*((d*d-3*d+4)*u-d*(3*d-5)) < 0 := by grind
  have hE : (d*d-3*d+4)*u-d*(3*d-5) < 0 := by
    by_cases hn : 0 ≤ (d*d-3*d+4)*u-d*(3*d-5)
    · have := mul_nonneg (show 0 ≤ d-1 by grind) hn
      grind
    · grind
  have hF := mul_neg_of_pos_of_neg (show 0 < u-1 by grind) hE
  have hG := boundary_factor d u
  grind

-- The radial ball covering inequality. a is the squared support threshold.
theorem radial_bound (R r a : F) (hR : 0 ≤ R) (hr : 0 ≤ r)
    (hrr : r ≤ R) (ha : 2*a ≤ 1) :
    r*r+a*R*R-2*a*R*r ≤ (1-a)*R*R := by
  have h1 := mul_nonneg (show 0 ≤ 1-2*a by grind) hR
  have h2 := mul_nonneg (show 0 ≤ R-r by grind) (show 0 ≤ R+r-2*a*R by grind)
  grind

theorem radial_strict (R r a : F) (hR : 0 < R) (hr : 0 ≤ r)
    (hrr : r < R) (ha : 2*a < 1) :
    r*r+a*R*R-2*a*R*r < (1-a)*R*R := by
  have h1 := mul_pos (show 0 < 1-2*a by grind) hR
  have h2 := mul_pos (show 0 < R-r by grind) (show 0 < R+r-2*a*R by grind)
  grind

-- Orthogonal decomposition into a plane and two lines.
theorem seven_support (x y z s : F) (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (hs : 0 ≤ s) (hxs : x ≤ 2*s) (hys : y ≤ s) (hzs : z ≤ s)
    (hn : x*x+y*y+z*z=1) : 1 ≤ 6*s*s := by
  have h1 := mul_nonneg (show 0 ≤ 2*s-x by grind) (show 0 ≤ 2*s+x by grind)
  have h2 := mul_nonneg (show 0 ≤ s-y by grind) (show 0 ≤ s+y by grind)
  have h3 := mul_nonneg (show 0 ≤ s-z by grind) (show 0 ≤ s+z by grind)
  grind

-- Five line projections, i.e. the 10 crosspolytope directions.
theorem ten_support (x y z u v s : F) (hs : 0 ≤ s)
    (hx : -s ≤ x ∧ x ≤ s) (hy : -s ≤ y ∧ y ≤ s)
    (hz : -s ≤ z ∧ z ≤ s) (hu : -s ≤ u ∧ u ≤ s)
    (hv : -s ≤ v ∧ v ≤ s) (hn : x*x+y*y+z*z+u*u+v*v=1) :
    1 ≤ 5*s*s := by
  have h1 := mul_nonneg (show 0 ≤ s-x by grind) (show 0 ≤ s+x by grind)
  have h2 := mul_nonneg (show 0 ≤ s-y by grind) (show 0 ≤ s+y by grind)
  have h3 := mul_nonneg (show 0 ≤ s-z by grind) (show 0 ≤ s+z by grind)
  have h4 := mul_nonneg (show 0 ≤ s-u by grind) (show 0 ≤ s+u by grind)
  have h5 := mul_nonneg (show 0 ≤ s-v by grind) (show 0 ≤ s+v by grind)
  grind

-- The two covering thresholds equal the sharp three-point Jung ratios.
theorem thresholds : (1:F)-1/6=2*(4+1)/(3*4) ∧ (1:F)-1/5=2*(5+1)/(3*5) := by grind

#print axioms contact
#print axioms telescope
#print axioms merge_excess
#print axioms boundary_factor
#print axioms boundary_strict
#print axioms radial_bound
#print axioms radial_strict
#print axioms seven_support
#print axioms ten_support
#print axioms thresholds
end TriBorsukUpper50
