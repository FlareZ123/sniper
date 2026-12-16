import Std
set_option maxHeartbeats 0
namespace TorusPhase15

theorem nullFactor (h R L : Int) :
  ((1-R)*h-4)*(h^2-h)+4*(h-1)^2+R*h^2-L*R*(h-2)^2 =
  (h-2)*((1-R)*h^2+h-2-L*R*(h-2)) := by grind

theorem endpointElimination (x y k : Int) :
  (16*x+x^2+y^2+4*k-2)+4*(x^2+2*x-y^2-k) =
  5*x^2+24*x-3*y^2-2 := by grind

theorem nonrealEndpoint (y : Int) :
  5*(-1 : Int)^2+24*(-1)-3*y^2-2 = -21-3*y^2 := by grind

theorem singularDerivativeNumerator (h q : Int) :
  (q-6*h)*h*(q+11*h-8)*(h-4) -
    4*(h-4)*((h-1)*h*(11*h-8)+(h-2)*(5*h-2)*(2*h-1)) +
    16*(5*h-2)^2 =
  h*((h-4)*(q^2+(5*h-8)*q)-6*(5*h-2)*(5*h^2-26*h+12)) := by grind

theorem singularExponentNumerator (h q : Int) :
  16-4*h-(q+11*h-8) = 24-15*h-q := by grind

theorem singularRootComparison (h : Int) :
  (8-5*h)^2+(5*h-8)*(8-5*h) = 0 := by grind

theorem singularConstant (a : Int) :
  -6*(5*(-a)-2)*(5*(-a)^2-26*(-a)+12) =
  6*(5*a+2)*(5*a^2+26*a+12) := by grind

#print axioms nullFactor
#print axioms endpointElimination
#print axioms nonrealEndpoint
#print axioms singularDerivativeNumerator
#print axioms singularExponentNumerator
#print axioms singularRootComparison
#print axioms singularConstant
end TorusPhase15
