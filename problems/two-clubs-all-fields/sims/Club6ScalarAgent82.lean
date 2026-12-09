import Lean
open Lean.Grind

/-! Independent scalar-projection certificate. The finite-field geometry
and polynomial degree/root bound are proved in the accompanying manuscript. -/
namespace Club6ScalarAgent82
variable {F : Type} [Field F]

def obstruction (a b c d e : F) : F :=
  -864*a^3*e+432*a^2*b*d+144*a^2*c^2-264*a*b^2*c+55*b^4

-- The fourth coefficient forces an obstruction independent of kappa.
theorem fourthCoefficient (a b c d e k r q0 q1 q2 q3 : F)
    (ha : a ≠ 0) (hrn : r ≠ 0) (_h2 : (2:F) ≠ 0)
    (hr : r^2=432) (h0 : q0=r*a)
    (h1 : 2*q0*q1=432*a*b)
    (h22 : q1^2+2*q0*q2=100*b^2+192*a*c)
    (h3 : 2*q0*q3+2*q1*q2=72*a*d+80*k*a+80*b*c)
    (h4 : q2^2+2*q1*q3=16*c^2+20*b*(d+2*k)+32*a*e) :
    obstruction a b c d e=0 := by
  have hq1 : 2*q1=r*b := by grind
  have hq2 : r*a*q2=96*a*c-4*b^2 := by grind
  have hq3 : r*a^2*q3=(36*d+40*k)*a^2-8*b*c*a+2*b^3 := by grind
  have hh : r^2*a^2*(q2^2+2*q1*q3) =
      (r*a*q2)^2 + (2*q1)*(r*a^2*q3)*r := by grind only
  rw [h4,hq2,hq1,hq3,hr] at hh
  -- Clear the harmless factor 16 (nonzero in odd characteristic).
  have he : (16:F)*obstruction a b c d e = 0 := by
    simp [obstruction]
    grind
  have h16 : (16:F) ≠ 0 := by grind
  grind

-- Shear invariance under replacement of the second vector by itself + t times the first.
theorem shearObstruction (a b c d e t : F) :
    obstruction a (b+6*t*a) (c+5*t*b+15*t^2*a)
      (d+4*t*c+10*t^2*b+20*t^3*a)
      (e+3*t*d+6*t^2*c+10*t^3*b+15*t^4*a) = obstruction a b c d e := by
  simp [obstruction]
  grind only

-- Reciprocal variable transformation. If a sextic is written in reciprocal
-- coordinates, this identity makes the apparent degree 20 drop to 16.
theorem reciprocalObstruction (a b c d e u : F) :
    obstruction a (6*a-u*b) (15*a-5*u*b+u^2*c)
      (20*a-10*u*b+4*u^2*c-u^3*d)
      (15*a-10*u*b+6*u^2*c-3*u^3*d+u^4*e) =
    u^4*obstruction a b c d e := by
  simp [obstruction]
  grind only

theorem homogeneousWeights (a b c d e t : F) :
    obstruction (t^6*a) (t^5*b) (t^4*c) (t^3*d) (t^2*e) =
    t^20*obstruction a b c d e := by
  simp [obstruction]
  grind only

theorem rootObstruction (b c d e : F) (h55 : (55:F) ≠ 0) (hb : b ≠ 0) :
    obstruction 0 b c d e ≠ 0 := by
  simp [obstruction]
  grind

-- Check the discriminant including the direction of the target.
theorem discriminantSquare (a b c k v iv : F) (hv : v*iv=1)
    (h : 4*b*v-2*a*iv-c=2*k) :
    (8*b*v-c-2*k)^2=(c+2*k)^2+32*a*b := by grind

#print axioms fourthCoefficient
#print axioms shearObstruction
#print axioms reciprocalObstruction
#print axioms homogeneousWeights
#print axioms rootObstruction
#print axioms discriminantSquare
end Club6ScalarAgent82
