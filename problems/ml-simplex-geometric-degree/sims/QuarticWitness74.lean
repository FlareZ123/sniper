import Std

-- Algebraic identities for the two exact sharp quartic witnesses.
theorem quartic9 (x y z : Rat) (h : x+y+z=1) :
  z^4+3*y*z^2+y*z^3+3*y^2*z+y^3+3*x*z+x*z^3+3*x*y+x^3=1 := by
  grind

theorem quartic10 (x y z : Rat) (h : x+y+z=1) :
  z^4+4*y*z^3+3*y^2*z+3*y^2*z^2+y^3+3*x*z+x*z^3+3*x*y+3*x*y*z^2+x^3=1 := by
  grind

#print axioms quartic9
#print axioms quartic10
