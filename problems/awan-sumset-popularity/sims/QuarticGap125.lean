import Lean

namespace QuarticGap125

def f (x : Int) := x^4 - 10*x^2

theorem centered_difference (m r : Int) :
    f (m+r) - f (m-r) = 8*r*m*(m^2+r^2-5) := by
  unfold f
  grind

theorem gap_cubic (R S r s d u v : Int)
    (H : R*(d*u)*((d*u)^2+r^2-5) = S*(d*v)*((d*v)^2+s^2-5)) :
    d * (d^2 * (R*u^3-S*v^3) - (S*(s^2-5)*v-R*(r^2-5)*u)) = 0 := by
  grind

theorem resultant_v (R S A B u v : Int) :
    (R*B^3-S*A^3)*v^3 = A^3*(R*u^3-S*v^3) -
      R*(A*u-B*v)*((A*u)^2+(A*u)*(B*v)+(B*v)^2) := by
  grind

theorem resultant_u (R S A B u v : Int) :
    (R*B^3-S*A^3)*u^3 = B^3*(R*u^3-S*v^3) -
      S*(A*u-B*v)*((A*u)^2+(A*u)*(B*v)+(B*v)^2) := by
  grind

end QuarticGap125
