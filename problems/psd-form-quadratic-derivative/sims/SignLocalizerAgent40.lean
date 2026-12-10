import Std

namespace SignLocalizer40

-- Algebra behind the rank-two localizer Schur complement.
theorem schur_pure (a b : Rat) :
    15*a*(6*b+a)-(6*a+b)^2 = 60*a*b-21*a^2+18*a*b-b^2 := by grind

theorem schur_cross (a b c : Rat) :
    15*a*(a+b+c)-(6*a+b)*(6*a+c) = -21*a^2+9*a*(b+c)-b*c := by grind

theorem determinant_scalar (a n U V : Rat) :
    a*(n^2+18*n+60)-21*a^2*U-V-a*U*V =
      a*(n+9)^2-(a*U+1)*(V+21*a) := by grind

-- Normal equations and cleared Schur complement for two levels.
theorem regression_first (k l r : Rat) :
    15*r*(l*((k+5)*r+2-k))-7*(k-1)*r*(l*(3*r-2)) =
      (r*(16-k))*l*(6*r+1) := by grind

theorem regression_second (k l r : Rat) :
    7*(k-1)*r*(l*((k+5)*r+2-k))-
      (k-1)*(3*(k-1)+4)*r*(l*(3*r-2)) =
      (r*(16-k))*(k-1)*l*(2*r+1) := by grind

theorem regression_slack (k l r : Rat) :
    (r*(16-k))*l*(l*r+2*l+4)-l*((k+5)*r+2-k)*l*(6*r+1)+
      l*(3*r-2)*(k-1)*l*(2*r+1) =
      -l*(l*(k+20)*r^2-(2*l*(k+8)+4*(16-k))*r+l*k) := by grind

-- Quadratic interpolant of 1/p, with denominators cleared.
theorem reciprocal_interpolant (p i n : Rat) :
    i*(i+1)*n-p*((i*(i+1)+(2*i+1)*n)-(2*i+1+n)*p+p^2) =
      -(p-i)*(p-i-1)*(p-n) := by grind

-- Symmetric diagonal scaling: explicit nonnegative remainders for a
-- doubly-stochastic PSD entrywise nonnegative matrix.
theorem stochastic_first (c m h t : Rat) :
    c*(m*c-1)*m*h^2+c*m*(t-h)^2+2*c*m*(m*c-1)*h*t =
      (m*c*h+(m*c-2)*t)^2+(m*c-1)*(4-m*c)*t^2 := by grind

theorem stochastic_second (c x t : Rat) :
    4*c*(1-c)*t^2+4*c^2*(x-t)^2+8*c*(1-c)*x*t =
      4*(c*x-(2*c-1)*t)^2+(1-c)*(16*c-4)*t^2 := by grind

#print axioms schur_pure
#print axioms schur_cross
#print axioms determinant_scalar
#print axioms regression_first
#print axioms regression_second
#print axioms regression_slack
#print axioms reciprocal_interpolant
#print axioms stochastic_first
#print axioms stochastic_second
end SignLocalizer40
