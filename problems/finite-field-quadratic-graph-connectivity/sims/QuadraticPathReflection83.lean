import Std

namespace QuadraticPathReflection83

def Q (b x y : Int) : Int := x*x + b*x*y + y*y

theorem reflection (b x y : Int) : Q b (-b*y-x) y = Q b x y := by
  unfold Q
  grind

theorem completed_square (b x y : Int) :
    (2*y+b*x)*(2*y+b*x) = 4*Q b x y + (b*b-4)*x*x := by
  unfold Q
  grind

end QuadraticPathReflection83

#print axioms QuadraticPathReflection83.reflection
#print axioms QuadraticPathReflection83.completed_square
