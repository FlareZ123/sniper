import Std

namespace NegativeSpecialization145

/-- Squared modulus of an affine complex expression, for its scalar components. -/
theorem affineSquaredNorm (k x y : Int) :
    (1+k*x)*(1+k*x)+(k*y)*(k*y) = 1+2*k*x+k*k*(x*x+y*y) := by
  grind

/-- The two secant slopes of a quadratic differ strictly in their curvature term. -/
theorem secantQuadratic (a L M : Int) :
    L*((a+L+M)^2-(a+L)^2)-M*((a+L)^2-a^2)=L*M*(L+M) := by
  grind

/-- Both differences have the same normalized first derivative at a unity root. -/
theorem firstDerivativeCancel (a b z D : Int) :
    b*(a*z*D)-a*(b*z*D)=0 := by
  grind

/-- Combining the two second-order clusters cancels the leading quadratic term. -/
theorem secondOrderCancel (L M E : Int) :
    M*(L*E)-L*(M*E)=0 := by
  grind

/-- At the special root, the coefficient of the derivative difference is linear in the gap. -/
theorem secondDerivativeGap (a L z D R : Int) :
    -((a+L)*z*D+R)-(-(a*z*D+R)) = -L*z*D := by
  grind

end NegativeSpecialization145

#print axioms NegativeSpecialization145.affineSquaredNorm
#print axioms NegativeSpecialization145.secantQuadratic
#print axioms NegativeSpecialization145.firstDerivativeCancel
#print axioms NegativeSpecialization145.secondOrderCancel
#print axioms NegativeSpecialization145.secondDerivativeGap
