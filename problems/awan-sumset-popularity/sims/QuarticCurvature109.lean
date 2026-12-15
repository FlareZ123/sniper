import Lean

namespace QuarticCurvature109

def p (v e : Int) := 8*v^4-20*e*v^2+(1-5*e)^2
def dp (v e : Int) := 32*v^3-40*e*v
def ddp (v e : Int) := 96*v^2-40*e
def dddp (v : Int) := 192*v

theorem radical_third_numerator (v e : Int) :
    4*(p v e)^2*dddp v - 6*p v e*dp v e*ddp v e + 3*(dp v e)^3 =
      -384*v*(25*e^2-20*e+2)*(8*v^4-(1-5*e)^2) := by
  unfold p dp ddp dddp
  grind

theorem endpoint_second_numerator (e : Int) :
    -176*4*(3-5*e)^3 + 27*(2*p 1 e*ddp 1 e-(dp 1 e)^2) =
      -400*e*(27+18*e-85*e^2) := by
  unfold p dp ddp
  grind

theorem completed_curve (u v : Int) :
    (u^2+3*v^2-5+8*u^2-10)^2 =
      9*(8*u^4-20*u^2+((u^2+3*v^2-5)^2-4*v^2*(2*v^2-5))) := by
  grind

theorem level_gap (u v : Int) :
    (u^2+3*v^2-5)^2-4*v^2*(2*v^2-5) =
      (u^2-5)^2+v^2*(6*u^2+v^2-10) := by
  grind

def det3 (a b c x y z : Int) := (c-b)*x-(c-a)*y+(b-a)*z

theorem det_quadratic (a b c : Int) :
    det3 a b c (a^2) (b^2) (c^2) = (b-a)*(c-b)*(c-a) := by
  unfold det3
  grind

theorem det_cubic (a b c : Int) :
    det3 a b c (a^3) (b^3) (c^3) = (b-a)*(c-b)*(c-a)*(a+b+c) := by
  unfold det3
  grind

theorem rational_shift (a b c x y z : Int) :
    det3 a b c (9*x-16*a^2) (9*y-16*b^2) (9*z-16*c^2) =
      9*det3 a b c x y z-16*(b-a)*(c-b)*(c-a) := by
  unfold det3
  grind

theorem exact_band_constant : (16880 : Nat) < 4^8 := by decide

#print axioms radical_third_numerator
#print axioms endpoint_second_numerator
#print axioms completed_curve
#print axioms level_gap
#print axioms det_quadratic
#print axioms det_cubic
#print axioms rational_shift
#print axioms exact_band_constant

end QuarticCurvature109
