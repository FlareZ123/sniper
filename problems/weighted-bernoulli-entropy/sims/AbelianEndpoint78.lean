import Std.Tactic

set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace AbelianEndpoint78

-- The exact grouped binomial curvature ratio before logarithms.
theorem binom_ratio_num (i m : Rat) :
    (i+2)*(m-i) = (i+1)*(m-i-1)+m+1 := by grind

theorem binom_ratio_den (i m : Rat) :
    (i+1)*(m-i-1) - (m-1) = i*(m-2-i) := by grind

-- Nonnegative k>=2 score at the small-rate endpoint.
theorem score_rewrite (k n p q x : Rat) (hq : q=1-p) (hx : x=n*p) :
    k*(k-1)*q*q-2*k*(n-k)*p*q+(n-k)*(n-k-1)*p*p
      = k*(k-1)-2*(x-p)*k+x*(x-p) := by grind
theorem score_incr (k x p : Rat) :
    ((k+1)*k-2*(x-p)*(k+1)+x*(x-p))-
      (k*(k-1)-2*(x-p)*k+x*(x-p)) = 2*(k-x+p) := by grind

-- Clearing denominators in the binary-event Fisher decomposition.
theorem fisher_split (P s c : Rat) :
    (c*P-s)^2 = s^2*(1-P)+(c-s)^2*P-c^2*P*(1-P) := by grind
theorem slope_numerator (P s x : Rat) :
    (2-x)*P-s = (1-x)*s+(2-x)*(P-s) := by grind

-- Scaled derivative numerator after clearing the denominator.
theorem fisher_derivative_identity (P s c : Rat) :
    2*c*(c*P-s)*P*(1-P)-(c*P-s)^2*(1-2*P)
      = (c-s)^2*P^2-s^2*(1-P)^2 := by grind
theorem slope_floor : (2-(1/2:Rat))^2-1 > 2*(1/2:Rat) := by decide +kernel
theorem exp_lower : (1+1+1/2+1/6+1/24+1/120:Rat) > 2000/737 := by decide +kernel

def lowerExp (a : Rat) : Rat := 1-a+a^2/2-a^3/6

def fisherEndpoint (a : Rat) : Rat := (1-a)^2*lowerExp a/(1-a*lowerExp a)

theorem endpoint_five_twelfths :
    fisherEndpoint (5/12) - (737/1000)*(5/12) = (104521/72240800:Rat) := by decide +kernel
theorem endpoint_two_fifths :
    fisherEndpoint (2/5) - (737/1000)*(2/5) = (117599/3432500:Rat) := by decide +kernel
theorem five_twelfths_margin : (104521/72240800:Rat) > 1/700 := by decide +kernel
theorem two_fifths_margin : (117599/3432500:Rat) > 1/30 := by decide +kernel
theorem five_twelfths_scaled : (1-(5/12:Rat)/2)/700 > 1/900 := by decide +kernel
theorem two_fifths_scaled : (1-(2/5:Rat)/2)/30 > 1/40 := by decide +kernel

#print axioms binom_ratio_num
#print axioms binom_ratio_den
#print axioms score_rewrite
#print axioms score_incr
#print axioms fisher_split
#print axioms slope_numerator
#print axioms fisher_derivative_identity
#print axioms slope_floor
#print axioms exp_lower
#print axioms endpoint_five_twelfths
#print axioms endpoint_two_fifths
#print axioms five_twelfths_margin
#print axioms two_fifths_margin
#print axioms five_twelfths_scaled
#print axioms two_fifths_scaled
end AbelianEndpoint78
