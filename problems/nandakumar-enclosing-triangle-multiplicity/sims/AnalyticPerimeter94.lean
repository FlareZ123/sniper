import Std.Tactic

/-! Algebraic checks for the periodic ODE construction of an analytic body
with a continuum of noncongruent perimeter-minimizing triangles. The analytic
existence/uniqueness, global minimality, and semianalytic upper bound are in prose. -/
namespace AnalyticPerimeter94
open Lean.Grind
variable {F : Type} [Field F]

theorem halfAngleIdentity (c s t : F) (hc : 1+c ≠ 0)
    (htrig : c*c+s*s=1) (ht : t*(1+c)=s) : t*s=1-c := by
  have h : (1+c)*(t*s-(1-c))=0 := by grind
  grind

theorem telescope (n0 n1 n2 p0 p1 p2 t0 t1 t2 : F)
    (h0 : (n0+n1)*t0=p0-p1) (h1 : (n1+n2)*t1=p1-p2)
    (h2 : (n2+n0)*t2=p2-p0) :
    (t2+t0)*n0+(t0+t1)*n1+(t1+t2)*n2=0 := by grind

-- Cramer's rule, stated without division, for the two translation coordinates.
theorem cramer (a b c d x y : F) (u v : F)
    (hu : (a*d-b*c)*u=d*x-b*y)
    (hv : (a*d-b*c)*v=a*y-c*x) (hdet : a*d-b*c ≠ 0) :
    a*u+b*v=x ∧ c*u+d*v=y := by
  have h1 : (a*d-b*c)*(a*u+b*v-x)=0 := by grind
  have h2 : (a*d-b*c)*(c*u+d*v-y)=0 := by grind
  grind

-- With two coordinates matched, the third is forced by the common
-- perimeter linear functional, since its third weight is nonzero.
theorem thirdForced (w0 w1 w2 x0 x1 x2 y0 y1 y2 : F)
    (hw : w2 ≠ 0) (h0 : x0=y0) (h1 : x1=y1)
    (hL : w0*x0+w1*x1+w2*x2=w0*y0+w1*y1+w2*y2) : x2=y2 := by grind

-- An anti-periodic translation with initial value half of the drift
-- cancels exactly the period mismatch.
theorem halfDrift (x y u : F) (hu : 2*u=y-x) : y-u=x+u := by grind
theorem halfDriftUnique (u v : F) (h2 : (2:F) ≠ 0)
    (hu : 2*u=2*v) : u=v := by grind

-- A translation solution cannot be both periodic and anti-periodic.
theorem periodicAntiZero (x y : F) (h2 : (2:F) ≠ 0)
    (hp : y=x) (ha : y= -x) : x=0 := by grind

#print axioms halfAngleIdentity
#print axioms telescope
#print axioms cramer
#print axioms thirdForced
#print axioms halfDrift
#print axioms halfDriftUnique
#print axioms periodicAntiZero
end AnalyticPerimeter94
