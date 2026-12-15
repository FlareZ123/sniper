import Std
set_option autoImplicit false
set_option maxHeartbeats 1000000
namespace NearHorizontal66
theorem cancellationCenters (a b y r : Int) :
    (r*b+y+2*a)+(r*a+y+2*b-r*(a+b))=2*(a+b+y) ∧
    (r*b+y+2*a)-(r*a+y+2*b-r*(a+b))=2*(a+(r-1)*b) := by
  constructor <;> grind
theorem leadingFive (t z : Int) : 10*t-10*(t+z) = -10*z := by grind
theorem leadingSix (t z : Int) :
    30*t^2-30*(t+z)^2 = -30*z*(2*t+z) := by grind
theorem omittedNextCoeff (e r : Int) : 1-e*(r-1)+(e+1)*r=1+e+r := by grind
theorem smallR2 (x y eta : Int) :
    x^5+y^5+(x+eta-eta)^5+(x-eta+eta)^5=3*x^5+y^5 := by grind
theorem quadraticProduct (x y : Int) :
    (x-y)*(x^2+x*y+y^2)=x^3-y^3 := by grind
#print axioms cancellationCenters
#print axioms leadingFive
#print axioms leadingSix
#print axioms omittedNextCoeff
#print axioms smallR2
#print axioms quadraticProduct
end NearHorizontal66
