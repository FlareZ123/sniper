import Lean

namespace AwanCubicLatticeSieve96

theorem primitive_branch_index (e j : Nat) (h : 3*j < e) :
    e-e/3 ≤ 2*j+(e-3*j) := by omega

theorem deep_branch_index (e : Nat) : e-e/3 ≤ 2*((e+2)/3) := by omega

theorem determinant_exponent (e : Nat) : 2*e ≤ 3*(e-e/3) := by omega

theorem bad_prime_loss (e n : Nat) : e - (if e ≤ 2*n then 0 else e-n) ≤ 2*n := by
  split <;> omega

def binary (a b c d x y : Int) : Int := a*y^3+b*x*y^2+c*x^2*y+d*x^3

theorem homogeneous_scaling (a b c d x y g : Int) :
    binary a b c d (g*x) (g*y) = g^3 * binary a b c d x y := by
  unfold binary
  grind

theorem ratio_mod_identity (a b c d x r k z : Int) :
    binary a b c d x (r*x+k*z) - x^3*binary a b c d 1 r =
      k*z*(a*(3*r^2*x^2+3*r*x*k*z+k^2*z^2)+b*x*(2*r*x+k*z)+c*x^2) := by
  unfold binary
  grind

theorem quadratic_square (a b c u : Int) (h : a*u^2+b*u+c=0) :
    (2*a*u+b)^2 = b^2-4*a*c := by grind

#print axioms primitive_branch_index
#print axioms deep_branch_index
#print axioms determinant_exponent
#print axioms bad_prime_loss
#print axioms homogeneous_scaling
#print axioms ratio_mod_identity
#print axioms quadratic_square
end AwanCubicLatticeSieve96
