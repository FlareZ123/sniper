import Std

-- Supporting arithmetic checks, not full formalization of the trace proof.
theorem momentTwo (a b : Int) : a * 0 - b*b = -(b*b) := by simp

theorem momentThree (a b c : Int) :
  a * (0*0 - 0*0) - b * (b*0 - 0*c) + c * (b*0 - c*c) = -(c*c*c) := by
  simp [Int.mul_neg, Int.mul_assoc]

theorem separation (s t ws wt w : Int)
  (h1 : ws + wt <= w) (h2 : w <= s - t) : t + wt < s + 1 - ws := by omega

theorem exponentCancellation (d m : Int) :
  2*(d-1) + 2*(m-1)*(d-2) - (m-1)*(m-2) =
  2*m*(d-1) - m*(m-1) := by grind

#print axioms momentTwo
#print axioms momentThree
#print axioms separation
#print axioms exponentCancellation
