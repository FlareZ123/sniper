import Lean

/-! Finite algebra used in the approximate block-exchangeable triple theorem.
    Integer coefficients encode 27 times a degree-at-most-three polynomial
    at the grid 0,1/3,2/3,1. These are supporting finite checks, not a
    formalization of the analytic or stochastic theorem. -/
namespace RobustBlock32

def eval0 (a b c d : Int) : Int := 27*a
def eval1 (a b c d : Int) : Int := 27*a + 9*b + 3*c + d
def eval2 (a b c d : Int) : Int := 27*a + 18*b + 12*c + 8*d
def eval3 (a b c d : Int) : Int := 27*a + 27*b + 27*c + 27*d

theorem cubic_endpoint_derivative (a b c d : Int) :
    11 * eval3 a b c d - 18 * eval2 a b c d + 9 * eval1 a b c d -
      2 * eval0 a b c d = 54 * (b + 2*c + 3*d) := by
  unfold eval0 eval1 eval2 eval3
  omega

theorem finite_difference_bound (x0 x1 x2 x3 R : Int)
    (h0 : -R <= x0 ∧ x0 <= R) (h1 : -R <= x1 ∧ x1 <= R)
    (h2 : -R <= x2 ∧ x2 <= R) (h3 : -R <= x3 ∧ x3 <= R) :
    -40*R <= 11*x3 - 18*x2 + 9*x1 - 2*x0 ∧
      11*x3 - 18*x2 + 9*x1 - 2*x0 <= 40*R := by
  omega

theorem signed_split_bound (pos neg R : Int)
    (hp : 0 <= pos ∧ pos <= 20*R) (hn : -20*R <= neg ∧ neg <= 0) :
    pos - neg <= 40*R := by omega

theorem profile_sampling_budget (r : Nat) (hr : r <= 3) : r*r <= 3*r := by
  have h := Nat.mul_le_mul_right r hr
  exact h

theorem degree_mass_sum (a b c d : Int) :
    (a+b+c+d) + (a+b+c+d) + (a+b+c+d) = 3*(a+b+c+d) := by omega

#print axioms cubic_endpoint_derivative
#print axioms finite_difference_bound
#print axioms signed_split_bound
#print axioms profile_sampling_budget
#print axioms degree_mass_sum
end RobustBlock32
