import Std
namespace Fisk84Mean

theorem centeredProduct (a b d W : Rat)
    (hs : a+b+d=0) (hw : a*b+b*d+d*a = -W) :
    (1+a)*(1+b)*(1+d)=1-W+a*b*d := by grind

theorem discriminant (a b d W : Rat)
    (hs : a+b+d=0) (hw : a*b+b*d+d*a = -W) :
    (a-b)^2*(b-d)^2*(d-a)^2=4*W^3-27*(a*b*d)^2 := by grind

theorem pairDifference (a b d W : Rat)
    (hs : a+b+d=3) (hw : W=3-a*b-b*d-d*a) :
    (a-b)^2+(b-d)^2+(d-a)^2=6*W := by grind

theorem scalarDerivative (x P Q : Rat) :
  6*x*(P*x^4-3*Q*x^3-3*P*x^2+Q*x) -
  (1+x^2)*(4*P*x^3-9*Q*x^2-6*P*x+Q) =
  2*P*x^5-9*Q*x^4-16*P*x^3+14*Q*x^2+6*P*x-Q := by grind

theorem derivativeProjection (r i t P Q : Rat) :
    P*(-(r*r-i*i)+2*t*r*i)+Q*(-2*r*i-t*(r*r-i*i)) =
    -(P*(r*r-i*i)+Q*(2*r*i))+t*(P*(2*r*i)-Q*(r*r-i*i)) := by grind

-- The coefficients after conjugating the Laguerre ODE by exp(-h*w/2).
theorem centeredGauge (w c h Y Y1 Y2 : Rat) :
    w*(Y2-h*Y1+h^2*Y/4)+(c+h*w)*(Y1-h*Y/2)-(1-c*h/2)*Y =
    w*Y2+c*Y1-Y-h^2*w*Y/4 := by grind

#print axioms centeredProduct
#print axioms discriminant
#print axioms pairDifference
#print axioms scalarDerivative
#print axioms derivativeProjection
#print axioms centeredGauge
end Fisk84Mean
