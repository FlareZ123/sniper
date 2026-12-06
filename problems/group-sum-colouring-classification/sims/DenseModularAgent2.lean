import Std

namespace DenseModularAgent2

-- Literal lift multiplication and second moments.
theorem lift_product (p u v a b : Int) :
    (u+p*a)*(v+p*b) = u*v+p*(u*b+v*a+p*a*b) := by grind

theorem square_shift (a e : Int) : (a+e)^2 = a^2+2*e*a+e^2 := by grind

theorem mixed_shift (a b e : Int) : (a+e)*b=a*b+e*b := by grind

def ev (p a b c : Int) : Int := a+p*b+p^2*c

theorem truncated_mul (p a b c x y z : Int) :
    ev p a b c * ev p x y z - ev p (a*x) (a*y+b*x) (a*z+b*y+c*x)
      = p^3*(b*z+c*y+p*c*z) := by
  unfold ev
  grind

-- Mod p^2, shifting the exponent quotient by p*s changes the divided
-- quadratic Hensel polynomial by precisely p*s*B modulo p^2.
-- We work with twice the polynomial to avoid integer division.
def poly2 (p A B C t : Int) : Int := 2*A+2*B*t+p*C*t*(t-1)

theorem hensel_shift (p A B C t s : Int) :
    poly2 p A B C (t+p*s)-poly2 p A B C t-2*p*s*B
      = p^2*(C*s*(2*t+p*s-1)) := by
  unfold poly2
  grind

-- The remainder in the cubic lift formula for the binomial shift of a unit.
theorem lift_cubic_two (p f : Int) : (1+p*f)^2 = 1+2*p*f+p^2*f^2 := by grind

end DenseModularAgent2

#print axioms DenseModularAgent2.lift_product
#print axioms DenseModularAgent2.square_shift
#print axioms DenseModularAgent2.mixed_shift
#print axioms DenseModularAgent2.truncated_mul
#print axioms DenseModularAgent2.hensel_shift
#print axioms DenseModularAgent2.lift_cubic_two
