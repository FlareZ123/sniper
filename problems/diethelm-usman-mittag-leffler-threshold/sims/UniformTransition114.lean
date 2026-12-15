import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind
namespace Agent114UniformTransition

variable {K : Type} [Field K]
theorem denominator_square (x c : K) :
    (x^2-2*c*x+1)^2-(1-c^2)*(x^2-1)^2=(c*(x^2+1)-2*x)^2 := by grind

theorem derivative_decomposition (M Ms Mp KZ r mu L Ap Bp ell Q : K)
    (hM : M = KZ*r*(1-mu))
    (hMp : Mp = ell*M-KZ*r*Q)
    (hMs : Ms = Ap*M-L*KZ*r-Mp)
    (hAB : Ap = Bp+L) :
    Ms = (Bp-ell)*M+KZ*r*(Q-L*mu) := by grind

-- The two gamma-shape comparison ratios, after clearing denominators.
section Ordered
variable [LE K] [LT K] [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]
theorem ratio_from_floor (p a b P R : K)
    (hp : P ≤ p) (hr : 1 ≤ R) (h : P+b ≤ R*(P-a)) :
    p+b ≤ R*(p-a) := by
  have hh : 0 ≤ (R-1)*(p-P) := OrderedRing.mul_nonneg (by grind) (by grind)
  have he : (R-1)*(p-P)=R*(p-a)-(p+b)-(R*(P-a)-(P+b)) := by grind
  rw [he] at hh
  grind
end Ordered

-- Strict rational arithmetic in the analytic estimates.
theorem low_shape_one : (32:Rat)/13 < 5/2 := by grind
theorem low_power_one : ((5:Rat)/2)^3 < 16 := by grind
theorem low_exp_one : (32:Rat)/9 < 1+13/10+(13/10)^2/2+(13/10)^3/6+(13/10)^4/24 := by grind
theorem low_margin : (1:Rat)+4*(13/10) = 2*(31/10) := by grind
theorem sine_floor : (19:Rat)/20 < 1-((22:Rat)/70)^2/2 := by grind
theorem broad_shape : (1:Rat)-3/5-32/19 > -4/3 := by grind
theorem cutoff_constant : ((8:Rat)/5)/(6*(9/10)^2)*128/50 < 1 := by grind
theorem exp4_floor : (50:Rat) < 1+4+4^2/2+4^3/6+4^4/24+4^5/120+4^6/720+4^7/5040 := by grind
theorem small_s_floor : (1:Rat)/(14/5-11/35)/(31/10)<2/15 := by grind
theorem sharp_shape : (1:Rat)-2/15-32/19 > -5/6 := by grind
theorem shape_ceiling : (1:Rat)+32/19+8/5 < 13/3 := by grind
theorem high_exp_one : (50:Rat)/19 < 1+1+1/2+1/6 := by grind
theorem high_exp_two : (50:Rat)/13 < 1+27/20+(27/20)^2/2+(27/20)^3/6+(27/20)^4/24+(27/20)^5/120 := by grind
theorem high_power : ((50:Rat)/19)^8 < 5^5 := by grind
theorem high_margin : (31:Rat)/4 < (31/10)*(14/5-22/35+5/14) := by grind
theorem phase_tan_bound : (22:Rat)/7*((22/70)/(1-(22/70)^2/2)) < 21/20 := by grind
theorem exp_three_bound : (11:Rat)/4*20/19 < 3 := by grind
theorem root_power_bound : (3:Rat)^8 < (29/5)^5 := by grind
theorem small_tan_bound : ((22:Rat)/140)/(1-(22/140)^2/2)<4/25 := by grind
theorem small_tan_compare : (4:Rat)/25 < 19/116 := by grind
theorem log_two_margin : (22:Rat)/7*(4/25)<2/3 := by grind

#print axioms denominator_square
#print axioms derivative_decomposition
#print axioms ratio_from_floor
#print axioms low_shape_one
#print axioms low_power_one
#print axioms low_exp_one
#print axioms low_margin
#print axioms sine_floor
#print axioms broad_shape
#print axioms cutoff_constant
#print axioms exp4_floor
#print axioms small_s_floor
#print axioms sharp_shape
#print axioms shape_ceiling
#print axioms high_exp_one
#print axioms high_exp_two
#print axioms high_power
#print axioms high_margin
#print axioms phase_tan_bound
#print axioms exp_three_bound
#print axioms root_power_bound
#print axioms small_tan_bound
#print axioms small_tan_compare
#print axioms log_two_margin
end Agent114UniformTransition
