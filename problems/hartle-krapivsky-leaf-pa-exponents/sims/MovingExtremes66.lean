import Std

set_option warningAsError true

namespace MovingExtremes66

-- Elementary identities used in the moving-window analysis.
-- Analytic, stochastic and spectral parts of the manuscript are not formalized.
theorem leaf_second_derivative (f l : Rat) :
    f*(f-l)*(f-l) + f*f*(f-l) = f*(f-l)*(2*f-l) := by grind

theorem riccati_complete_square (y l q : Rat) :
    y*y-l*y+l*l/4+q=(y-l/2)^2+q := by grind

theorem robin_covariance_det (x A C D : Rat) (hD : D != 0) (hx : x != 0) :
    (x*(-A+C*C/D))*(1/(x*D))-(C/D)^2 = -A/D := by
  grind

theorem critical_leaf_cross (p g : Rat) :
    (g/4)*(p/3) = g*p/12 := by grind

theorem critical_ordinary_cross (g pi2 : Rat) :
    (16*g)*(2*3)/(27*pi2*2) = 16*g/(9*pi2) := by grind

#print axioms leaf_second_derivative
#print axioms riccati_complete_square
#print axioms robin_covariance_det
#print axioms critical_leaf_cross
#print axioms critical_ordinary_cross
end MovingExtremes66
