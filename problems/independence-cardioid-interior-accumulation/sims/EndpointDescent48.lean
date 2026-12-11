import Std
set_option warningAsError true
open Lean.Grind
namespace EndpointDescent48

section Algebra
variable {F : Type} [Field F]

theorem reroot_relation (a d c : F) (ha : a≠0) (hd : d≠0)
    (hc : c=1+(d-1)/a) : d=1-a+a*c ∧ 1+(a-1)/d=a*c/d := by grind

theorem contact_product_factor (x y t : F) :
    (1-t*x)^2+(t*y)^2 = 1-2*t*x+t^2*(x^2+y^2) := by grind

theorem complement_norm_difference (x y : F) :
    (1-x)^2+y^2 = (x^2+y^2)-(2*x-1) := by grind

theorem ray_alignment_real (x t : F) :
    1-t*(2*x-1)-t*(1-x) = 1-t*x := by grind

-- Rational arithmetic for r=8/15, L=4/27.
theorem radius_cube_margin : 27*(8:Nat)^3 > 4*15^3 := by decide
theorem radius_square_margin : 27*(8:Nat)^2 < 8*15^2 := by decide
theorem product_gap_margin : 5*9 < (4:Nat)*12 := by decide

end Algebra

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

-- C <= 8/27 and D=C-delta imply the two coefficients at t=3/4
-- are <=2/9 when multiplied through positive denominators.
theorem coefficient_gate (C D delta : F) (hC : 27*C≤8) (hD : D=C-delta)
    (hd : 0≤delta) : 27*D ≤ 8-6*delta := by grind

theorem aligned_product_margin (C delta : F) (hC : 27*C≤8) (hd : 0≤delta) :
    12*(4-12*delta+9*C) ≤ 5*(16-12*delta) := by grind

theorem min_child (a b r : F) (hr : 0<r) (h : a*b<r*r) : a<r ∨ b<r := by
  by_cases ha : a<r
  · exact Or.inl ha
  by_cases hb : b<r
  · exact Or.inr hb
  have h₁ := OrderedRing.mul_nonneg (show 0≤a-r by grind) (show 0≤b by grind)
  have h₂ := OrderedRing.mul_nonneg (show 0≤r by grind) (show 0≤b-r by grind)
  grind

end Ordered

#print axioms reroot_relation
#print axioms contact_product_factor
#print axioms complement_norm_difference
#print axioms ray_alignment_real
#print axioms radius_cube_margin
#print axioms radius_square_margin
#print axioms product_gap_margin
#print axioms coefficient_gate
#print axioms aligned_product_margin
#print axioms min_child
end EndpointDescent48
