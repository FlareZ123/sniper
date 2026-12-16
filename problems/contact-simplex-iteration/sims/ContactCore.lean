import Std

/-! Rational, dimension-free scalar identities underlying contact-simplex
monotonicity and first-order center transport. Not a formalization of the
geometric differentiation or the global convergence argument. -/

theorem variance_identity (s : Rat) :
    s*s - 2*s + 1 = (s-1)*(s-1) := by
  grind

theorem polarBallIdentity (d s : Rat) :
    (d-s*s)/2 + s*s = (d+s*s)/2 := by grind

theorem polarBallBound (a s c : Rat) (h : s*s - 2*c <= a*a) :
    -c+a*s <= a*a := by
  have hn : 0 <= (s-a)*(s-a) := by
    by_cases hsa : 0 ≤ s-a
    · exact Rat.mul_nonneg hsa hsa
    · have hneg : 0 ≤ -(s-a) := by grind
      have hp := Rat.mul_nonneg hneg hneg
      grind
  grind

theorem radialDistanceRemainder (s p b : Rat) (h : s*s=1-2*p+b) :
    2*(s-1+p) = b-(s-1)*(s-1) := by grind

theorem doubleTransport (r x y : Rat) (h : y=r*x) : r*y=(r*r)*x := by grind
theorem shiftDerivative (r u v : Rat) (h : v=r*u) : -u+r*v=(r*r-1)*u := by grind

#print axioms variance_identity
#print axioms polarBallIdentity
#print axioms polarBallBound
#print axioms radialDistanceRemainder
#print axioms doubleTransport
#print axioms shiftDerivative
