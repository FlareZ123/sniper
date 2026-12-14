import Lean
import Std

namespace SectorMultiplicity6
set_option maxHeartbeats 1000000

-- Rational coefficients of a rotation through 2 arctan t.
def co (t : Rat) : Rat := (1-t*t)/(1+t*t)
def si (t : Rat) : Rat := 2*t/(1+t*t)

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a := 0) (b := x)) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have h2 := Rat.mul_nonneg hn hn
    grind

theorem denom_pos (x : Rat) : 0 < 1+x*x := by
  have h := sq_nonneg x
  grind

theorem rotation_identity_cleared (t : Rat) :
  (1-t*t)*(1-t*t)+(2*t)*(2*t)=(1+t*t)*(1+t*t) := by grind

theorem rotation_monotone_cleared (s t : Rat) (hs : 0 ≤ s) (hst : s<t) :
  (1-t*t)*(1+s*s) < (1-s*s)*(1+t*t) := by
  have h1 : 0<t-s := by grind
  have h2 : 0<t+s := by grind
  have hp := Rat.mul_pos h1 h2
  grind

-- With c=cos eps, s=sin eps, 0<s<1/4, c>3/4.
theorem endpoint_height_exclusion (c s : Rat) (hc : 0<c) (hs : s<1/4) :
  2*s*c < c/2 := by
  have hp := Rat.mul_pos hc (show 0<1-4*s by grind)
  grind

theorem endpoint_top_area (c s : Rat) (hc : 3/4<c) (hs : s<1/4) :
  2 < 4*c*(1-s) := by
  have h1 : 0 < c := by grind
  have h2 : 0 < 1/4-s := by grind
  have hp := Rat.mul_pos h1 h2
  grind

theorem wedge_area_bound (a b c s : Rat) (ha : 0<a) (hb : 0<b)
    (hc : 3/4<c) (hs : 0<s) (hs' : s<1/4)
    (h : a+b ≤ 2*s*a*b) : 2 < a*b*s*c := by
  have hsq := sq_nonneg (a-b)
  have hp : 0<a*b := Rat.mul_pos ha hb
  have hsab : 0<2*s*(a*b) := Rat.mul_pos (show 0<2*s by grind) hp
  have hsum : 0<a+b := by grind
  have hdiff : 0 ≤ 2*s*a*b-(a+b) := by grind
  have hmul := Rat.mul_nonneg hdiff (show 0 ≤ 2*s*a*b+(a+b) by grind)
  have h1 : 4*a*b ≤ (2*s*a*b)*(2*s*a*b) := by grind
  have h2 : 1 ≤ s*s*a*b := by
    by_cases hpos : 1 ≤ s*s*a*b
    · exact hpos
    · have h3 := Rat.mul_pos (show 0 < 1-s*s*a*b by grind) hp
      grind
  have h3 : 0< c-2*s := by grind
  have h4 := Rat.mul_pos h3 (Rat.mul_pos hs hp)
  grind

-- Midpoint tangency at the two circle sides: distance d to the apex
-- and x-coordinate u of each circle tangency satisfy d*u=1.
-- Their doubled midpoints minus the apex lie on the third side.
theorem through_center_right_isosceles (d u : Rat) (h1 : d*u=1) (h2 : 2*u-d=0) :
  d*d=2 := by grind

theorem affine_signature (c s : Rat) (h : c*c+s*s=1) :
  ((2*c)*(2*c)*4+(2*s)*(2*s)) + ((c+s)*(c+s)*4+(s-c)*(s-c)) +
  ((c-s)*(c-s)*4+(s+c)*(s+c)) = 20+6*(c*c-s*s) := by grind

theorem exact_pentagon_area : ((112 : Rat)/5)<24 := by grind

theorem quad_opposite_apices (u v : Rat) (hu' : u≤1) (hv' : v≤1)
    (hs : u≤u+v-1) (ht : v≤u+v-1) : u=1 ∧ v=1 := by grind

#print axioms rotation_identity_cleared
#print axioms rotation_monotone_cleared
#print axioms endpoint_height_exclusion
#print axioms endpoint_top_area
#print axioms wedge_area_bound
#print axioms through_center_right_isosceles
#print axioms affine_signature
#print axioms exact_pentagon_area
#print axioms quad_opposite_apices
end SectorMultiplicity6
