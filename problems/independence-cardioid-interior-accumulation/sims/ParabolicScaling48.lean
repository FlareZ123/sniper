import Std
set_option warningAsError true
open Lean.Grind
namespace ParabolicScaling48

section Algebra
variable {F : Type} [Field F]

theorem parameter_factor (e d : F) :
    (1-e)*(3+d)^3-(1+d)*(3-e)^3 =
      (d+e)*(d^2*(1-e)+d*(e^2-10*e+9)+e^2-9*e) := by grind

-- A denominator-free version of lambda+4/27-4e^2/81.
theorem lambda_remainder_poly (e : F) :
    -324*(1-e)+12*(3-e)^3-4*e^2*(3-e)^3 =
      4*e^3*(e^2-9*e+24) := by grind

theorem cross_ratio_numerator (p r w : F) (h : p+r=1) (hw : w≠0) :
    1-p*r/w-p = r*(w-p)/w := by grind
theorem cross_ratio_denominator (p r w : F) (h : p+r=1) (hw : w≠0) :
    1-p*r/w-r = p*(w-r)/w := by grind

theorem scaled_binary (p d x y : F) (hd : d≠0)
    (hx : p+d*x≠0) (hy : p+d*y≠0) :
    (1+(p-1)*p^2/((p+d*x)*(p+d*y))-p)/d =
      (1-p)*(p*(x+y)+d*x*y)/((p+d*x)*(p+d*y)) := by grind

theorem scaled_diagonal_factor (p d x : F)
    (h : (1-p)*(2*p+d)=(p+d)^2) :
    (1-p)*(2*p*x+d*x^2)-x*(p+d*x)^2 =
      d*x*(x-1)*(1-3*p-d*(x+1)) := by grind

theorem fixed_pair_difference (p d : F) (hd : d≠0)
    (h : (p-1)*p^2=(p+d-1)*(p+d)^2) :
    (1-p)*(2*p+d)=(p+d)^2 := by grind

end Algebra

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

theorem repelling_margin (x y : F) (h : x^2+y^2 ≤ 2*x) :
    2*(x^2+y^2) ≤ 9*(2*x+x^2+y^2)+16*(x^2-y^2) := by
  have hsq : 0 ≤ x*x := by
    by_cases hx : 0 ≤ x
    · exact OrderedRing.mul_nonneg hx hx
    · have hnx : 0 ≤ -x := by grind
      have hh := OrderedRing.mul_nonneg hnx hnx
      grind
  grind

theorem circle_enclosure (R : F) (hR : 1 < R) : 1 < R^2 := by
  have hpos : 0 < (R-1)*(R+1) := OrderedRing.mul_pos (by grind) (by grind)
  grind

end Ordered

#print axioms parameter_factor
#print axioms lambda_remainder_poly
#print axioms cross_ratio_numerator
#print axioms cross_ratio_denominator
#print axioms scaled_binary
#print axioms scaled_diagonal_factor
#print axioms fixed_pair_difference
#print axioms repelling_margin
#print axioms circle_enclosure
end ParabolicScaling48
