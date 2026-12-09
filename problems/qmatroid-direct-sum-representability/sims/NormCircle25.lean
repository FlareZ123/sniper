import Std
import Init.Grind.Ring.Field
open Lean.Grind

/-! Scalar identities for the rank-six norm-circle converse. The
finite-field conjugation, descent, and tensor interpretation are prose. -/
namespace NormCircle25
variable {F : Type} [Field F]

theorem weighted_cross (d1 d2 d3 h1 h2 h3 : F)
    (hs : d1+d2+d3=0) (hw : d1*h1+d2*h2+d3*h3=0) :
    d1*d1*h1-d2*d2*h2-d3*d3*h3 = d2*d3*(h2+h3) := by
  have ha : d1 = -(d2+d3) := by grind
  have hb : d1*h1 = -(d2*h2+d3*h3) := by grind
  have hh : d1*(d1*h1) = (-(d2+d3))*(-(d2*h2+d3*h3)) := by rw [← hb, ← ha]
  grind

theorem contraction_factor (a b x y d1 d2 d3 h1 h2 h3 : F)
    (hs : d1+d2+d3=0) (hw : d1*h1+d2*h2+d3*h3=0) :
    (b*x*d1)*(a*y*d1*h1) -
      (a*x*d3+b*y*d2*h2)*(a*x*d2+b*y*d3*h3) =
      -(d2*d3*(a*x-b*y*h2)*(a*x-b*y*h3)) := by
  have hc := weighted_cross d1 d2 d3 h1 h2 h3 hs hw
  grind

theorem unequal_norm (nu1 nu2 nu3 : F) (h1 : nu1 ≠ 0)
    (h2 : nu2 ≠ 0) (h23 : nu2 ≠ nu3) :
    nu1 ≠ nu1*nu2⁻¹*nu3 := by
  intro h
  grind
end NormCircle25
#print axioms NormCircle25.weighted_cross
#print axioms NormCircle25.contraction_factor
#print axioms NormCircle25.unequal_norm
