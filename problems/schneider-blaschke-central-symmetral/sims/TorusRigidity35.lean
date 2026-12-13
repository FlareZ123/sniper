import Std
set_option maxHeartbeats 0
namespace TorusRigidity35

def nR (h : Int) := 4*h^5 - 16*h^4 + 12*h^3 - 4*h^2
def n0 (h : Int) := 11*h^5 - 54*h^4 + 86*h^3 - 70*h^2 + 27*h - 4

theorem firstBarrierNumerator (h R : Int) :
  let U := -h^2+4*h-1
  let D := (R-1)*h+2
  let W := (2*h-1)^2+R*h^2
  (-U)*D*(-U*(2*h-1)+2*W)+(2-h)*(W*(U-2*R*(h-1)^2)+U*D*h*(1-2*h)) = R*(R*nR h+n0 h) := by
  simp [nR,n0]
  grind

theorem negativeRTransform (v : Int) :
  4*(1+v)^5-16*(1+v)^4*(2+v)+12*(1+v)^3*(2+v)^2-4*(1+v)^2*(2+v)^3 =
  -4*(v+1)^2*(v^3+4*v^2+5*v+3) := by grind

theorem negative0Transform (v : Int) :
  11*(1+v)^5-54*(1+v)^4*(2+v)+86*(1+v)^3*(2+v)^2-70*(1+v)^2*(2+v)^3+27*(1+v)*(2+v)^4-4*(2+v)^5 =
  -4*v^5-24*v^4-58*v^3-72*v^2-39*v-9 := by grind

theorem secondBarrierPolynomial (h R : Int) :
  R*(4*h-1)+4*(R-1)*((2*h-1)^2+R*h^2) =
    4*(R-1)*(R+4)*h^2+(16-12*R)*h+3*R-4 := by grind

theorem secondBarrierDiscriminant (R : Int) :
  (16-12*R)^2-4*(4*(R-1)*(R+4))*(3*R-4) = -16*R^2*(3*R-4) := by grind

theorem angularMinor (t b s : Int) :
  (t*s-4*b)*(-t*s)-4*b^2 = -(t*s-2*b)^2 := by grind

#print axioms firstBarrierNumerator
#print axioms negativeRTransform
#print axioms negative0Transform
#print axioms secondBarrierPolynomial
#print axioms secondBarrierDiscriminant
#print axioms angularMinor
end TorusRigidity35
