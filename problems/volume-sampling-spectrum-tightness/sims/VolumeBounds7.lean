import Lean

theorem ratio_monotonicity_identity (a b c x y : Rat) :
  (c+y*b)*(b+x*a)-(c+x*b)*(b+y*a)=(y-x)*(b*b-a*c) := by grind

theorem deletion_ratio_identity (a b c x : Rat) :
  b*(x*a+b)-a*(x*b+c)=b*b-a*c := by grind

theorem logconcavity_convolution (a b c d x : Rat) :
  (c+x*b)^2-(b+x*a)*(d+x*c)=
  (c*c-b*d)+x*(b*c-a*d)+x*x*(b*b-a*c) := by grind

theorem coefficient_one (k : Rat) (hk : k >= 2) :
  (k+1)*k/2+(k+1) >= 2*(k+1) := by
  have h1 : 0 ≤ k+1 := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left hk h1
  grind

theorem coefficient_j (j u v : Rat) (hj : j >= 2)
    (hu : u >= 0) (hv : v >= 0) :
  u+j*v >= 2*v := by
  have h := Rat.mul_le_mul_of_nonneg_right hj hv
  grind

theorem coefficient_zero (k : Rat) (hk : k >= 2) : k+1 >= 2 := by grind

theorem coefficient_last (k : Rat) (hk : k >= 2) : k+1 >= 2 := by grind

theorem positive_coupling_gap (H t k D delta : Rat) :
  (2*H+2*t*H^2)*(k+delta+2*t*H+t^2*(H^2-D))-
  (2*H+2*t*(H^2-D))*(k+2*t*H+t^2*H^2)=
  (2*H+2*t*H^2)*delta+2*t*(k+t*H)*D := by grind

theorem positive_coupling_monotone_Q (H t k q Q : Rat) :
  (2*H+2*t*Q)*(k+2*t*H+t^2*q)-
  (2*H+2*t*q)*(k+2*t*H+t^2*Q)=
  2*t*(k+t*H)*(Q-q) := by grind

theorem positive_coupling_monotone_H (H M t k : Rat) :
  (2*M+2*t*M^2)*(k+2*t*H+t^2*H^2)-
  (2*H+2*t*H^2)*(k+2*t*M+t^2*M^2)=
  2*(M-H)*(k+t*k*(M+H)+t^2*M*H) := by grind

theorem rank_two_count_interval (a b : Rat) :
  3*(3*a+b)*(3*a-b)-4*(a+b)*(3*a-b)-2*(2*a-b)*(3*a+b)=3*(a-b)^2 := by grind

#print axioms ratio_monotonicity_identity
#print axioms deletion_ratio_identity
#print axioms logconcavity_convolution
#print axioms coefficient_one
#print axioms coefficient_j
#print axioms coefficient_zero
#print axioms coefficient_last
#print axioms positive_coupling_gap
#print axioms positive_coupling_monotone_Q
#print axioms positive_coupling_monotone_H
#print axioms rank_two_count_interval
