import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind
namespace Agent24UniformTransition

variable {K : Type} [Field K]

-- Squared denominator/log-derivative comparison for the signed cut.
theorem denominator_square (x c : K) :
    (1-2*c*x+x*x)^2-(1-c*c)*(x*x-1)^2 =
      (c*(x*x+1)-2*x)^2 := by grind

-- The elementary two-moment normalization for Gamma(N+1,N/v).
theorem centered_second_numerator (n : K) :
    (n+1)*(n+2)-2*n*(n+1)+n*n = n+2 := by grind

theorem centered_fourth_numerator (n : K) :
    (n+1)*(n+2)*(n+3)*(n+4)-4*n*(n+1)*(n+2)*(n+3)
      +6*n*n*(n+1)*(n+2)-4*n*n*n*(n+1)+n^4 =
    3*n*n+26*n+24 := by grind

-- Stationarity cancels the f'' contribution to the signed Laplace value.
-- d is N(v-r), f1=f'(r), f2=f''(r). Denominators cleared by 2.
theorem stationary_value (r d f1 f2 : K)
    (h : 2*(r+1)*f1*(d+r)+r*r*(2*f1+(r+1)*f2)=0) :
    (r+1)*(2*f1*(d+r)+r*r*f2) = -2*r*r*f1 := by grind

-- Shift coefficient kappa with f''/f' = 2w'/w + (alpha-1)/r.
-- Here ell=r*w'/w. A denominator-free characterization.
theorem shift_coefficient (r alpha ell kappa : K)
    (h : 2*(r+1)*kappa = 2*(r+1)+2*r+2*(r+1)*ell+(r+1)*(alpha-1)) :
    2*(r+1)*(kappa-ell) = (r+1)*(alpha+1)+2*r := by grind

-- The gamma ratio envelope's log-convex cross multiplication.
-- A(n)=(2m-2k)(2m-2k-1) is decreasing as k increases.
theorem ratio_denominator_decrease (n : Int) (hn : n >= 2) :
    (n-2)*(n-3) < n*(n-1) := by
  have h : n*(n-1)-(n-2)*(n-3)=4*n-6 := by grind
  omega

-- Exact cross-multiplied margins, all denominators positive.
theorem scalar_margins :
    (6 : Int) > 5 ∧ 200 > 126 ∧ 4200 < 4950 ∧
    125+36+4 < 168 ∧ 3*59*(79-44) > 77*79 ∧
    9*27*19*8 > 47*10*74 := by decide

#print axioms denominator_square
#print axioms centered_second_numerator
#print axioms centered_fourth_numerator
#print axioms stationary_value
#print axioms shift_coefficient
#print axioms ratio_denominator_decrease
#print axioms scalar_margins
end Agent24UniformTransition
