import Std

namespace RecursiveCutRank48

-- The real proof uses the same identities. Rational scalars suffice for this
-- finite algebra certificate; the Gaussian integral is not formalized here.
theorem mergeIdentity (a b r s : Rat) :
    (a*r+b*s)^2 + (a*r-b*s)^2 = 2*a^2*r^2 + 2*b^2*s^2 := by
  grind

theorem mergeBudgetIdentity (a b e t : Rat) (h : a+b=1) :
    2*(e+1)*(a^2+b^2) + 4*e*a*b - ((a-b)^2+t) = 2*e+1-t := by
  grind

theorem biasedBudget (p s d r z : Rat)
    (hp : 0<=p) (hs : p<=s) (h : r+z<=d+1) (hz : z<=d) :
    p*r+s*z<=s*d+p := by
  have h1 : 0 <= p*(d+1-(r+z)) := Rat.mul_nonneg hp (by grind)
  have h2 : 0 <= (s-p)*(d-z) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- The binary split gives two coordinates per child coordinate.
theorem splitZ (a b z w : Rat) :
    (a*z+b*w)^2+(a*z-b*w)^2=2*a^2*z^2+2*b^2*w^2 := by
  grind

#print axioms mergeIdentity
#print axioms mergeBudgetIdentity
#print axioms biasedBudget
#print axioms splitZ
end RecursiveCutRank48
