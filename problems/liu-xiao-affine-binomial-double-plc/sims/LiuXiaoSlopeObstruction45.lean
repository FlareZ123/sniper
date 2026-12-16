import Std

/-! Exact integer-ring core of the two-row obstruction for unequal real-binomial
    slopes.  The analytic specialization is valid over the reals; this file
    kernel-checks its polynomial coefficient identity on Int. -/
namespace LiuXiaoSlopeObstruction45

def adjacentQ2 (beta gamma : Int) : Int :=
  (beta + gamma) * (beta + gamma) - beta * (2 * beta - 1)

theorem adjacentQ2_identity (beta gamma : Int) :
    adjacentQ2 beta gamma =
      gamma * gamma + 2 * beta * gamma - beta * beta + beta := by
  unfold adjacentQ2
  have h1 : beta * (beta * 2) = (beta * beta) * 2 := by rw [Int.mul_assoc]
  have h2 : beta * (gamma * 2) = (beta * gamma) * 2 := by rw [Int.mul_assoc]
  simp [Int.mul_add, Int.mul_comm, Int.mul_left_comm,
    Int.add_assoc, Int.add_comm, Int.add_left_comm,
    Int.sub_eq_add_neg, Int.mul_neg, Int.neg_add, Int.neg_neg] at *
  rw [h1, h2]
  omega

theorem necessary_polynomial_inequality (beta gamma : Int)
    (h : 0 ≤ adjacentQ2 beta gamma) :
    beta * beta ≤ gamma * gamma + 2 * beta * gamma + beta := by
  rw [adjacentQ2_identity] at h
  omega

theorem explicit_failure_below_obstruction (beta gamma : Int)
    (h : gamma * gamma + 2 * beta * gamma + beta < beta * beta) :
    adjacentQ2 beta gamma < 0 := by
  rw [adjacentQ2_identity]
  omega

end LiuXiaoSlopeObstruction45
