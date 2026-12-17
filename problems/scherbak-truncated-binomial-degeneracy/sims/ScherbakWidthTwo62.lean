import Std
namespace ScherbakWidthTwo62
theorem delta_factor (d r h v : Int) :
  (2*d-r)^2*v - 4*d*h*(v+1) =
    ((2*d-r)^2 - 4*d*h)*v - 4*d*h := by grind
theorem delta_difference (d r : Int) :
  (2*d-r)^2 - 4*d*(d-r-1) = r^2+4*d := by grind
theorem delta_classification (d r ell : Int) :
  (2*d-r)^2*(d-r-1-ell)-4*d*(d-r-1)*(d-r-ell) =
    r^2*(d-r-1)-(r^2+4*d)*ell := by grind
theorem parameter_equation (d r ell : Int) :
  r^2*(d-r-1)-(r^2+4*d)*ell =
    d*(r^2-4*ell)-r^2*(r+1+ell) := by grind
theorem infinite_family (s : Int) :
  let r := 2*s
  let ell := s^2-1
  let d := s^3*(s+2)
  d*(r^2-4*ell)=r^2*(r+1+ell) := by dsimp; grind
#print axioms delta_factor
#print axioms delta_difference
#print axioms delta_classification
#print axioms parameter_equation
#print axioms infinite_family
end ScherbakWidthTwo62
