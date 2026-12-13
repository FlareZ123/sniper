import Std

set_option warningAsError true

namespace RRTCrossover66

-- Algebraic identities for the normalized CT generator and pole.
-- These are auxiliary checks, not a formal probability proof.
theorem population_characteristic (e x : Rat) :
    (x-1)*(x-(e-1))-e = x*x-e*x-1 := by grind

theorem population_fixed_point (e b : Rat) (h : b*b-e*b-1=0) :
    (b-1)*(b+1)=e*b := by grind

theorem pole_location (e b c d Q : Rat)
    (hc : 2*c=1+e) (hd : 2*d=1-e)
    (hq : Q=1+2*d*b-e*b*b) :
    c*c-e*Q=(d-e*b)^2 := by grind

theorem stable_prefactor (e c z : Rat) (hc : 2*c=1+e) :
    (c-e*z)^2-(c*c-e*z)=e*e*z*(z-1) := by grind

theorem variance_numerator (e h : Rat) (hh : h=1-e) :
    e*h*h+2*e*e+e*e*h=e*(1+e) := by grind

theorem critical_cross_variance : (2:Rat)*2+5=9 := by grind

theorem critical_cross_ratio (p : Rat) : 27*p/(16*24)=9*p/128 := by grind

theorem subcritical_variance_numerator (a h : Rat) (hh : h=a-1) :
    h*h+h+2*a=a*(a+1) := by grind

#print axioms population_characteristic
#print axioms population_fixed_point
#print axioms pole_location
#print axioms stable_prefactor
#print axioms variance_numerator
#print axioms critical_cross_variance
#print axioms critical_cross_ratio
#print axioms subcritical_variance_numerator
end RRTCrossover66
