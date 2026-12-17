import Std

/-! Scalar identities for the four-quad thin-triangle construction.
The real analytic implicit-function and geometric steps are in the manuscript. -/
namespace FairThin119
set_option linter.unusedSectionVars false
open Lean.Grind
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

def G (a u : F) : F := 12*a*u-2*a+8*u^3+12*u^2-10*u+1

theorem endpoint_zero (a : F) : G a 0 = 1-2*a := by
  unfold G; grind

theorem endpoint_sixth (a u : F) (hu : 6*u=1) : 27*G a u = -8 := by
  have hu2 : 36*u^2=1 := by grind
  have hu3 : 216*u^3=1 := by grind
  unfold G; grind

theorem center_identity (u x y z A R1 R2 R3 : F)
    (ha : 4*A= -(2*x*u-2*y*u+y+z))
    (hr : R1-R2+R3=2*(x+y)) :
    2*((1-2*u)*x+2*u*y-z)=8*A+R1-R2+R3 := by grind

theorem root_elimination (a u x : F) (hg : G a u=0)
    (hx : 8*x=1-2*a-4*u^2) :
    2*(6*u-1)*x= -u*(2*u-1)^2 := by
  unfold G at hg
  grind

theorem root_elimination_a (a u : F) (hg : G a u=0) :
    2*(6*u-1)*a= -(2*u-1)*(4*u^2+8*u-1) := by
  unfold G at hg; grind

def B (a u x : F) : F := -x*(-8*x*u+4*x+4*a*u-2*a+12*u^2-4*u+1)

theorem weighted_coefficient (a u x : F) (hg : G a u=0)
    (hx : 8*x=1-2*a-4*u^2) :
    (6*u-1)^2 * B a u x = 2*u^2*(2*u-1)^2*(2*u+1)*(4*u-1) := by
  have h1 := root_elimination a u x hg hx
  have h2 := root_elimination_a a u hg
  have h3 : 2*(6*u-1)*(-8*x*u+4*x+4*a*u-2*a+12*u^2-4*u+1)
      = 8*u*(2*u+1)*(4*u-1) := by
    grind
  have h4 : (2*(6*u-1)*x)*(2*(6*u-1)*(-8*x*u+4*x+4*a*u-2*a+12*u^2-4*u+1))
      = (-u*(2*u-1)^2)*(8*u*(2*u+1)*(4*u-1)) := by rw [h1,h3]
  unfold B
  grind

theorem factored_negative (u : F) (hu : 0<u) (h6 : 6*u<1) :
    2*u^2*(2*u-1)^2*(2*u+1)*(4*u-1)<0 := by
  have h2 : 0<u*u := OrderedRing.mul_pos hu hu
  have hneg : 0<1-2*u := by grind
  have h3 : 0<(1-2*u)*(1-2*u) := OrderedRing.mul_pos hneg hneg
  have h4 : 0<2*u+1 := by grind
  have h5 : 0<1-4*u := by grind
  have h : 0 < 2*(u*u)*((1-2*u)*(1-2*u))*(2*u+1)*(1-4*u) :=
    OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) h2) h3) h4) h5
  grind

theorem strict_coefficient (a u x : F) (hg : G a u=0)
    (hx : 8*x=1-2*a-4*u^2) (hu : 0<u) (h6 : 6*u<1) : B a u x<0 := by
  have h := weighted_coefficient a u x hg hx
  have hneg := factored_negative u hu h6
  have hp : 0≤(6*u-1)^2 := by
    have hs := OrderedRing.sq_nonneg (a := 6*u-1)
    grind
  by_cases hb : 0≤B a u x
  · have hprod := OrderedRing.mul_nonneg hp hb
    grind
  · grind

#print axioms endpoint_zero
#print axioms endpoint_sixth
#print axioms center_identity
#print axioms root_elimination
#print axioms root_elimination_a
#print axioms weighted_coefficient
#print axioms factored_negative
#print axioms strict_coefficient
end FairThin119
