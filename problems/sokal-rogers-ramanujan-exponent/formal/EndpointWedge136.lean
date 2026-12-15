import Std

namespace EndpointWedge136

abbrev K : Nat := 2^24
abbrev C : Nat := 8 * 160^4 * 4^4

theorem c_exact : C = 1342177280000 := by decide

theorem newton_ratio : 2*960 < K := by decide

theorem raw_tail_ratio : 4*3^8 < K := by decide

theorem m4_ratio : 5^4 < 3*4^4 := by decide

theorem theta_factor : 10^3 < 32^2 := by decide

theorem second_derivative_bound :
    2*4*24*4^4+3*4*6*4^3+4*2*4^2 <= 12*4500 := by decide

theorem third_derivative_bound :
    4*120*4^5+2*4*24*4^4+4*6*4^3 <= 12*46000 := by decide

theorem high_tail_at_sixteen : 5120 <= 5*16^2*4 := by decide

theorem residual_budget : 64+4500+46000+2*C+5 < 3*10^12 := by decide

theorem root_ball : 6*10^12 < K^2 := by decide

theorem root_ball_domain : 8 < K^2 := by decide

theorem contraction_budget :
    2*(4756*K^2+46000*K+(88*C+10)) < K^4 := by decide

theorem exponential_error : 6*10^12+4 < 7*10^12 := by decide

theorem relative_error : 2*16*7*10^12 < K^2 := by decide

#print axioms residual_budget
#print axioms contraction_budget
#print axioms relative_error

end EndpointWedge136
