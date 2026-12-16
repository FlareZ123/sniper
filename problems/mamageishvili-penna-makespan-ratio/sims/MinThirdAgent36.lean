import Std

-- Elementary rational inequalities used in the insertion and cardinality bounds.
-- The analytic matching and packing arguments are not encoded here.

theorem deficitDecrease (p d : Rat) (hd : 0 ≤ d) (hp : p+d ≤ 3) :
    d*d ≤ (3-p)*(3-p) - (3-p-d)*(3-p-d) := by
  have h : 0 ≤ d*(3-p-d) := Rat.mul_nonneg hd (by grind)
  grind

theorem marginalFour (D s : Rat) (hs : 0 ≤ s) (hD : s ≤ D) (h2 : D ≤ 2*s) :
    4*(D-s)*(D-s) ≤ D*D := by
  have h : 0 ≤ (2*s-D)*(3*D-2*s) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem splitBound (a k : Rat) (_hk : 0 < k) (h : 2*a+1 ≤ 6-1/k) :
    a+1 ≤ (7-1/k)/2 := by grind

#print axioms deficitDecrease
#print axioms marginalFour
#print axioms splitBound
