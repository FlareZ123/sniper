import Std
namespace PellCatalog18

def f (x : Int) : Int := x^4 - 10*x^2

theorem pairDiff (A B : Int) :
  f (A+B) - f (A-B) = 8*A*B*(A^2+B^2-5) := by simp [f]; grind

theorem generalPair (a b c d s r : Int) :
  f (a*s+b*r)+f (c*r-d*s)-f (a*s-b*r)-f (c*r+d*s) =
  8*s*r*((a^3*b-c*d^3)*s^2-(c^3*d-a*b^3)*r^2-5*(a*b-c*d)) := by
  have h1 := pairDiff (a*s) (b*r)
  have h2 := pairDiff (c*r) (d*s)
  grind

theorem normPair (x y : Int) :
  (x^2-5)^2+(y^2-5)^2=f x+f y+50 := by simp [f]; grind

theorem binomialShift (a : Int) : f (2*a+5)+9=16*(a+1)*(a+2)*(a+3)*(a+4) := by simp [f]; grind

theorem pellStep (P Q u v w s r : Int)
    (hdet : u*u-v*w=1) (hbalance : P*v=Q*w) :
    P*(u*s+v*r)^2-Q*(w*s+u*r)^2=P*s^2-Q*r^2 := by grind

theorem laurentSquare (a b t : Int) : (a*t^2+b)^2-5*t^2 = a^2*t^4+(2*a*b-5)*t^2+b^2 := by grind

theorem shiftedDiscriminant (a b : Int) : ((2*a*b-5)+5)^2 = 4*(a^2)*(b^2) := by grind

theorem discriminantReal (a b c d : Int) :
  (2*a*b-5)^2-(2*c*d-5)^2-4*(a^2*b^2-c^2*d^2) = -20*(a*b-c*d) := by grind

theorem discriminantImag (a b c d : Int) :
  2*(2*a*b-5)*(2*c*d-5)-4*(a^2*d^2+c^2*b^2) = -4*(a*d-b*c)^2-20*(a*b+c*d)+50 := by grind

theorem lossNumerators (p : Int) :
    (p^4-p+1)-(p^4-2*p+1)=p ∧
    p*(p^4-p+1)-(p^5-3*p^2+p+1)=2*p^2-1 := by constructor <;> grind

theorem minkowskiL (D a b c d : Int) :
  (D*a*a+b*b)*(D*c*c+d*d)-4*D*a*b*c*d =
  (D*a*a-b*b)*(D*c*c-d*d)+2*D*(a*d-b*c)^2 := by grind

theorem reflectionCondition (D U V J C : Int) :
  (U^2-V^2)*(C*U-10*D)*(C*V-10*D) +
  (U*V+2*D*J^2)*((C*V-10*D)^2-(C*U-10*D)^2) =
  -2*D*(U-V)*((U+V)*J^2*C^2+5*(U^2+V^2-4*D*J^2)*C-50*D*(U+V)) := by grind

#print axioms pairDiff
#print axioms generalPair
#print axioms normPair
#print axioms binomialShift
#print axioms pellStep
#print axioms laurentSquare
#print axioms shiftedDiscriminant
#print axioms discriminantReal
#print axioms discriminantImag
#print axioms lossNumerators
#print axioms minkowskiL
#print axioms reflectionCondition
end PellCatalog18
