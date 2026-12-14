import Std

namespace MultipivotCutLocal124

-- All quantities are rational certificates of polynomial identities/inequalities.
-- The graphon proof uses their real analogues by elementary ordered-ring algebra.

theorem pairOrdinary (a b M theta rho gamma du dv : Rat)
    (hM : M <= a+b) (hg : gamma <= M/2)
    (hu : a-theta-2*rho <= du) (hv : b-theta-2*rho <= dv) :
    3*M/2+gamma-4*theta-8*rho <= 2*(du+dv) := by grind

theorem pairLargerTarget (a b M theta rho gamma du dv t : Rat)
    (hM : M <= a+b) (hg : gamma <= a/2)
    (hu : a-theta-2*rho <= du) (hv : b-theta-2*rho <= dv)
    (ht : t <= b+2*rho) :
    3*M/2+gamma-4*theta-9*rho <= 2*(du+dv)-t/2 := by grind

theorem pairSmallerTarget (a b M theta rho gamma du dv t : Rat)
    (hM : M <= a+b) (hg : gamma <= (a-b)/2)
    (hu : a-theta-2*rho <= du) (hv : b-theta-2*rho <= dv)
    (ht : t <= 2*b+2*rho) :
    3*M/2+gamma-4*theta-9*rho <= 2*(du+dv)-t/2 := by grind

theorem pairEqualTarget (a M theta rho gamma du dv t : Rat)
    (hM : M <= 2*a) (hg : gamma <= a/2)
    (hu : a-theta-2*rho <= du) (hv : a-theta-2*rho <= dv)
    (ht : t <= du+4*rho) (hth : 0 <= theta) :
    3*M/2+gamma-4*theta-9*rho <= 2*(du+dv)-t/2 := by grind

theorem reciprocalVertices (a l : Rat) :
    4*a*(l*a)+2*(l*a)^2-3*l*a^2-3*a*(l*a)=2*a^2*l*(l-1) /\
    4*a*(l*a)+2*(l*a)^2-3*l*a^2+3*a^2-6*a*(l*a)=a^2*(l-1)*(2*l-3) := by grind

theorem strictCoordinateConcavity (c t A C : Rat) :
    c*(-t^2+A*t+C) = (c-t)*C+t*(-c^2+A*c+C)+c*t*(c-t) := by grind

theorem nonreciprocalVertexGap (a b l pairs : Rat)
    (hl : 2 <= l) (hab : 0 < a*b)
    (hp : a*b*l*(l-1)/2 <= pairs) :
    0 < 3*a*b*(1-l)+4*pairs := by
  have h1 : 0 < l-1 := by grind
  have h2 : 0 < 2*l-3 := by grind
  have h3 := Rat.mul_pos hab h1
  have h4 := Rat.mul_pos h3 h2
  grind

theorem profileDerivative (a b k : Rat) (h : k*a+b=1) :
    3*(k*a^3+b^3)-3*(k*a^2+b^2)*(a+b) = -3*a*b := by
  have hh : k*a*a*b+a*b*b=a*b := by grind
  grind

theorem isolatedLeft (a theta IG IR : Rat)
    (ht : 0 <= theta) (ha : 64*theta <= a)
    (hg : 0 <= IG) (hr : 0 <= IR) :
    7*a/2*(IG+IR)-4*a*IR <= (4*a-32*theta)*IG-20*theta*IR := by
  have h1 : 0 <= (a/2-32*theta)*IG := Rat.mul_nonneg (by grind) hg
  have h2 : 0 <= (a/2-20*theta)*IR := Rat.mul_nonneg (by grind) hr
  grind

theorem isolatedRight (a theta z : Rat)
    (ha : 0 <= a) (ht : 0 <= theta) (hz : 0 <= z)
    (h : 1000*theta <= a) :
    -2*a^2*z+28*a*theta*z <= -a^2*z /\ -a^2*z <= -60*theta^2*z := by
  have h1 := Rat.mul_nonneg ha (show 0 <= a-28*theta by grind)
  have h2 := Rat.mul_nonneg h1 hz
  have h3 := Rat.mul_nonneg (show 0 <= a-60*theta by grind) (show 0 <= a+theta by grind)
  have h4 := Rat.mul_nonneg h3 hz
  have h5 := Rat.mul_nonneg (Rat.mul_nonneg ha ht) hz
  grind

#print axioms pairOrdinary
#print axioms pairLargerTarget
#print axioms pairSmallerTarget
#print axioms pairEqualTarget
#print axioms reciprocalVertices
#print axioms strictCoordinateConcavity
#print axioms nonreciprocalVertexGap
#print axioms profileDerivative
#print axioms isolatedLeft
#print axioms isolatedRight
end MultipivotCutLocal124
