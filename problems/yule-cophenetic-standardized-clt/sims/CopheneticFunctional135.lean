import Std.Tactic

namespace CopheneticFunctional135

-- Twice the binomial coefficient C(d,2), and the ordered falling factorials.
-- An independent moment expansion for the positive composition model.
theorem choose_two_square (d : Int) :
    (d*(d-1))^2 = d*(d-1)*(d-2)*(d-3) + 4*d*(d-1)*(d-2) + 2*d*(d-1) := by grind

-- E Q^2 from the positive-composition factorial moments. The first
-- three terms are the diagonal contributions; the bracket is off-diagonal.
-- Clearing denominator (k+1)^2(k+2)(k+3) yields the variance formula.
theorem positive_composition_variance (m k : Int) :
    6*(m+k)*m*(m-1)*(m-2)*(k+1)
    + 6*(m+k)*m*(m-1)*(k+1)*(k+3)
    + (m+k)*m*(k+1)*(k+2)*(k+3)
    + (k-1)*(m*(m-1)*(m-2)*(m-3)*(k+1)
      + 2*m*(m-1)*(m-2)*(k+1)*(k+3)
      + m*(m-1)*(k+1)*(k+2)*(k+3))
    - (m+k)^2*m^2*(k+2)*(k+3)
    = (m+k)*(m+k+1)*m*(m-1)*(k-1) := by grind

-- Exact centered merge drift, using N=n(n-1)/2, mu_i=n(n-i)/(i+1).
theorem merge_mean_consistency (n k : Int) :
    n*(n-k+1)*(k+1)*(k-1) =
    n*(n-k)*(k-2)*(k+1) + n*(n-1)*(k+1) := by grind

-- h_{k-1}/h_k = 1 - 2/[k(k-1)].
theorem martingale_rescaling (k : Int) :
    (k-2)*(k+1) = k*(k-1)-2 := by grind

-- Difference of the exact variances after dividing by h_i^2.
-- V_i/h_i^2 = n(n+1)(n-i)(n-i-1)/[(i-1)(i+2)(i+3)].
theorem martingale_variance_increment (n k : Int) :
    (n-k+1)*(n-k)*(k-1)*(k+3)
    - (n-k)*(n-k-1)*(k-2)*(k+1) =
    (n-k)*(3*k*n-k^2+2*k-n-5) := by grind

-- Continuum clock derivative: -d[(1-t)^2/t^3]/dt = g(t).
theorem clock_derivative (t : Int) :
    2*t*(1-t) + 3*(1-t)^2 = (1-t)*(3-t) := by grind

-- Exact variance integrand after substituting sqrt(t)=z:
-- z^3 (1-z)/(1+z) = -z^3 + 2z^2 - 2z + 2 - 2/(1+z).
theorem terminal_integral_numerator (z : Int) :
    z^3*(1-z) = (1+z)*(-z^3+2*z^2-2*z+2)-2 := by grind

-- A second clock identity for the topology covariance in integrated form.
theorem conditional_variance_numerator (k : Int) :
    (k+2)*(k+3) = (k-1)*(k+6)+12 := by grind

-- Clearing denominators, the moment comparison used in the fourth-moment
-- martingale estimate. Algebraic identity with nonnegative squares.
theorem fourth_moment_step (x y : Int) :
    (x^2 + 4*y^2)^2 - (x^4 + 6*x^2*y^2 + 4*x*y^3 + y^4) =
    2*y^2*(x-y)^2 + 13*y^4 := by grind

-- Degree two factorial expansion of D=X+1 for two distinct groups.
theorem two_group_factorial (x y : Int) :
    (x+1)*x*(y+1)*y =
    x*(x-1)*y*(y-1)+2*x*(x-1)*y+2*x*y*(y-1)+4*x*y := by grind

-- Cleared integrand for the conditional variance fluctuation covariance.
-- t^2/(1-t) = 1/(1-t) - 1 - t.
theorem fluctuation_integral_split (t : Int) :
    t^2 = 1-(1-t)*(1+t) := by grind

#print axioms choose_two_square
#print axioms positive_composition_variance
#print axioms merge_mean_consistency
#print axioms martingale_rescaling
#print axioms martingale_variance_increment
#print axioms clock_derivative
#print axioms terminal_integral_numerator
#print axioms conditional_variance_numerator
#print axioms fourth_moment_step
#print axioms two_group_factorial
#print axioms fluctuation_integral_split

end CopheneticFunctional135
