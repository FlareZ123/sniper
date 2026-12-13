import Lean

-- Integer polynomial identities underlying the triangular pole limit (m=3).
theorem poleSigma2 (x y : Int) : x*y+x*y+y*y = y*(2*x+y) := by grind

theorem poleShift (r x y z : Int) :
  (r+x)*(r+y)+(r+x)*(r+z)+(r+y)*(r+z) =
  3*r*r+2*r*(x+y+z)+(x*y+x*z+y*z) := by grind

theorem poleCoeff (a b : Int) :
  2*b*(b+1)*b*a + b*b*a*(a+1) = b*b*a*(a+2*b+3) := by grind

theorem poleCoeffPositive (a b : Int) (ha : 0 < a) (hb : 0 < b) :
  0 < b*b*a*(a+2*b+3) := by
  have h1 : 0 < b*b := Int.mul_pos hb hb
  have h2 : 0 < b*b*a := Int.mul_pos h1 ha
  have h3 : 0 < a+2*b+3 := by omega
  exact Int.mul_pos h2 h3

#print axioms poleSigma2
#print axioms poleShift
#print axioms poleCoeff
#print axioms poleCoeffPositive
