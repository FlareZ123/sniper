import Std
set_option warningAsError true
open Lean.Grind
namespace NegativeEndpoint48

section Algebra
variable {F : Type} [Field F]

theorem diagonal_factor (x : F) :
    27*(1-x)*x^2-4 = -(3*x-2)^2*(3*x+1) := by grind

theorem crossratio_identity (x y : F) :
    (3*x-2)*(3*x-1)+9*y^2 = 9*x^2+9*y^2-9*x+2 := by grind

theorem crossratio_imaginary (x y : F) :
    y*(3*x-1)-y*(3*x-2) = y := by grind

theorem disk_identity (x y k : F) :
    36*x^2+36*y^2-36*x+8+12*k*y = (6*x-3)^2+(6*y+k)^2-(1+k^2) := by grind

theorem reciprocal_reflection (p q z : F) (h : p+q=1) (hz : z≠p) (hzq : z≠q) :
    (1-z-p)/(1-z-q) = ((z-p)/(z-q))⁻¹ := by grind

end Algebra

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

theorem negative_real_threshold (s t : F) (hs : 1<s) (hs3 : s<3)
    (ht : 0<t) (hst : s*t=1) : 0 < 1-t ∧ 3*(1-t) < 2 := by
  have h₁ := OrderedRing.mul_pos (show 0<s-1 by grind) ht
  have h₂ := OrderedRing.mul_pos (show 0<3-s by grind) ht
  grind

theorem real_pair_trace (r c : F) (hr : r^2=4/27) (hp : r>0)
    (hr1 : 1/3<r) (hr2 : r<1/2) (hc : 1/2 ≤ c) (hc2 : c≤1) :
    (1-2*r*c)^2 < 16/27 := by
  have hh1 := OrderedRing.mul_nonneg (show 0≤r by grind) (show 0≤c-1/2 by grind)
  have hh2 := OrderedRing.mul_nonneg (show 0≤r by grind) (show 0≤1-c by grind)
  have h1 : 0<1-2*r*c := by grind
  have h2 : 1-2*r*c<2*r := by grind
  have hh3 := OrderedRing.mul_pos (show 0<2*r-(1-2*r*c) by grind) (show 0<2*r+(1-2*r*c) by grind)
  grind

end Ordered

#print axioms diagonal_factor
#print axioms crossratio_identity
#print axioms crossratio_imaginary
#print axioms disk_identity
#print axioms reciprocal_reflection
#print axioms negative_real_threshold
#print axioms real_pair_trace
end NegativeEndpoint48
