import Std

namespace FixedRatio41

/-- The coefficient of x^(2m+1) after multiplying by (2m+1)! in
    x (cosh x + 2) - 3 sinh x, for m >= 1, is 2m-2. -/
theorem oddCoefficientPositive (m : Nat) (hm : 2 <= m) :
    0 < (2*m+1 : Int) - 3 := by
  omega

theorem cubicCoefficientZero : (2*1+1 : Int) - 3 = 0 := by decide

theorem linearCoefficientZero : (1+2 : Int) - 3 = 0 := by decide

/-- At n=4,k=2,q=1/2,r=1, eq. (31) maps p=3/5 strictly
    towards q, not towards the true root p=(1+sqrt 5)/4.
    All terms of q^2 < q^2-q^3+p^3 < p^2 scaled by 1000. -/
theorem wrongIteration31 :
    (250 : Int) < 250 - 125 + 216 ∧ 250 - 125 + 216 < 360 := by decide

/-- n=4,k=1,q=1,r=1/2 satisfies the source branch condition
    1/4 < r < 1 (scale by 4), but eq. (32) at its prescribed start
    p=0 has negative radicand 0/r+1-1/r=-1. -/
theorem wrongIteration32 :
    (1 : Int) < 2 ∧ (2 : Int) < 4 ∧ (0 : Int) + 1 - 2 = -1 := by decide

/-- The corrected fixed point (32) moves in the opposite direction
    on the first rational witness (compare cubes, scale by 1000). -/
theorem correctedIterationDirection :
    (216 : Int) < 360 + 125 - 250 := by decide

#print axioms oddCoefficientPositive
#print axioms cubicCoefficientZero
#print axioms linearCoefficientZero
#print axioms wrongIteration31
#print axioms wrongIteration32
#print axioms correctedIterationDirection
end FixedRatio41
