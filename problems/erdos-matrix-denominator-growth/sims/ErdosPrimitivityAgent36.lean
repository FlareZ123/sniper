import Std

/-! Algebraic components of the exact primitivity and comparison criteria.
Integer polynomial identities apply after reduction to arbitrary finite fields.
The manuscript supplies finite-field order arguments, linear algebra and real inequalities.
-/
namespace ErdosPrimitivityAgent36

theorem cassiniStep (a p q : Int) :
    (a*q-p)^2-a*q*(a*q-p)+q^2 = q^2-a*p*q+p^2 := by grind

theorem cassiniZ (a p q : Int) (h : q^2-a*p*q+p^2=1) :
    (a+2)*p*q=(p+q)^2-1 := by grind

theorem sumStep (a p q f g : Int)
    (hf : (a-2)*f=q-(a-1)*p-1)
    (hg : (a-2)*g=q-p-1) :
    (a-2)*g=(a*q-p)-(a-1)*q-1 ∧
    (a-2)*(g+q)=(a*q-p)-q-1 := by grind

theorem signedMinus (y A B C : Int) :
    (1-y)*(3-2*A+B)-(2-y)*(1-A+B-C)
    = 1-2*y+y*A-B+(2-y)*C := by grind

theorem signedPlus (y A B C : Int) :
    (1+y)*(3+2*A+B)-(2+y)*(1+A+B+C)
    = 1+2*y+y*A-B-(2+y)*C := by grind

theorem signedDifference (y A B C : Int) :
    (1-2*y+y*A-B+(2-y)*C) - (1+2*y+y*A-B-(2+y)*C)
    = 4*(C-y) := by grind

theorem cubicAtY (y u v w : Int) :
    (y-u)*(y-v)*(y-w) = y^3-(u+v+w)*y^2+(u*v+u*w+v*w)*y-u*v*w := by grind

theorem a2det (u v w : Int) :
    (2*u+1)*(2*v+1)*(2*w+1)
      -u*(2*v+1)*(2*w+1)-v*(2*u+1)*(2*w+1)-w*(2*u+1)*(2*v+1)
      = 1+u+v+w-4*u*v*w := by grind

theorem a2compatibility (l z inv : Int) (hz : z=2*l+1) (hi : z*inv=1) :
    8*l^3*inv=4*l^2-2*l+1-inv := by grind

-- The derivatives of Z_j at a=2 are j(j+1)(2j+1)/6.
theorem derivativeStep (j : Int) :
    (j+1)*(j+2)*(2*j+3) = 6*(2*j+1)+2*j*(j+1)*(2*j+1)-(j-1)*j*(2*j-1) := by grind

-- Exactly the coefficient needed for the estimate C*x^3 < 1.
theorem coefficientBoundIdentity (x : Rat) :
    1+x^2-(1-x)^2*(x^6+2*x^5+2*x^3+2*x+1)
      = x^2*(4*(1-x)+4*x^2*(1-x)+x^4*(3-x^2)) := by grind

theorem symmetricQuadratic (u v w : Int) :
    (u+v+w)^2+2*(u+v+w)*(u*v*w)-(u*v+u*w+v*w)^2-2*(u*v+u*w+v*w)
      = u^2+v^2+w^2-u^2*v^2-u^2*w^2-v^2*w^2 := by grind

#print axioms cassiniStep
#print axioms cassiniZ
#print axioms sumStep
#print axioms signedMinus
#print axioms signedPlus
#print axioms signedDifference
#print axioms cubicAtY
#print axioms a2det
#print axioms a2compatibility
#print axioms derivativeStep
#print axioms coefficientBoundIdentity
#print axioms symmetricQuadratic
end ErdosPrimitivityAgent36
