import Std

namespace ThreeCorner67

theorem cone_elimination (r A e p w h g j L M : Int)
    (hp : p*p=r*A+3*e) (ha : w*h=A+e)
    (hj : g*L*M=j*A) :
    g*(r-3)*L*M+3*j*w*h-j*p*p=0 := by grind

theorem general_cone_elimination (r A e S p w h g j L M : Int)
    (hp : p*p=r*A+S) (ha : w*h=A+e)
    (hj : g*L*M=j*A) :
    g*(r*e-S)*L*M+S*j*w*h-e*j*p*p=0 := by grind

theorem general_line_discriminant (r p w h e S l m v : Int)
    (ha : r*w*h=p*p+r*e-S)
    (hl : l*w+m*h=v*p) :
    r*(l*w-m*h)*(l*w-m*h)=(r*v*v-4*l*m)*p*p-4*l*m*(r*e-S) := by grind

theorem line_discriminant (r p w h e l m v : Int)
    (ha : r*w*h=p*p+(r-3)*e)
    (hl : l*w+m*h=v*p) :
    r*(l*w-m*h)*(l*w-m*h)=(r*v*v-4*l*m)*p*p-4*l*m*(r-3)*e := by grind

theorem two_value_discriminant (r g A p e T c d j : Int)
    (hp : p*p=r*A+3*e) (hj : g*(T-c*p)*(T-d*p)=j*A) :
    r*g*(2*T-(c+d)*p)*(2*T-(c+d)*p) -
      (r*g*(c-d)*(c-d)+4*j)*p*p = -12*e*j := by grind

theorem binary_resultant_one (a b c l m u v : Int) :
    l*l*(a*u*u+b*u*v+c*v*v) -
      (a*m*m-b*l*m+c*l*l)*v*v =
      (l*u+m*v)*(a*(l*u+m*v)+(-2*a*m+b*l)*v) := by grind

theorem binary_resultant_two (a b c l m u v : Int) :
    m*m*(a*u*u+b*u*v+c*v*v) -
      (a*m*m-b*l*m+c*l*l)*u*u =
      (l*u+m*v)*(c*(l*u+m*v)+(-2*c*l+b*m)*u) := by grind

theorem parameter_norm (A B C D E F ax ay az bx beta bz : Int)
    (ha : A*ax*ax+B*ay*ay+C*az*az+D*ax*ay+E*ax*az+F*ay*az=0) :
    let t := A*bx*bx+B*beta*beta+C*bz*bz+D*bx*beta+E*bx*bz+F*beta*bz
    let s := 2*A*ax*bx+2*B*ay*beta+2*C*az*bz+D*(ax*beta+ay*bx)+E*(ax*bz+az*bx)+F*(ay*bz+az*beta)
    let x := t*ax-s*bx
    let y := t*ay-s*beta
    let z := t*az-s*bz
    A*x*x+B*y*y+C*z*z+D*x*y+E*x*z+F*y*z=0 := by
  dsimp
  grind

theorem tangent_square (r l m v x y : Int)
    (hl : l*x+m*y=v) (ht : r*v*v=4*l*m) :
    r*(l*x-m*y)*(l*x-m*y)=4*l*m*(1-r*x*y) := by grind

-- The scaled eight local points and the product behind the line-tangent test.
def localPoints : List (Int × Int) :=
  [(6,2),(2,6),(4,3),(3,4),(-6,-2),(-2,-6),(-4,-3),(-3,-4)]

theorem local_product : localPoints.all (fun a => a.1*a.2 == 12) = true := by decide

theorem local_distinct : localPoints.Nodup := by decide

end ThreeCorner67

#print axioms ThreeCorner67.cone_elimination
#print axioms ThreeCorner67.general_cone_elimination
#print axioms ThreeCorner67.general_line_discriminant
#print axioms ThreeCorner67.line_discriminant
#print axioms ThreeCorner67.two_value_discriminant
#print axioms ThreeCorner67.binary_resultant_one
#print axioms ThreeCorner67.binary_resultant_two
#print axioms ThreeCorner67.parameter_norm
#print axioms ThreeCorner67.tangent_square
#print axioms ThreeCorner67.local_product
#print axioms ThreeCorner67.local_distinct
