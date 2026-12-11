import Std
set_option maxHeartbeats 2000000
set_option maxRecDepth 10000
namespace BinaryGridTransition35
abbrev xl : Rat := 9063/10000
abbrev xh : Rat := 9064/10000
abbrev rl : Rat := 386/100000
abbrev rh : Rat := 388/100000
abbrev el : Rat := 95/100
abbrev eh : Rat := 96/100
abbrev p (x : Rat) : Rat := 2625*x^5+20680*x^4-450176*x^3+537600*x^2-315392*x+163840
abbrev Nl : Rat := xl^2*(16-7*xh)
abbrev Nh : Rat := xh^2*(16-7*xl)
abbrev Dl : Rat := 1024-896*xh+2480*xl^2-266*xh^3
abbrev Dh : Rat := 1024-896*xl+2480*xh^2-266*xl^3
theorem root_signs : p xl > 0 ∧ p xh < 0 ∧ 13125*xh^4+82720*xh^3-1350528*xl^2+1075200*xh-315392 < 0 := by decide +kernel
theorem ratio_bounds : 0 < Dl ∧ Dl < Dh ∧ rl < Nl/Dh ∧ Nh/Dl < rh ∧ el^2 < xl ∧ xh < eh^2 ∧ 3/1000 < el*rl ∧ eh*rh < 1/250 := by decide +kernel
theorem beta_bounds : 15/100 < (xl+(7*xl-8)*rh)/(15*xh-8) ∧ xh/(15*xl-8) < 17/100 ∧ 4/(eh*(17/100)) > 24 ∧ 4/(el*(15/100-3*rh)) < 32 ∧ el*(15/100-rh)>138/1000 := by decide +kernel
theorem dual_margins : (24 : Rat)*(83/100)^2 > eh*(1+rh) ∧ (24 : Rat)*18*(138/1000)>8 := by decide +kernel
theorem small_interval_derivative : (76 : Rat)*(9/10)^2+448*(9/10)-256-16*(92/100)*(8-7*(9/10))*(5/1000)>0 := by decide +kernel
theorem small_interval_pair_bounds : (32+6*(92/100 : Rat))*(5/1000)/8 < 1/40 ∧ (28+5*(92/100 : Rat)+4*(92/100)*(5/1000))/7 < 466/100 ∧ (9/10 : Rat)+(7*(9/10)-8)*(5/1000)>0 ∧ (28+5*(9/10 : Rat)-(92/100)/40)/7>0 := by decide +kernel
theorem small_interval_cost : (1+(5/1000 : Rat))^2+1/40<104/100 ∧ 14*(866/100 : Rat)^2+8*(92/100)*(104/100)^2+1 < 120*(89/10) ∧ (92/100 : Rat)^4/(55/10)^2<1 := by decide +kernel
theorem large_interval_pair_bounds : (260 : Rat)/250>1 ∧ (33-(268/56 : Rat))/7>0 := by decide +kernel
theorem bernstein_positive : (93267 : Rat)>0 ∧ (218478 : Rat)>0 ∧ (1144409/5 : Rat)>0 ∧ (906696/5 : Rat)>0 ∧ (764547/5 : Rat)>0 ∧ (240786 : Rat)>0 := by decide +kernel
theorem bernstein_coefficients : ([93267, 626055, -1148072, 568608, 100992, -64] : List Rat) =
 [93267,
  -5*93267+5*218478,
  10*93267-20*218478+10*(1144409/5),
  -10*93267+30*218478-30*(1144409/5)+10*(906696/5),
  5*93267-20*218478+30*(1144409/5)-20*(906696/5)+5*(764547/5),
  -93267+5*218478-10*(1144409/5)+10*(906696/5)-5*(764547/5)+240786] := by decide +kernel
#print axioms root_signs
#print axioms ratio_bounds
#print axioms beta_bounds
#print axioms dual_margins
#print axioms small_interval_derivative
#print axioms small_interval_pair_bounds
#print axioms small_interval_cost
#print axioms large_interval_pair_bounds
#print axioms bernstein_positive
#print axioms bernstein_coefficients
end BinaryGridTransition35
