import Std
set_option warningAsError true

namespace SigmaSPCritic

-- All certificates are ordered-field polynomial inequalities; rational Lean
-- instances check their exact algebra. Real root bridges are in the manuscript.
private theorem sq (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total : (0 : Rat) ≤ x ∨ x ≤ 0) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem cube_tangent_one (z : Rat) (hz : 0 ≤ z) :
    3*z ≤ 2+z^3 := by
  have h := Rat.mul_nonneg (sq (z-1)) (show 0 ≤ z+2 by grind)
  grind

theorem cube_tangent_five_sixths (z : Rat) (hz : 0 ≤ z) :
    z ≤ 5/9+12/25*z^3 := by
  have h := Rat.mul_nonneg (sq (z-5/6)) (show 0 ≤ z+5/3 by grind)
  grind

theorem two_thirds_tangent (z : Rat) (hz : 0 ≤ z) :
    3*z^2 ≤ 1+2*z^3 := by
  have h := Rat.mul_nonneg (sq (z-1)) (show 0 ≤ 2*z+1 by grind)
  grind

theorem ee_root_margin (z : Rat) (hz : 0 ≤ z) :
    3*z^2 ≤ 4*z^3+1/4 := by
  have h := Rat.mul_nonneg (sq (z-1/2)) (show 0 ≤ 4*z+1 by grind)
  grind

theorem ee_minor (v u : Rat) (hv : 0 ≤ v) (hu : 0 ≤ u)
    (huv : 4*u ≤ v*v) :
    0 ≤ v/3 + u*(2*v-5/3) := by
  by_cases h : 0 ≤ 2*v-5/3
  · have h1 := Rat.mul_nonneg hu h
    grind
  · have h1 := Rat.mul_le_mul_of_nonneg_right huv (show 0 ≤ 5/3-2*v by grind)
    have h2 := sq (v-5/12)
    have h3 : 0 ≤ 4-5*v+6*v*v := by grind
    have h4 := Rat.mul_nonneg hv h3
    grind

theorem oo_dominant (z : Rat) (hz : 0 ≤ z) (hz1 : z ≤ 1) :
    (3+z)^3 ≤ 32*(1+2*z) := by
  have h1 := Rat.mul_nonneg hz (show 0 ≤ 1-z by grind)
  have h2 := Rat.mul_nonneg hz (show 0 ≤ z-z*z by grind)
  grind

theorem oo_minor_root (z : Rat) : z-2*z*z ≤ 1/8 := by
  have h := sq (z-1/4)
  grind

theorem oe_edge_margin (y : Rat) :
    5/9+62/25*y+11/4500 ≤ (4/5)*(1+y)^2 := by
  have h := sq (y-11/20)
  grind

theorem oe_nonedge_margin (y : Rat) :
    11/45 ≤ (4/5)*((1+y)^2-(2/3+7/3*y)) := by
  have h := sq (y-1/6)
  grind

theorem oe_nonedge_root (z : Rat) :
    z-(8/5)*z*z ≤ 5/32 := by
  have h := sq (z-5/16)
  grind

theorem oe_minor_margin (y : Rat) (hy : 0 ≤ y) :
    1/3+31/6*y ≤ (1+y)^3 := by
  have h := sq (y-13/36)
  have h3 := Rat.mul_nonneg hy (sq y)
  grind

theorem oe_minor_cauchy (a b c d : Rat) :
    (a*c+b*d)^2 ≤ (a*a+b*b)*(c*c+d*d) := by
  have h := sq (a*d-b*c)
  grind

theorem parity_dominance (x y : Rat) (hx : x ≤ 1) (hy : y ≤ 1) :
    0 ≤ 1-x-y+x*y := by
  have h := Rat.mul_nonneg (show 0 ≤ 1-x by grind) (show 0 ≤ 1-y by grind)
  grind

theorem pinned_ordinary_equivalence (p2 p3 p4 : Rat) :
    2*(p3-3*p2)^2 ≥ 3*p2*(p4-4*p3+6*p2) ↔
    2*p3^2 ≥ 3*p2*p4 := by grind

#print axioms cube_tangent_one
#print axioms cube_tangent_five_sixths
#print axioms two_thirds_tangent
#print axioms ee_root_margin
#print axioms ee_minor
#print axioms oo_dominant
#print axioms oo_minor_root
#print axioms oe_edge_margin
#print axioms oe_nonedge_margin
#print axioms oe_nonedge_root
#print axioms oe_minor_margin
#print axioms oe_minor_cauchy
#print axioms parity_dominance
#print axioms pinned_ordinary_equivalence
end SigmaSPCritic
