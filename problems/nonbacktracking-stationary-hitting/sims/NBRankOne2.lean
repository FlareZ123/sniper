import Std
namespace NBRankOne2

-- Conductance minus the normalized first-neighbor term to second order.
theorem quadratic_conductance (a b k : Rat) :
    (1+a+b+(a+b)^2)-(b+2*(a+b)*b-k*b*b) =
      1+a+a*a+(k-1)*b*b := by grind

-- Sum of the deterministic and the repeated-path expectation contributions.
theorem repeated_mean_cancellation (n A B a b : Rat) :
    (n-B*a)-(1-a*b)*(n-B*a-A*b) =
      A*b+a*b*(n-B*a-A*b) := by grind

theorem stationary_coefficient (m l A a : Rat) :
    A+l*a-(m+l)*a=A-m*a := by grind

-- Endpoint variances lose their weight denominators exactly.
theorem triangle_moment_numerator (a b c : Rat) :
    (a*b)*(a*c*(1-a*c))*(b*c*(1-b*c)) =
      (a*b*c)^2*(1-a*c)*(1-b*c) := by grind

theorem cubic_moment_numerator (a b x y : Rat) :
    (a*b)*(a*y*(1-a*y))*(x*y*(1-x*y))*(x*b*(1-x*b)) =
      (a*b*x*y)^2*(1-a*y)*(1-x*y)*(1-x*b) := by grind

-- The three-product expansion used to express the averaged moment.
theorem cubic_factor (u v w : Rat) :
    (1-u)*(1-v)*(1-w)=1-u-v-w+u*v+u*w+v*w-u*v*w := by grind

-- Covariance pattern counts: connected union, with a cycle when closed.
theorem quadratic_covariance_budget (f g e v : Nat)
    (hf : f=4 ∨ f=5) (hg : g=4 ∨ g=5)
    (he : 2*e≤f+g) (hv : v≤e+1)
    (hc : f=5 ∨ g=5 → v≤e) : v≤5 := by omega

theorem cubic_covariance_budget (f g e v : Nat)
    (hf : f=6 ∨ f=7) (hg : g=6 ∨ g=7)
    (he : 2*e≤f+g) (hv : v≤e+1)
    (hc : f=7 ∨ g=7 → v≤e) : v≤7 := by omega

theorem cross_covariance_budget (f g e v : Nat)
    (hf : f=3 ∨ f=4) (hg : g=3 ∨ g=4)
    (he : 2*e≤f+g) (hv : v≤e+1)
    (hc : f=4 ∨ g=4 → v≤e) : v≤4 := by omega

#print axioms quadratic_conductance
#print axioms repeated_mean_cancellation
#print axioms stationary_coefficient
#print axioms triangle_moment_numerator
#print axioms cubic_moment_numerator
#print axioms cubic_factor
#print axioms quadratic_covariance_budget
#print axioms cubic_covariance_budget
#print axioms cross_covariance_budget
end NBRankOne2
