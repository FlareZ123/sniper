import Std
open Lean.Grind

/- Scalar algebra used in the exceptional-sphere and rational-layer
   rigidity theorems. Algebraic geometry, real differential geometry,
   degree bounds and crossing arguments are proved in prose. -/
namespace RationalRigidity61

theorem sphereDifference [Field R] (x y z a b c d e f : R)
    (h1 : (x-a)^2+(y-b)^2+(z-c)^2=1)
    (h2 : (x-d)^2+(y-e)^2+(z-f)^2=1) :
    2*((d-a)*x+(e-b)*y+(f-c)*z)=d^2+e^2+f^2-a^2-b^2-c^2 := by grind

theorem collinearSphereCenter [Field R] (t s v : R)
    (hs : s ≠ 0) (ht0 : t ≠ 0) (ht1 : t ≠ 1)
    (h1 : s-2*v=0) (h2 : t^2*s-2*t*v=0) : False := by
  have h : t*(t-1)*s=0 := by grind
  grind

theorem quadraticTwoRoots [Field R] (a b c u v w : R)
    (ha : a ≠ 0) (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w)
    (hu : a*u^2+b*u+c=0) (hv : a*v^2+b*v+c=0)
    (hw : a*w^2+b*w+c=0) : False := by
  have h1 : (u-v)*(a*(u+v)+b)=0 := by grind
  have h2 : (u-w)*(a*(u+w)+b)=0 := by grind
  have h3 : a*(u+v)+b=0 := by grind
  have h4 : a*(u+w)+b=0 := by grind
  have h5 : a*(v-w)=0 := by grind
  grind

theorem clearNorm [Field R] (a b c x y z d : R) :
    (x-d*a)^2+(y-d*b)^2+(z-d*c)^2-d^2 =
      x^2+y^2+z^2-2*d*(a*x+b*y+c*z)+d^2*(a^2+b^2+c^2-1) := by grind

theorem circleLinear [Field R] (r t l : R)
    (h2 : (2:R) ≠ 0) (hr : r ≠ 0)
    (h : t+2*r*l=t-2*r*l) : l=0 := by
  have h1 : (2:R)*(2*(r*l))=0 := by grind
  have h3 : (2:R)*(r*l)=0 := by grind
  have h4 : r*l=0 := by grind
  grind

theorem circleEqualDiag [Field R] (r a b : R)
    (hr : r ≠ 0) (h : r^2*a=r^2*b) : a=b := by
  have hh : r*r*(a-b)=0 := by grind
  grind

theorem circleOffDiag [Field R] (r l t a : R)
    (hr : r ≠ 0) (h2 : (2:R) ≠ 0)
    (h : t+2*r*r*l+a=t-2*r*r*l+a) : l=0 := by
  have hh : (2:R)*(2*(r*(r*l)))=0 := by grind
  have h3 : (2:R)*(r*(r*l))=0 := by grind
  have h4 : r*(r*l)=0 := by grind
  have h5 : r*l=0 := by grind
  grind

theorem signOfSquare [Field R] (a b : R) (h : a^2=b^2) : a=b ∨ a= -b := by
  have hh : (a-b)*(a+b)=0 := by grind
  grind

theorem discIdentity [Field R] (t k l a b r s z : R)
    (h : t=1-k*z+l*s) (hs : s^2+z^2=1)
    (hl : l=0) (hd : r*(b^2-a^2)=k^2-1) :
    t^2+r*(b^2-a^2)*s^2=(z-k)^2 := by grind

theorem radialDifference [Field R] (t u a v w : R)
    (h : 2*w=t+u-1) :
    v^2*t-2*a*v*w+a^2*u-1=v^2*t-a*v*(t+u-1)+a^2*u-1 := by grind

#print axioms sphereDifference
#print axioms collinearSphereCenter
#print axioms quadraticTwoRoots
#print axioms clearNorm
#print axioms circleLinear
#print axioms circleEqualDiag
#print axioms circleOffDiag
#print axioms signOfSquare
#print axioms discIdentity
#print axioms radialDifference
end RationalRigidity61
