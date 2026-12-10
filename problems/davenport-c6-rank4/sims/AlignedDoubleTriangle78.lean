import Lean
open Lean.Grind

/-! Scalar parts of the aligned-double triangle theorem. The geometric
reductions and the localized polynomial witnesses are in the companion
proof and Python certificate. -/
namespace AlignedDoubleTriangle78
variable {K : Type} [Field K]

theorem no_generic_generic
    (a x b y A B C D E F : K)
    (ha : a ≠ 0) (hx : x ≠ 0) (hb : b ≠ 0) (hy : y ≠ 0)
    (h2 : (2 : K) ≠ 0)
    (e1 : A*a+B*x=b) (e2 : B*a+C*x=0)
    (e3 : D*a+E*x=0) (e4 : E*a+F*x=y)
    (e5 : (2-A)*b+E*y=a) (e6 : E*b-C*y=0)
    (e7 : -F*b+B*y=0) (e8 : B*b-D*y=x) : False := by
  have hE : E*x*b = -B*a*y := by grind
  have hF : F*b = B*y := by grind
  have hD0 : a*(D*b-B*y) = 0 := by grind
  have hD : D*b=B*y := by grind
  have hL0 : y*(B*(x*x-a*a)-x*b)=0 := by grind
  have hL : B*(x*x-a*a)=x*b := by grind
  have hR : B*(b*b-y*y)=x*b := by grind
  have hB : B ≠ 0 := by grind
  have hDel0 : B*((x*x-a*a)-(b*b-y*y))=0 := by grind
  have hDel : x*x-a*a=b*b-y*y := by grind
  have hp0 : x*x*b*b-a*a*y*y=(x*x-a*a)*(a*a+b*b) := by grind
  have hp : B*(x*x*b*b-a*a*y*y)=x*b*(a*a+b*b) := by
    rw [hp0]
    grind
  have hm : 2*a*x*b*b-x*b*b*b+B*(x*x*b*b-a*a*y*y)=a*a*x*b := by grind
  have hz : (2:K)*a*x*b*b=0 := by grind
  grind

theorem mean_generic
    (b y A B C D E F : K) (hb : b ≠ 0) (hy : y ≠ 0)
    (e1 : A=b) (e2 : B=0) (e3 : D=0) (e4 : E=y)
    (e5 : (2-A)*b+E*y=1) (e6 : E*b-C*y=0)
    (e7 : -F*b+B*y=0) :
    A=b ∧ C=b ∧ D=0 ∧ E=y ∧ F=0 ∧ y*y=(1-b)*(1-b) := by
  have hc : (b-C)*y=0 := by grind
  have hf : F*b=0 := by grind
  grind

theorem generic_mean_coefficient (b y : K)
    (hb : b=1) (h : y*y=(1-b)*(1-b)) : y=0 := by grind

theorem concurrent_diff_gram (l g z : K)
    (hl : l ≠ 0) (h1 : g*g-z*z=1)
    (h2 : l*l*(g*g-z*z)=1) :
    l*l=1 ∧ z*z-g*g = -1 := by grind

theorem axis_sign (e l : K) (he : e*e=1)
    (h : 1-e*l=2) : l = -e := by grind

theorem zero_row_impossible (a b : K) (ha : a=0) (hb : b=0)
    (h2 : (2:K) ≠ 0) (h : a-b=2) : False := by grind

#print axioms no_generic_generic
#print axioms mean_generic
#print axioms generic_mean_coefficient
#print axioms concurrent_diff_gram
#print axioms axis_sign
#print axioms zero_row_impossible
end AlignedDoubleTriangle78
