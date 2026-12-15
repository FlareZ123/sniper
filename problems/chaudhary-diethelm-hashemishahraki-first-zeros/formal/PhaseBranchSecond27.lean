import Std
namespace PhaseBranchSecond27

/-- The order weight (k+c)^2 agrees with the coefficients obtained by
applying (t*d/dt/2+c-1)^2 to 1-cos(t). -/
theorem weight_squared (k c : Rat) :
    (c-1)^2 + 2*(c-1)*(k+1)+(k+1)^2 = (k+c)^2 := by grind

/-- The shift v=-F1'(a) cancels the first-order derivative term. The
second-order equation for a double zero becomes 2 D d = v^2-F2. -/
theorem double_zero_second (v d D F1p F2 : Rat)
    (h : F1p = -v) (hz : v*v/2 + F1p*v + F2/2+D*d=0) :
    2*D*d = v*v-F2 := by grind

/-- The elementary lower-weight sine/cosine quadratures cancel at a
transition slope satisfying (c-1)D=aS/2. -/
theorem quadrature_cancel (a c D S : Rat)
    (hc : 2*(c-1)*D=a*S) :
    -2*(c-3/4)*D+a*S+D/2=0 := by grind

/-- Leading a^2 terms in the second derivative cancel; the next term
is positive in the curvature of the double-zero branch. -/
theorem leading_cancel (a p q : Rat) :
    a*a/4*(q*q-p*p/6)-a*a/2*(q*q/2+p*p/24)+a*a*p*p/16=0 := by grind

theorem curvature_constant (a p : Rat) :
    a*a*p^4/64 - a*a*p^4/192 = a*a*p^4/96 := by grind

end PhaseBranchSecond27
#print axioms PhaseBranchSecond27.weight_squared
#print axioms PhaseBranchSecond27.double_zero_second
#print axioms PhaseBranchSecond27.quadrature_cancel
#print axioms PhaseBranchSecond27.leading_cancel
#print axioms PhaseBranchSecond27.curvature_constant
