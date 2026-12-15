import Std

set_option maxHeartbeats 1000000

theorem twoReturnElimination (z s y : Int) (hs : s*s = 1) :
    (2*z-s)*(2*z-s)*y = 4*(z-s)*(z*y)+y := by
  grind

theorem twoReturnCongruence (z s y s1 ell q1 q2 sig h : Int)
    (hs : s*s = 1) (hq : q1 = q2-sig*h)
    (hy : z*y = s1+ell*q1) :
    (2*z-s)*(2*z-s)*y-(4*(z-s)*(s1-sig*ell*h)+y)
      = q2*(4*(z-s)*ell) := by
  grind

theorem ternarySecondReduction (x z s t v : Int) (hs : s*s = 1)
    (hx : x*x = s*x-z) :
    x*x*x*x-t*x*x*v+v*v =
      s*(1-2*z-t*v)*x+z*z-z+t*z*v+v*v := by
  grind

theorem ancestorElimination (h d z s y : Int) (hs : s*s = 1) :
    ((h+d)*s-d*z)*((h+d)*s-d*z)*y =
      (h+d)*(h+d)*y+(d*d*z-2*s*d*(h+d))*(z*y) := by
  grind

theorem ancestorCongruence (h d z s y s1 ell q1 w sig : Int)
    (hs : s*s = 1) (hq : q1 = w+sig*(h+d))
    (hy : z*y = s1+ell*q1) :
    ((h+d)*s-d*z)*((h+d)*s-d*z)*y-
      ((h+d)*(h+d)*y+(d*d*z-2*s*d*(h+d))*(s1+sig*ell*(h+d)))
      = w*((d*d*z-2*s*d*(h+d))*ell) := by
  grind

theorem evenResidueNonzero (a y s : Int) (hy : y % 2 = 0)
    (hs : s % 2 = 1) : 4*a+y-s ≠ 0 := by
  omega

#print axioms twoReturnElimination
#print axioms twoReturnCongruence
#print axioms ternarySecondReduction
#print axioms ancestorElimination
#print axioms ancestorCongruence
#print axioms evenResidueNonzero
