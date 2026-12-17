import Std

/-! Algebraic core of the two-prescribed-ray attachment lemma.
The semialgebraic dimension argument is in the accompanying manuscript. -/
namespace FairTree119
open Lean.Grind
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]
set_option linter.unusedSectionVars false

-- Constant-area curve after eliminating one variable.
theorem area_discriminant (a b c u w A : F)
    (hA : a*u+b*w+c*u*w=A) (ha : 0<a+c*w) (hb : 0<b+c*u) :
    0<a*b+c*A := by
  have h := OrderedRing.mul_pos ha hb
  have he : (a+c*w)*(b+c*u)=a*b+c*A := by grind
  grind

theorem elimination_identity (a b c A P Q R T u w : F)
    (hA : a*u+b*w+c*u*w=A) (hp : P*u+Q*w+R*u*w+T=0) :
    (P*c-R*a)*u^2+(P*b+T*c+R*A-Q*a)*u+(T*b+Q*A)=0 := by
  have h1 : (P*u+Q*w+R*u*w+T)*(b+c*u)=0 := by rw [hp]; grind
  have h2 : (Q+R*u)*(a*u+b*w+c*u*w-A)=0 := by rw [hA]; grind
  grind

theorem proportional (a b c A P Q R T : F)
    (_ha : 0<a) (_hb : 0<b) (hD : 0<a*b+c*A)
    (h2 : P*c-R*a=0) (h1 : P*b+T*c+R*A-Q*a=0)
    (h0 : T*b+Q*A=0) : P*b=Q*a := by
  have hprod : (P*b-Q*a)*(a*b+c*A)=0 := by grind
  by_cases hn : P*b-Q*a=0
  · grind
  · have hh : a*b+c*A=0 := by grind
    grind

-- Unit-vector identity relating dot product, determinant and vertical component.
theorem ray_identity (vx vy wx wy : F) (hv : vx^2+vy^2=1) :
    (vx*wx+vy*wy)*vy+(vx*wy-vy*wx)*vx=wy := by grind

theorem ray_sum (d vx vy wx wy s : F)
    (hv : vx^2+vy^2=1)
    (hprop : (s+d*vx)*(vx*wy-vy*wx)=-(1+vx*wx+vy*wy)*(d*vy)) :
    s*(vx*wy-vy*wx) = -d*(vy+wy) := by
  have h := ray_identity vx vy wx wy hv
  grind

-- Strict convexity places both vertices before the ray intersection.
theorem before_intersection (a b c u w ui wi : F)
    (hc : c<0) (ha : 0<a+c*w) (hb : 0<b+c*u)
    (hui : c*ui= -b) (hwi : c*wi= -a) : u<ui ∧ w<wi := by
  constructor
  · by_cases h : u<ui
    · exact h
    · have hp : 0≤(-c)*(u-ui) := OrderedRing.mul_nonneg (by grind) (by grind)
      grind
  · by_cases h : w<wi
    · exact h
    · have hp : 0≤(-c)*(w-wi) := OrderedRing.mul_nonneg (by grind) (by grind)
      grind

-- If the two bilinear equations had a common positive-dimensional locus,
-- proportionality would force the perimeter to be the collapsed triangle's.
-- The strict triangle inequality rules that out.
theorem no_collapsed_perimeter (u w ui wi ell s : F)
    (hs : s=ui+wi) (hp : s=u+w+ell)
    (hstrict : ell<(ui-u)+(wi-w)) : False := by grind

#print axioms area_discriminant
#print axioms elimination_identity
#print axioms proportional
#print axioms ray_identity
#print axioms ray_sum
#print axioms before_intersection
#print axioms no_collapsed_perimeter
end FairTree119
