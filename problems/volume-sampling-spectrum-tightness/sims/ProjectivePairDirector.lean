import Lean

-- Rational algebra shadows only; the matrix argument is analytic.
theorem pair_cross (t q eta beta : Rat)
    (he : eta*(2*t+2*q)=t^2+2*t*q+beta*q^2) :
    2*(eta-t)*q+(2*eta*t-t^2)=beta*q^2 := by grind

theorem positive_B_numerator (t q eta beta : Rat)
    (he : eta*(2*t+2*q)=t^2+2*t*q+beta*q^2) :
    (2*eta*t-t^2)*(t+q)=t*q*(t+beta*q) := by grind

theorem secant_identity (A B H M : Rat) :
    M*(2*A*H+B*H^2)-H*(2*A*M+B*M^2) = B*H*M*(H-M) := by grind

theorem conditional_difference (A B h H : Rat) :
    (A*(h+H)+B*h*H)-(2*A*H+B*H^2) = (h-H)*(A+B*H) := by grind

theorem positive_conditional_slope (A B H beta : Rat)
    (he : 2*A*H+B*H^2=beta) :
    2*H*(A+B*H)=beta+B*H^2 := by grind

theorem real_gerzon_beta (r : Rat) :
    (r-1)*(r*(r+1)/2)*(r+2) = r*(r+1)*(r*(r+1)/2-1) := by grind

theorem complex_gerzon_beta (r : Rat) :
    (r-1)*r^2*(r+1)=r^2*(r^2-1) := by grind

theorem volume_gap_numerator (t q betaM betaN : Rat) :
    (2*t+2*q)*(t^2+2*t*q+betaM*q^2) -
    (2*t+2*q)*(t^2+2*t*q+betaN*q^2) =
    (2*t+2*q)*q^2*(betaM-betaN) := by grind

theorem centered_pair_moment_scalar (s z : Rat) :
    (1-z)*s=s-s*z := by grind

#print axioms pair_cross
#print axioms positive_B_numerator
#print axioms secant_identity
#print axioms conditional_difference
#print axioms positive_conditional_slope
#print axioms real_gerzon_beta
#print axioms complex_gerzon_beta
#print axioms volume_gap_numerator
#print axioms centered_pair_moment_scalar
