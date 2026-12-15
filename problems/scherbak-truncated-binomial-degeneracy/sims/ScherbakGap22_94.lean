import Lean
namespace ScherbakGap22_94
set_option maxHeartbeats 0

def den (a h : Int) := 2*a*h+3*a+5*h+9
def k (a : Int) := (a+2)*(a+4)

theorem ratio_difference (a h : Int) :
    (h+3)*(a+3)-(h+1)*(a+1)=2*(a+h+4) := by grind

theorem two_step_difference (a h : Int) :
    (h+3)*(h+2)*(a+3)*(a+4)-(h+1)*h*(a+1)*(a+2)=
      2*(a+h+4)*den a h := by unfold den; grind

theorem quadratic_constant (a h : Int) :
    (h+3)*den a h-(h+3)*(h+2)*(a+4)=(h+1)*(h+3)*(a+1) := by
  unfold den
  grind

theorem quadratic_discriminant (a h : Int) :
    (den a h)^2-4*(h+1)*(h+3)*k a =
      -(a+h+5)*(4*a*h+3*a+7*h+3) := by
  unfold den k
  grind

theorem squared_radius_margin (a h : Int) :
    (h+3)*(a+4)-(h+1)*(a+2)=2*a+2*h+10 := by grind

theorem reciprocal_margin (a h : Int) :
    (a+2)*(h+4)*(h+5)-(h+3)*((a+1)*h+6*a+4)=2*a+h^2+11*h+28 := by grind

theorem two_u_difference (a h : Int) :
    2*a*(h+5)-(a-1)*(h+4)=(a+1)*h+6*a+4 := by grind

theorem u_difference (d m : Int) :
    (m+1)*(d-m)-m*(d-m-1)=d := by grind

theorem previous_u_difference (d m : Int) :
    m*(d-m+1)-(m-1)*(d-m)=d := by grind

theorem sandwich_margin (d m a : Int) (hm : 0 ≤ m) (ha : m+1 ≤ a)
    (hd : a < d) :
    (d-a)*(m+1) < (d-m+1)*a := by
  have hp : 0 ≤ (a-m-1)*d := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms ratio_difference
#print axioms two_step_difference
#print axioms quadratic_constant
#print axioms quadratic_discriminant
#print axioms squared_radius_margin
#print axioms reciprocal_margin
#print axioms two_u_difference
#print axioms u_difference
#print axioms previous_u_difference
#print axioms sandwich_margin
end ScherbakGap22_94
