import Std
namespace BellChenQuadratic85

-- A residue class meeting the integrality conditions remains integral.
theorem residue_expansion (a b c M r k z : Int)
    (hr : a*r*r+b*r+c=M*z) :
    a*(r+M*k)*(r+M*k)+b*(r+M*k)+c =
      M*(a*M*k*k+(2*a*r+b)*k+z) := by grind

-- A quadratic curve can have no bounded nonzero parameter displacement
-- and bounded square displacement simultaneously sufficiently far out.
theorem separated_parameters (m n B C : Int)
    (hB : 0 ≤ B) (hC : 0 ≤ C) (hn : B+C+1<n)
    (hd1 : -B ≤ m-n) (hd2 : m-n≤B)
    (hs1 : -C ≤ m*m-n*n) (hs2 : m*m-n*n≤C) : m=n := by
  by_cases he : m=n
  · exact he
  · have hsum : C+1 ≤ m+n := by omega
    exfalso
    by_cases hlt : m<n
    · have hp : 0 ≤ (n-m-1)*(m+n) := Int.mul_nonneg (by omega) (by omega)
      grind
    · have hp : 0 ≤ (m-n-1)*(m+n) := Int.mul_nonneg (by omega) (by omega)
      grind

theorem separated_negative_parameters (m n B C : Int)
    (hB : 0 ≤ B) (hC : 0 ≤ C) (hn : n < -(B+C+1))
    (hd1 : -B ≤ m-n) (hd2 : m-n≤B)
    (hs1 : -C ≤ m*m-n*n) (hs2 : m*m-n*n≤C) : m=n := by
  have h1 : -C ≤ (-m)*(-m)-(-n)*(-n) := by grind
  have h2 : (-m)*(-m)-(-n)*(-n) ≤ C := by grind
  have h := separated_parameters (-m) (-n) B C hB hC (by omega) (by omega) (by omega) h1 h2
  omega

-- The coefficient of k in a translated/rescaled parameter is recovered
-- from the functional annihilating the quadratic coefficient.
theorem rescaled_linear_recovery (s r u v a b c d : Rat)
    (h1 : u*a+v*c=0) (h2 : u*b+v*d=1) :
    u*((2*a*r+b)*s)+v*((2*c*r+d)*s)=s := by grind

theorem rescaled_quadratic_recovery (s u v a c : Rat)
    (h : u*a+v*c=1) : u*(a*s*s)+v*(c*s*s)=s*s := by grind

-- Theta equation and mixed-Euler reduction are independent of constants.
theorem theta_parameter_eigenvalue (a b c n : Int) :
    a*n*n+b*n+c = a*(n*n)+b*n+c := by grind

theorem eliminated_elliptic_parameter (H h1 h2 h3 h4 a : Rat)
    (he : h3+12*H*h1=a*h1)
    (he' : h4+12*h1*h1+12*H*h2=a*h2) :
    h4*h1-h3*h2+12*h1*h1*h1=0 := by grind

#print axioms residue_expansion
#print axioms separated_parameters
#print axioms separated_negative_parameters
#print axioms rescaled_linear_recovery
#print axioms rescaled_quadratic_recovery
#print axioms theta_parameter_eigenvalue
#print axioms eliminated_elliptic_parameter
end BellChenQuadratic85
