import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 1000000
namespace WeightedBinaryGrid35
abbrev c : Rat := 88277 / 100000
abbrev alpha : Rat := 86838 / 100000
abbrev C : Rat := 3587985 / 100000
abbrev e0 : Rat := 3 / 1000
abbrev betaEnd : Rat := 13145 / 100000
abbrev h : Rat := 1 + c / (C * alpha)
abbrev beta0 : Rat := betaEnd - h * e0
abbrev beta (e : Rat) : Rat := beta0 + h * e
abbrev eps : Rat := 1 / 10000000
abbrev eta : Rat := 1 / 100000
abbrev H0 (e : Rat) : Rat := 8 + c*c + C * (6*e - 2*beta e)
abbrev H1 (e : Rat) : Rat := -8 - 2*e*(c+C*alpha) + 2*C*alpha*beta e
abbrev H9 (e : Rat) : Rat := -16*c + 6*e*c*c + C*(8*(alpha-1)*(alpha-1) + e*e + 15*beta e*beta e - 12*e*beta e)
theorem parameter_bounds : 0 < c ∧ c < 1 ∧ 0 < alpha ∧ alpha < 1 ∧ 0 < C ∧ C < 36 := by decide +kernel
theorem beta_bounds : 1 < h ∧ h < 11/10 ∧ 0 < beta0 ∧ beta e0 = betaEnd ∧ betaEnd < 14/100 := by decide +kernel
theorem endpoint_margins : H0 e0 < -76/10000 ∧ H1 e0 < -97/100000 ∧ H9 e0 < -75/10000 := by decide +kernel
theorem affine_slope : C * (6-2*h) > 0 ∧ 2*C*alpha*h = 2*(c+C*alpha) := by decide +kernel
theorem quadratic_slopes : 6*c*c + C*beta0*(30*h-12) > 0 ∧ C*(1+15*h*h-12*h) > 0 := by decide +kernel
theorem perturbation_margin : 0 < 2*(C*(1-alpha)-c) ∧ 2*(C*(1-alpha)-c) < 8 ∧
  -76/10000 + 324*eps < -7/1000 ∧
  -97/100000 + 20*eta + 156*eps < -7/10000 ∧
  -75/10000 + 8*(36*eta*eta+8*eta) + 156*eps < -6/1000 := by decide +kernel
theorem offdiag_bounds : (1+eta : Rat) < (6/5)*(6/5) ∧ e0 < (11/200)*(11/200) ∧
  4*(6/5)*(1+9*eps) < 5 ∧
  4*(11/200)*(36*e0+11+6*eps) < 3 := by decide +kernel
theorem schur_margin : (8 : Rat)*(5/10000)*(5/10000)/(7/10000) + (3/1000)*(3/1000)/(6/1000) < 7/1000 := by decide +kernel
theorem radial_bounds : 8*(1+eta)*(1+eta)+e0*e0 < 9 ∧ 8*(1+eta)+e0 < 9 ∧
  (15*9+18*9+27 : Nat) = 324 ∧ (3*9+18*2+6*9+39 : Nat) = 156 := by decide +kernel
theorem positivity_penalty : (2*(3*3700) : Rat) * (eps/50000) < eps/2 ∧
  (10^44 : Rat) * (eps/(50000*7))^3 > 3701 := by decide +kernel
#print axioms parameter_bounds
#print axioms beta_bounds
#print axioms endpoint_margins
#print axioms affine_slope
#print axioms quadratic_slopes
#print axioms perturbation_margin
#print axioms offdiag_bounds
#print axioms schur_margin
#print axioms radial_bounds
#print axioms positivity_penalty
end WeightedBinaryGrid35
