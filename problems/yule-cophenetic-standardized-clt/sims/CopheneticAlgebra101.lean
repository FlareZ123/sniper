import Lean

namespace CopheneticAlgebra101

theorem falling_sq (x : Int) :
    (x*(x-1))^2 = x*(x-1)*(x-2)*(x-3) + 4*x*(x-1)*(x-2) + 2*x*(x-1) := by grind

-- The variance identity after clearing (k+1)^2(k+2)(k+3).
theorem composition_variance (m k : Int) :
    (k+5)*m*(m-1)*(m-2)*(m-3)*(k+1)
    + 6*m*(m-1)*(m-2)*(k+1)*(k+3)
    + m*(m-1)*(k+1)*(k+2)*(k+3)
    - (m*(m-1))^2*(k+2)*(k+3)
    = (m+k)*(m+k+1)*m*(m-1)*(k-1) := by grind

theorem martingale_factor (k : Int) :
    k*(k-1)-2 = (k-2)*(k+1) := by grind

theorem mean_square_ratio (k : Int) :
    (k+2)*(k+3) = (k-1)*(k+6)+12 := by grind

theorem increment_variance (t : Int) :
    (2-t)^2 - 1 = (1-t)*(3-t) := by grind

theorem variance_derivative_numerator (t : Int) :
    2*t*(1-t) + 3*(1-t)^2 = (1-t)*(3-t) := by grind

theorem integrand_simplification (u : Int) :
    (1-u)*(1+u) = 1-u^2 := by grind

theorem integral_division (u : Int) :
    u^3 = (1+u)*(u^2-u+1)-1 := by grind

#print axioms falling_sq
#print axioms composition_variance
#print axioms martingale_factor
#print axioms mean_square_ratio
#print axioms increment_variance
#print axioms variance_derivative_numerator
#print axioms integrand_simplification
#print axioms integral_division

end CopheneticAlgebra101
