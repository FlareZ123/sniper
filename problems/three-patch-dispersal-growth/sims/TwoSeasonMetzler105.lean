import Std
open Lean.Grind
namespace TwoSeasonMetzler105
set_option linter.unusedSectionVars false

section Algebra
variable {R : Type} [CommRing R]

-- B = [[x,b],[c,-x]], square equals (x*x+b*c) I.
theorem traceless_square (x b c : R) :
    x*x+b*c=(-x)*(-x)+c*b ∧ x*b+b*(-x)=0 ∧ c*x+(-x)*c=0 := by grind

-- Trace of (C2 I + S2 B2) (C1 I + S1 B1), with no division.
theorem trace_product (x b c y e f C1 S1 C2 S2 : R) :
    (C2+S2*y)*(C1+S1*x)+(S2*e)*(S1*c)+
    (S2*f)*(S1*b)+(C2-S2*y)*(C1-S1*x) =
    2*C2*C1+S2*S1*(2*x*y+e*c+f*b) := by grind

theorem determinant_factor (C S x b c : R) :
    (C+S*x)*(C-S*x)-(S*b)*(S*c)=C^2-S^2*(x^2+b*c) := by grind

theorem gap_difference (p q : R) : (p+q)^2-(p-q)^2=4*p*q := by grind

-- Product-to-sum identity at the coefficient level:
-- 2*Z = 2 cosh((p-q)t) + E*(2*F); the coefficient of sinh(pt)sinh(qt)
-- is represented after multiplying by p*q.
theorem normalized_trace_rearrange (p q K CP CQ SP SQ : R) :
    p*q*(2*CP*CQ)+K*SP*SQ =
    2*p*q*(CP*CQ-SP*SQ)+(2*p*q+K)*SP*SQ := by grind
end Algebra

section Order
open Std
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem cross_product_lower (p q x y : R)
    (hp : 0≤p) (hq : 0≤q) (hx1 : -p≤x) (hx2 : x≤p)
    (hy1 : -q≤y) (hy2 : y≤q) : 0≤p*q+x*y := by
  by_cases hx : 0≤x
  · have h1 := OrderedRing.mul_le_mul_of_nonneg_left hy1 hx
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hx2 hq
    grind
  · have h1 := OrderedRing.mul_le_mul_of_nonneg_right hy2 (show 0≤ -x by grind)
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hx1 hq
    grind

theorem E_nonnegative (p q x y b c e f : R)
    (hp : 0≤p) (hq : 0≤q) (hx1 : -p≤x) (hx2 : x≤p)
    (hy1 : -q≤y) (hy2 : y≤q)
    (hb : 0≤b) (hc : 0≤c) (he : 0≤e) (hf : 0≤f) :
    0≤2*p*q+2*x*y+e*c+f*b := by
  have h := cross_product_lower p q x y hp hq hx1 hx2 hy1 hy2
  have h1 := OrderedRing.mul_nonneg he hc
  have h2 := OrderedRing.mul_nonneg hf hb
  grind

-- Relate p^2 >= x^2 to the needed signed interval bounds.
theorem gap_bounds (p x b c : R) (hp : 0≤p) (hb : 0≤b) (hc : 0≤c)
    (h : p^2=x^2+b*c) : -p≤x ∧ x≤p := by
  have hbc := OrderedRing.mul_nonneg hb hc
  constructor
  · by_cases hh : -p≤x
    · exact hh
    · have h1 := OrderedRing.mul_pos (show 0< -x-p by grind) (show 0< -x+p by grind)
      grind
  · by_cases hh : x≤p
    · exact hh
    · have h1 := OrderedRing.mul_pos (show 0<x-p by grind) (show 0<x+p by grind)
      grind

-- Equivalent form of the direction criterion after trace normalization.
theorem direction_difference (p q x y b c e f : R) :
    (2*p*q+2*x*y+e*c+f*b)-((p+q)^2-(p-q)^2) =
    (2*x*y+e*c+f*b)-2*p*q := by grind
end Order

#print axioms traceless_square
#print axioms trace_product
#print axioms determinant_factor
#print axioms gap_difference
#print axioms normalized_trace_rearrange
#print axioms cross_product_lower
#print axioms E_nonnegative
#print axioms gap_bounds
#print axioms direction_difference
end TwoSeasonMetzler105
