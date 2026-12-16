import Std

/-! Algebraic checks for the exact cancellation at base 5/8 and the
next threshold sigma=(1+sqrt(2))/4.  The asymptotic coefficient
extraction and counting are proved in the accompanying manuscript. -/

set_option warningAsError true

-- Use exact weighted moments sum_{j>=1} 2^-j (1,j,j^2,j^3).
theorem extendedPolynomial (s R : Rat) :
    (s+1)*(R*R+9*R+14)
      + 2*(-(s+1)*(2*R+9)-(R*R+9*R+14))
      + 6*(s+1+2*R+9) - 26
    = s*(R*R+5*R+2)-R*R-R+2 := by grind

theorem tailPolynomial (t : Rat) :
    (t*t+9*t+14) - 2*(t*t+11*t+23)
      + 6*(2*t+10) - 26 = -t*t-t+2 := by grind

-- Equivalent expansion from the three moments of (1-j), j(1-j), j²(1-j).
theorem tailMoments (t : Rat) :
    (-1)*(t*t+9*t+14) + (-4)*(-2*t-9) - 20
      = -(t*t+t-2) := by grind

theorem rankOneDoublePolynomial (t : Rat) :
    (t-1)*(t+2) = t*t+t-2 := by grind

theorem tiltedMean (n : Rat) :
    ((3*n-8)/5)^2 + 16*(n-1)/25 + (3*n-8)/5 - 2
      = (9*n*n-17*n-42)/25 := by grind

-- The rational evaluations at z=5/6 used for extra nonsingletons and
-- the triple-single-run upper bound.
theorem extraNonsingleton :
    (5/6 : Rat)/2 + (5/6)^2/(8*(1-5/6)) = 15/16 := by grind

theorem intersectionWeight :
    (5/6 : Rat)/(4*(7/8)*(1-(7/8)*(5/6))) < 1 := by grind

theorem markedIntersectionConvergence :
    (5/6 : Rat)*(7/8)/(3/4) = 35/36 := by grind

-- Work over Rat formally with an abstract root parameter r.  These
-- are cleared polynomial identities; the positive real root r=sqrt(2)
-- is used in the paper.
theorem capThreeNumerator (z : Rat) :
    8*(1-z) - 4*z*(1-z) - 2*z*z*(1-z) - z^3
      = (z-2)*(z*z+4*z-4) := by grind

theorem capThreeRoot (r : Rat) (hr : r*r = 2) :
    (2*r-2)^2 + 4*(2*r-2) - 4 = 0 := by grind

theorem mixedCritical (r : Rat) (hr : r*r = 2) :
    (2*r-2)*(2+r)/4 = r/2 := by grind

theorem mixedCriticalCleared (r : Rat) (hr : r*r = 2) :
    4*(1-r/2) - 2*(2*r-2)*(1-r/2) - (2*r-2)^2 = 0 := by grind

theorem exactScale (r : Rat) (hr : r*r = 2) :
    ((1+r)/4)*(2*(2*r-2)) = 1 := by grind

#print axioms extendedPolynomial
#print axioms tailPolynomial
#print axioms tailMoments
#print axioms rankOneDoublePolynomial
#print axioms tiltedMean
#print axioms extraNonsingleton
#print axioms intersectionWeight
#print axioms markedIntersectionConvergence
#print axioms capThreeNumerator
#print axioms capThreeRoot
#print axioms mixedCritical
#print axioms mixedCriticalCleared
#print axioms exactScale
