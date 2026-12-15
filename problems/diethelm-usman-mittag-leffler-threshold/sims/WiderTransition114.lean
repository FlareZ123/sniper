import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind
namespace Agent114WiderTransition
variable {K : Type} [Field K]
theorem stationary_moment_identity (r m n a : K) (h : r*(1+m)=a+n) :
    r*(1+m)-a=n := by grind

section Ordered
variable [LE K] [LT K] [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

-- If a <= t E[u] and t E[u^(alpha+1)] <= b E[u^alpha],
-- stationarity r(1+E[u]) = E[u^alpha]+E[u^(alpha+1)]
-- implies the cleared inequality r(t+a) <= E[u^alpha](t+b).
theorem sharpened_moment (r m n U t a b : K)
    (hr : 0 ≤ r)
    (hstat : r*(1+m)=U+n)
    (hlo : a ≤ t*m) (hhi : t*n ≤ b*U) :
    r*(t+a) ≤ U*(t+b) := by
  have hh : 0 ≤ r*(t*m-a) := OrderedRing.mul_nonneg hr (by grind)
  have he : r*(t+t*m)=t*(U+n) := by
    calc
      r*(t+t*m) = t*(r*(1+m)) := by grind
      _ = t*(U+n) := by rw [hstat]
  grind

theorem ratio_with_shift (a b t : K) (hab : a ≤ b) (ht : 0 ≤ t) :
    a*(t+b) ≤ b*(t+a) := by
  have h : 0 ≤ t*(b-a) := OrderedRing.mul_nonneg ht (by grind)
  grind

-- Uniform derivative sign from lower mu, upper Q/mu, L and first term.
theorem derivative_margin (mu Q L C eps : K)
    (hmu : eps ≤ mu)
    (hC : 0 ≤ C) (hL : 0 ≤ L)
    (hQ : Q ≤ 0) :
    C*(1-mu)+Q-L*mu ≤ C*(1-eps)-L*eps := by
  have h1 : 0 ≤ C*(mu-eps) := OrderedRing.mul_nonneg hC (by grind)
  have h2 : 0 ≤ L*(mu-eps) := OrderedRing.mul_nonneg hL (by grind)
  grind
end Ordered

theorem d_mid : (5:Rat)/3/(19/22)=110/57 := by grind
theorem mid_sine : ((19:Rat)/22)^2 < 3/4 := by grind
theorem mid_shape : (1:Rat)-1/3-110/57 > -13/10 := by grind
theorem mid_sharp_shape : (1:Rat)-1/16-110/57 > -1 := by grind
theorem mid_ceiling : (1:Rat)+110/57+5/3 < 23/5 := by grind
theorem mid_cutoff : ((25:Rat)/54)*48/28 < 1 := by grind
theorem mid_power : (3:Rat)^7 < 48^2 := by grind
theorem mid_r : (3:Rat)^8 > (57/10)^5 := by grind
theorem mid_s : (1:Rat)/((31/10)*(57/10-1/2))<1/16 := by grind
theorem mid_ratio : (43:Rat)/15 < 3 := by grind
theorem mid_ratio2 : (43:Rat)/10 < 13/3 := by grind
theorem mid_L : (31:Rat)/10*(57/10-1+10/57)>15 := by grind
theorem mid_derivative : (1:Rat)/3*(15-(11/10+3*(3/2))) > (2/3)*(11/6-21/20) := by grind
theorem exp_11_10 : (3:Rat) < 1+11/10+(11/10)^2/2+(11/10)^3/6+(11/10)^4/24+(11/10)^5/120 := by grind
theorem exp_3_2 : (13:Rat)/3 < 1+3/2+(3/2)^2/2+(3/2)^3/6+(3/2)^4/24+(3/2)^5/120 := by grind
theorem exp_3 : (20:Rat) < 1+3+3^2/2+3^3/6+3^4/24+3^5/120+3^6/720+3^7/5040+3^8/40320 := by grind
theorem exp_4_3 : (3:Rat) < 1+4/3+(4/3)^2/2 := by grind
theorem exp_5_2 : (12:Rat) < 1+5/2+(5/2)^2/2+(5/2)^3/6+(5/2)^4/24+(5/2)^5/120+(5/2)^6/720 := by grind
theorem high_cutoff_one : (49:Rat)/66*(5/2)^3/12<1 := by grind
theorem high_r_one : ((5:Rat)/2)^5 > (9/2)^3 := by grind
theorem high_r_two : (3:Rat)^5 > 6^3 := by grind
theorem high_s_one : (1:Rat)/((31/10)*(9/2-5/7)) < 1/11 := by grind
theorem high_s_two : (1:Rat)/((31/10)*(6-5/7)) < 1/16 := by grind
theorem high_B : (10:Rat)/7/(1-(5/7)/(9/2)) = 90/53 := by grind
theorem high_integral : (1:Rat)-(5/6)^2 = 11/36 := by grind
theorem high_cutoff_two : (7:Rat)/12*(90/53)*(7/11-11/96)*40/(20*(17/15)) < 1 := by grind
theorem high_power : (3:Rat)^10 < 40^3 := by grind
theorem high_ratio : (148:Rat)/39 < 4 := by grind
theorem high_ratio2 : (148:Rat)/23 < 13/2 := by grind
theorem exp_7_5 : (4:Rat) < 1+7/5+(7/5)^2/2+(7/5)^3/6+(7/5)^4/24+(7/5)^5/120 := by grind
theorem exp_19_10 : (13:Rat)/2 < 1+19/10+(19/10)^2/2+(19/10)^3/6+(19/10)^4/24+(19/10)^5/120+(19/10)^6/720 := by grind
theorem high_derivative : (1:Rat)/4*((31/10)/(7/8)*(6-10/7+1/6)-9) > (3/4)*(22/7-21/20) := by grind

#print axioms stationary_moment_identity
#print axioms sharpened_moment
#print axioms ratio_with_shift
#print axioms derivative_margin
#print axioms d_mid
#print axioms mid_sine
#print axioms mid_shape
#print axioms mid_sharp_shape
#print axioms mid_ceiling
#print axioms mid_cutoff
#print axioms mid_power
#print axioms mid_r
#print axioms mid_s
#print axioms mid_ratio
#print axioms mid_ratio2
#print axioms mid_L
#print axioms mid_derivative
#print axioms exp_11_10
#print axioms exp_3_2
#print axioms exp_3
#print axioms exp_4_3
#print axioms exp_5_2
#print axioms high_cutoff_one
#print axioms high_r_one
#print axioms high_r_two
#print axioms high_s_one
#print axioms high_s_two
#print axioms high_B
#print axioms high_integral
#print axioms high_cutoff_two
#print axioms high_power
#print axioms high_ratio
#print axioms high_ratio2
#print axioms exp_7_5
#print axioms exp_19_10
#print axioms high_derivative
end Agent114WiderTransition
