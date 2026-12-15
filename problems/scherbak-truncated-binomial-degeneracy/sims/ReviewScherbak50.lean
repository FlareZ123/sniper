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
