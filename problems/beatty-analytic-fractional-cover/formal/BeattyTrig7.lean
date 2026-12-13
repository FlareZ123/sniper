import Std

namespace BeattyTrig7

-- The exact critical value computation for f(t)=sin t+sin(2t).
-- This polynomial identity is independent of the quadratic-root hypothesis.
theorem criticalPolynomial (c : Rat) :
  (1-c*c)*(1+2*c)^2 =
  (-c*c-3*c/4+7/16)*(4*c*c+c-2)+33*c/16+15/8 := by
  grind

theorem criticalSquared (c : Rat) (h : 4*c*c+c-2=0) :
    (1-c*c)*(1+2*c)^2 = 33*c/16+15/8 := by
  rw [criticalPolynomial,h]
  grind

theorem rootBounds : (574 : Nat)^2 < 33*100^2 ∧ 33*100^2 < 575^2 := by decide

theorem squaredCriticalBounds (s : Rat) (h : 574/100 < s ∧ s < 575/100) :
    (7/4:Rat)^2 < (207+33*s)/128 ∧ (207+33*s)/128 < (9/5:Rat)^2 ∧
    (9/25:Rat)^2 < (207-33*s)/128 ∧ (207-33*s)/128 < (19/50:Rat)^2 := by
  grind

-- The four possible positive differences of critical levels lie in four
-- open unit intervals: none is integral. They cover all pairs ±M, ±m.
theorem criticalSeparation (m M : Rat)
    (hm : 9/25 < m ∧ m < 19/50) (hM : 7/4 < M ∧ M < 9/5) :
    0 < 2*m ∧ 2*m < 1 ∧ 3 < 2*M ∧ 2*M < 4 ∧
    2 < M+m ∧ M+m < 3 ∧ 1 < M-m ∧ M-m < 2 := by grind

-- On y in [9/20,11/20] only the four displayed integer levels are
-- in the image; each lies strictly between small and large critical magnitudes.
theorem levels (y m M : Rat) (hy : 9/20 ≤ y ∧ y ≤ 11/20)
    (hm : 9/25 < m ∧ m < 19/50) (hM : 7/4 < M ∧ M < 9/5) :
    m < y ∧ y < M ∧ m < 1-y ∧ 1-y < M ∧
    m < 1+y ∧ 1+y < M ∧ m < 2-y ∧ 2-y < M ∧
    M < 2+y ∧ M < 3-y := by grind

#print axioms criticalPolynomial
#print axioms criticalSquared
#print axioms rootBounds
#print axioms squaredCriticalBounds
#print axioms criticalSeparation
#print axioms levels
end BeattyTrig7
