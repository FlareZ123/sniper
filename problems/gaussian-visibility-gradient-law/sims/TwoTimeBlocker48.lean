import Std

theorem two_time_covariance_determinant (alpha beta : Rat) :
    (2*alpha)*(2*beta)-beta*beta = beta*((2*alpha)*2-beta) := by
  calc
    (2*alpha)*(2*beta)-beta*beta = ((2*alpha)*2)*beta-beta*beta := by
      rw [← Rat.mul_assoc (2*alpha) 2 beta]
    _ = ((2*alpha)*2)*beta + -(beta*beta) := by rw [Rat.sub_eq_add_neg]
    _ = ((2*alpha)*2)*beta + beta*(-beta) := by rw [Rat.mul_neg]
    _ = beta*((2*alpha)*2) + beta*(-beta) := by rw [Rat.mul_comm ((2*alpha)*2) beta]
    _ = beta*((2*alpha)*2 + -beta) := by rw [← Rat.mul_add]
    _ = beta*((2*alpha)*2-beta) := by rw [Rat.sub_eq_add_neg]

theorem two_time_determinant_positive (alpha beta : Rat)
    (hbeta : 0 < beta) (hsecond : 0 < (2*alpha)*2-beta) :
    0 < beta*((2*alpha)*2-beta) := Rat.mul_pos hbeta hsecond

#print axioms two_time_covariance_determinant
#print axioms two_time_determinant_positive
