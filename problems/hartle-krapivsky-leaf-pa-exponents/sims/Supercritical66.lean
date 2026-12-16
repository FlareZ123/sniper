import Std

set_option warningAsError true

namespace Supercritical66

-- Algebraic cores only; no claim to a formalized stochastic or asymptotic proof.
theorem drift_cancellation (a h L : Rat) (hh : h = 1-a) :
    h*(L+a) - ((L+a)-a*L) = -(a*a) := by grind

theorem bracket_identity (a h L : Rat) (hh : h = 1-a) :
    (h-1)^2*(L+a)+a*L = a*(a+1)*L+a^3 := by grind

theorem root_linear_coefficient (a h : Rat) (hn : h != 0) :
    h*(-a/h) = -a := by grind

theorem root_quadratic_coefficient (a h : Rat) (hn : h != 0) :
    h*(-a/(2*h)-a*a/h^3)+(-a/h)^2 = -a/2 := by grind

theorem log_q_linear (a h : Rat) (hh : h = 1-a) (hn : h != 0) :
    1+a/h = 1/h := by grind

theorem gamma_shift_coefficient (a b h K p : Rat) (hh : h != 0) (hK : K != 0) :
    2*a*(b+a*h/2)*(p*b/K)/h^3 = p*(2*a*(b+a*h/2)*b/(K*h^3)) := by grind

theorem scaled_bracket (K h b : Rat) (hK : K != 0) (hh : h != 0) (hb : b != 0) :
    K*(K*h^3)/(K*h/b)^2 = b*b*h := by grind

theorem variance_coeff (g rho e : Rat) (hr : rho != 0) (he : e != 0) (hg : g != 0) :
    2*g*g/(g*rho/e) = 2*g*e/rho := by grind

#print axioms drift_cancellation
#print axioms bracket_identity
#print axioms root_linear_coefficient
#print axioms root_quadratic_coefficient
#print axioms log_q_linear
#print axioms gamma_shift_coefficient
#print axioms scaled_bracket
#print axioms variance_coeff
end Supercritical66
