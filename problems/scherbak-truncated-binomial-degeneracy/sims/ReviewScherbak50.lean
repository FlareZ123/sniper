import Lean

def quadLeft (r e D : Int) := (r + 2*e)^2 * (D-r-e-1)
def quadRight (r e D : Int) := 4*e*(r+e+1)*(D-r-e)

theorem two_hole_quadratic_reduction (r e D : Int) :
    quadLeft r e D = quadRight r e D ↔
      r^2*(D-r-1) = e*(r^2+4*D) := by
  dsimp [quadLeft, quadRight]
  constructor <;> intro h <;> grind

theorem two_hole_divisor_factorization (r e D : Int)
    (h : r^2*(D-r-1) = e*(r^2+4*D)) :
    (r^2-4*e)*(4*D+r^2) = r^2*(r+2)^2 := by
  grind

theorem cubic_discriminant_factorization (s : Int) :
    (2*s^2)^2*(s^3-1) = 4*((s^2+s+1)*(s^2-s))*s^3 := by
  grind

theorem cubic_normalized_quadratic (s : Int) :
    (s^2+s+1)+(s^2-s)-1 = 2*s^2 := by grind

theorem cubic_product (s : Int) :
    (s^2+s+1)*(s^2-s) = s*(s^3-1) := by grind

theorem cubic_threshold_exact (s g : Int) :
    (s^3+s^2+s-g) - (2*s+s*(s-1)) = s^3-g := by grind

theorem cubic_threshold_bound (s g : Int)
    (h : (s-1)^3 < g) :
    s^3+s^2+s-g <= 4*s^2-2*s := by grind

theorem divisor_factorization_reverse (r e D : Int)
    (h : (r^2-4*e)*(4*D+r^2) = r^2*(r+2)^2) :
    r^2*(D-r-1) = e*(r^2+4*D) := by
  grind

#print axioms two_hole_quadratic_reduction
#print axioms two_hole_divisor_factorization
#print axioms cubic_discriminant_factorization
#print axioms cubic_threshold_bound


theorem ratio_family_h_identity (a b t : Int) :
    (2*a*t)^2 - 4*(a*(a-b)*t^2) = 4*a*b*t^2 := by grind

theorem ratio_family_divisor_identity (a b t : Int) :
    (4*a*b*t^2) * (4*a*(a*t+1)^2) =
      b*((2*a*t)^2*(2*a*t+2)^2) := by grind

theorem ratio_family_D_identity (a b t : Int) :
    (4*a*b*t^2) * (4*a*(a*(a-b)*t^2+2*a*t+1)) =
      b*((2*a*t)^2*(2*a*t+2)^2 -
        (4*a*b*t^2)*(2*a*t)^2) := by grind

theorem ratio_family_margin_identity (a b t : Int) :
    a*(a*(a-b)*t^2+2*a*t+1) -
      b*(a*(a-b)*t^2+2*a*t+2) =
        a*(a-b)^2*t^2+2*a*(a-b)*t+a-2*b := by grind

#print axioms ratio_family_h_identity
#print axioms ratio_family_divisor_identity
#print axioms ratio_family_D_identity
#print axioms ratio_family_margin_identity


theorem tau2_le_tau3_factorization (a : Int) :
    (a+1)*(a+2)-2*(2*a+1) = a*(a-1) := by grind

theorem tau3_square_le_tau9_factorization (a : Int) :
    (a+3)*(a+4)*(a+5)*(a+6)*(a+7)*(a+8) -
      10080*(a+1)*(a+2) =
        a*(a-1)*(a^4+34*a^3+479*a^2+3614*a+5688) := by grind

theorem tau3_submultiplicative_factorization (a b : Int) :
    (a+1)*(a+2)*(b+1)*(b+2) -
      2*(a+b+1)*(a+b+2) =
        a*b*(a*b+3*a+3*b+5) := by grind

#print axioms tau2_le_tau3_factorization
#print axioms tau3_square_le_tau9_factorization
#print axioms tau3_submultiplicative_factorization
