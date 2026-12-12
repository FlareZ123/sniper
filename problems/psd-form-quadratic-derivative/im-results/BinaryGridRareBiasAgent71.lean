import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 2000000
namespace BinaryGridRareBiasAgent71
abbrev c : Rat := 9 / 10
abbrev alpha : Rat := 22 / 25
abbrev C : Rat := 52
abbrev beta0 : Rat := 227 / 2600
abbrev eps : Rat := 1 / 10000000
abbrev eta : Rat := 1 / 100000
abbrev D : Rat := 1 / 2500
abbrev H : Rat := 1 + c / (C * alpha)
abbrev beta (d : Rat) : Rat := beta0 + H * d
abbrev H0 (d : Rat) : Rat := 8 + c*c + C * (6*d - 2*beta d)
abbrev H1 (d : Rat) : Rat := -8 - 2*d*(c+C*alpha) + 2*C*alpha*beta d
abbrev H9 (d : Rat) : Rat := -16*c + 6*d*c*c + C*(8*(alpha-1)*(alpha-1) + d*d + 15*beta d*beta d - 12*d*beta d)
abbrev B (d : Rat) : Rat := d*C + c*c - 2*C*beta d + 3*eps*(1+d)
theorem parameter_bounds : 0 < c ∧ c < 1 ∧ 0 < alpha ∧ alpha < 1 ∧ 0 < C ∧ C < 60 ∧ 1 < H ∧ H < 11/10 ∧ 0 < beta0 ∧ beta D < 14/100 := by decide +kernel
theorem monotonicity_coefficients : C*(6-2*H)>0 ∧ 2*C*alpha*H=2*(c+C*alpha) ∧ 6*c*c+C*beta0*(30*H-12)>0 ∧ C*(1+15*H*H-12*H)>0 ∧ C*(1-2*H)+3*eps<0 := by decide +kernel
theorem endpoint_margins : H0 D + 324*eps < -187/1000 ∧ H1 D + 20*eta + 156*eps < -9/1000 ∧ H9 D + 8*(52*eta*eta+(267/25)*eta) + 156*eps < -24/10 := by decide +kernel
theorem bracket_endpoints : B 0 < 0 ∧ B D > -83/10 := by decide +kernel
theorem coefficient_norm : (97 : Rat) + C*(1+64+(14/100)^2+16+2*(14/100)+16*(14/100)) + 1000*eps < 4500 := by decide +kernel
theorem square_root_and_main_offdiag : (1+eta : Rat) < (6/5)*(6/5) ∧ 4*(6/5)*(1+9*eps) < 5 := by decide +kernel
theorem schur_margin_rectangular : 16*D*(83/10)^2/(24/10) + 8*(5*3/10000)^2/(9/1000) < 187/1000 := by decide +kernel
theorem rare_only_margin : 16*D*(83/10)^2/(24/10) < 187/1000 := by decide +kernel
theorem positivity_parameters : (2*(3*4500) : Rat)*(eps/100000) < eps/2 ∧ (10^50 : Rat)*(eps/700000)^3 > 4501 := by decide +kernel
#print axioms parameter_bounds
#print axioms monotonicity_coefficients
#print axioms endpoint_margins
#print axioms bracket_endpoints
#print axioms coefficient_norm
#print axioms square_root_and_main_offdiag
#print axioms schur_margin_rectangular
#print axioms rare_only_margin
#print axioms positivity_parameters
end BinaryGridRareBiasAgent71
