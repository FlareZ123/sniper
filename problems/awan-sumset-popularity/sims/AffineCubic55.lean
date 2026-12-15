import Lean
open Lean
namespace AffineCubic55

def sec (x u : Int) : Int := 4*x^3 + 6*x^2*u + 4*x*u^2 + u^3

theorem secant_cleared (x u : Int) : (x+u)^4-x^4 = u*sec x u := by
  unfold sec
  grind

theorem secant_difference (x u v : Int) :
  sec x u - sec x v = (u-v)*(6*x^2+4*x*(u+v)+u^2+u*v+v^2) := by
  unfold sec
  grind

theorem secant_sos (x u v : Int) :
  12*(6*x^2+4*x*(u+v)+u^2+u*v+v^2) =
  8*(3*x+u+v)^2 + (u+v)^2 + 3*(u-v)^2 := by grind

theorem quartic_quotient (x y : Int) :
  x^4-y^4=(x-y)*(x^3+x^2*y+x*y^2+y^3) := by grind

theorem roots_leading (a b : Int) :
  (a-b)^2-(a^2+b^2) = -2*a*b := by grind

#print axioms secant_cleared
#print axioms secant_difference
#print axioms secant_sos
#print axioms quartic_quotient
#print axioms roots_leading
end AffineCubic55
