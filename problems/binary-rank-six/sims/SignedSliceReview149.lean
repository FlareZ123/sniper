import Lean

/-! Independent scalar checks for signed-slice ranks. These declarations do
not formalize the rectangle geometry, combinatorial enumeration, or full
fractional LP. -/
namespace SignedSliceReview149

theorem negativeCapacityDifference (q k b : Int) :
    (b+1)*(q-b) - b*(k+q-b) = q-b*(k+1) := by grind

theorem mixedCapacityDifference (q k b u v : Int) :
    (k+q-1-b)*(u+b*v) - (q-b)*(u+(b+1)*v) =
      (k-1)*u - (q-k*b)*v := by grind

-- A/B is the fixed old negative weight y. The two numerators describe
-- the mixed dual boundary at successive k, with q decreasing by one.
theorem mixedBoundaryDifference (d q A B : Int) :
    q*((d-1)*B+(2*q-2-d)*A) - (q-1)*((d-1)*B+(2*q-d)*A) =
      (d-1)*B-d*A := by grind

theorem mixedBoundaryMonotone (d q A B : Int)
    (h : d*A <= (d-1)*B) :
    (q-1)*((d-1)*B+(2*q-d)*A) <= q*((d-1)*B+(2*q-2-d)*A) := by
  have h' := mixedBoundaryDifference d q A B
  omega

theorem mixedBoundaryStrict (d q A B : Int)
    (h : d*A < (d-1)*B) :
    (q-1)*((d-1)*B+(2*q-d)*A) < q*((d-1)*B+(2*q-2-d)*A) := by
  have h' := mixedBoundaryDifference d q A B
  omega

theorem balancedTie (d q : Int) :
    q*((d-1)*d+(2*q-2-d)*(d-1)) =
      (q-1)*((d-1)*d+(2*q-d)*(d-1)) := by grind

-- Exact weight deficiency and equality-state counting at (d,k)=(6,2).
theorem deficitForcesEleven (t : Nat) (h : t <= 11)
    (hdef : 120+12 <= 12*t) : t = 11 := by omega

theorem oneSplitImpossible (m n : Nat)
    (hpos : 1+2*m <= 6) (hneg : n <= 1)
    (hcount : n+1+m = 5) : False := by omega

theorem twoSplitsForce (m n a : Nat)
    (hpos : a+2+2*m=6) (hneg : n<=1)
    (hcount : n+2+m=5) : m=2 ∧ n=1 ∧ a=0 := by omega

theorem noSplitCounts (m n : Nat) (hpos : 2*m<=6)
    (hneg : n<=3) (hcount : n+m=5) : 2<=m ∧ 2<=n := by omega

#print axioms negativeCapacityDifference
#print axioms mixedCapacityDifference
#print axioms mixedBoundaryDifference
#print axioms mixedBoundaryMonotone
#print axioms mixedBoundaryStrict
#print axioms balancedTie
#print axioms deficitForcesEleven
#print axioms oneSplitImpossible
#print axioms twoSplitsForce
#print axioms noSplitCounts
end SignedSliceReview149
