import Std

namespace AnalyticCorrection55

-- Algebraic numerator behind the splitting deficit for g(t)=t^2/(1+t).
theorem deficit_numerator (t a : Rat) :
    (2+t)*(1+t+a*t*t) - (2+t)*(1+t) = a*t*t*(2+t) := by
  grind

-- Rational inequalities used after bounding exp(c) by 1/(1-c).
theorem small_frequency_margin :
    (2 : Rat) * (1/1000) * (1000/999) < 1/16 := by grind

theorem large_frequency_margin :
    (6 : Rat) * (1/1000) * (1000/999) < 1/20 := by grind

theorem sinc_uniform_margin :
    (7 : Rat)/8 * (1000/999) < 9/10 := by grind

theorem sinc_taylor_margin :
    (1 : Rat)/6 - 4/120 > 1/8 := by grind

theorem sinc_one_margin :
    (1 : Rat) - 1/6 + 1/120 < 7/8 := by grind

theorem variance_initial_margin :
    ((4 : Rat)/3 - (22/7)*(22/7)/8)/2 > 1/1000 := by grind

#print axioms deficit_numerator
#print axioms small_frequency_margin
#print axioms large_frequency_margin
#print axioms sinc_uniform_margin
#print axioms sinc_taylor_margin
#print axioms sinc_one_margin
#print axioms variance_initial_margin

end AnalyticCorrection55
