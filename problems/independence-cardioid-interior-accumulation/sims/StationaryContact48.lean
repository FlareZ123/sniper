import Std
set_option warningAsError true
open Lean.Grind
namespace StationaryContact48

section Algebra
variable {F : Type} [Field F]

theorem reroot (a d c : F) (ha : a ≠ 0) (hd : d ≠ 0)
    (hc : c = 1+(d-1)/a) : d = 1-a+a*c ∧ 1+(a-1)/d = a*c/d := by grind

theorem edge_norm_difference (x y : F) :
    x^2+y^2-((1-x)^2+y^2) = 2*x-1 := by grind

theorem missing_slot (c : F) : 1-1+1*c=c := by grind

theorem trace_ratio_cleared (a b c x y z : F)
    (hx : a*(1+x)=1) (hy : b*(1+y)=1) (hz : c*(1+z)=1) :
    1-a*b-b*c-c*a = (a*b*c)*(x*y+x*z+y*z+x*y*z-2) := by
  have h₁ : a*b*c*((1+x)*(1+y)*(1+z))=1 := calc
    _ = (a*(1+x))*(b*(1+y))*(c*(1+z)) := by grind
    _ = 1 := by rw [hx,hy,hz]; grind
  have h₂ : a*b*c*(1+x)=b*c := calc
    _ = a*(1+x)*(b*c) := by grind
    _ = b*c := by rw [hx]; grind
  have h₃ : a*b*c*(1+y)=c*a := calc
    _ = b*(1+y)*(c*a) := by grind
    _ = c*a := by rw [hy]; grind
  have h₄ : a*b*c*(1+z)=a*b := calc
    _ = c*(1+z)*(a*b) := by grind
    _ = a*b := by rw [hz]; grind
  grind

end Algebra

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

theorem stationarity (x y : F)
    (h : (1-x)^2+y^2 ≤ x^2+y^2) : 1 ≤ 2*x := by grind

theorem factor_bound (a b c l : F)
    (hb : 1 ≤ 2*b) (hc : 1 ≤ 2*c) (ha : 0 ≤ a)
    (hp : a*b*c=l) : a ≤ 4*l := by
  have h₀ : 0 ≤ b := by grind
  have h₁ := OrderedRing.mul_nonneg (show 0≤2*b-1 by grind) (show 0≤2*c by grind)
  have h₂ : 0 ≤ 4*b*c-1 := by grind
  have h₃ := OrderedRing.mul_nonneg ha h₂
  grind

theorem min_factor (a b c r : F) (hr : 0<r) (hp : a*b*c ≤ r*r*r) :
    a ≤ r ∨ b ≤ r ∨ c ≤ r := by
  by_cases ha : a≤r
  · exact Or.inl ha
  by_cases hb : b≤r
  · exact Or.inr (Or.inl hb)
  by_cases hc : c≤r
  · exact Or.inr (Or.inr hc)
  have h₁ := OrderedRing.mul_pos (show 0<a-r by grind) (show 0<b*c by
    exact OrderedRing.mul_pos (by grind) (by grind))
  have h₂ := OrderedRing.mul_pos (show 0<b-r by grind) (show 0<r*c by
    exact OrderedRing.mul_pos hr (by grind))
  have h₃ := OrderedRing.mul_pos (show 0<c-r by grind) (show 0<r*r by
    exact OrderedRing.mul_pos hr hr)
  grind

theorem endpoint_margin : (27:Nat)*16 < 8^3 := by decide
-- (4/27)^2 < (8/27)^3, hence (4/27)^(2/3) < 8/27.

end Ordered

#print axioms reroot
#print axioms edge_norm_difference
#print axioms missing_slot
#print axioms trace_ratio_cleared
#print axioms stationarity
#print axioms factor_bound
#print axioms min_factor
#print axioms endpoint_margin
end StationaryContact48
