import Std

set_option maxHeartbeats 4000000

namespace EllipseObstacle84

-- Algebraic identities for the compactified outer kernel.
theorem outer_minus (r t u : Rat) :
  (1-t*u)^2+t^2*r^2*(1+u)^2 - ((1-u)^2+r^2*(1+t*u)^2) =
  (1-t)*(u*(2-(1+t)*u)-r^2*(1+t+2*t*u)) := by grind

theorem outer_plus (r t u : Rat) :
  (1+t*u)^2+t^2*r^2*(1-u)^2 - ((1+u)^2+r^2*(1-t*u)^2) =
  (1-t)*(-u*(2+(1+t)*u)-r^2*(1+t-2*t*u)) := by grind

theorem outer_diff (r t u : Rat) :
  (1+u)^2+r^2*(1-t*u)^2 - ((1-u)^2+r^2*(1+t*u)^2) =
  4*u*(1-t*r^2) := by grind

theorem outer_reflected_diff (r t u : Rat) :
  (1+t*u)^2+t^2*r^2*(1-u)^2 - ((1-t*u)^2+t^2*r^2*(1+u)^2) =
  4*t*u*(1-t*r^2) := by grind

theorem forcing_rationalization (a p : Rat) :
  (1+(2*a^2-1)*p^2)^2*(a^2+p^2) -
  (p*(p^2+2*a^2-1))^2*(1+a^2*p^2) =
  a^2*(1-p^2)*(1+p^2)^3 := by grind

theorem outer_factor (t C D : Rat) :
  (C+(1-t)*D)-t^2*C=(1-t)*((1+t)*C+D) := by grind

-- Cross-multiplied divided differences, using positive square roots X,Y,Z.
theorem first_difference (X Y : Rat) :
  (Y^3-X^3)*(X+Y)=(Y^2-X^2)*(X^2+X*Y+Y^2) := by grind

theorem halfpower_second_difference (X Y Z : Rat) :
  Y*Z*(Y+Z)-X*Y*(X+Y) = (Z-X)*Y*(X+Y+Z) := by grind

theorem second_difference (X Y Z : Rat) :
  (Y^2+Y*Z+Z^2)*X^3*(X+Y) -
  (X^2+X*Y+Y^2)*Z^3*(Y+Z) =
  (X-Z)*(
    (X+Y+Z)*Y^2*Z^2 + X*Z^2*(X+Y)*(X+Z) +
    X*Y*(X+Y)*(Y+Z)*(X+Z)) := by grind

#print axioms outer_minus
#print axioms outer_plus
#print axioms outer_diff
#print axioms outer_reflected_diff
#print axioms forcing_rationalization
#print axioms outer_factor
#print axioms first_difference
#print axioms halfpower_second_difference
#print axioms second_difference
end EllipseObstacle84
