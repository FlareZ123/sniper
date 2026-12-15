import Std

theorem two_time_covariance_determinant (alpha beta : Rat) :
    (2*alpha)*(2*beta)-beta*beta = beta*(4*alpha-beta) := by
  calc
    (2*alpha)*(2*beta)-beta*beta = (4*alpha)*beta-beta*beta := by
      simp [mul_assoc, mul_comm, mul_left_comm]
    _ = (4*alpha-beta)*beta := by rw [sub_mul]
    _ = beta*(4*alpha-beta) := by rw [mul_comm]

theorem two_time_determinant_positive (alpha beta : Rat)
    (hbeta : 0 < beta) (hsecond : 0 < 4*alpha-beta) :
    0 < beta*(4*alpha-beta) := mul_pos hbeta hsecond

#print axioms two_time_covariance_determinant
#print axioms two_time_determinant_positive
