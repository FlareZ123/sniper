import Std

/- Exact integer algebra behind the rank-two semidefinite theorem.
   No Haar integration, Selberg integral, or real-rootedness theorem formalized. -/
namespace AnticommutatorRankTwo135

theorem quartic_expand (x a s p g L c e : Int) :
  x^4-a*s*x^3+((a*a+2*g-L)*p-g*s*s)*x*x+c*p*s*x+e*p*p =
  x^4-a*s*x^3+(a*a*p-g*(s*s-2*p))*x*x+a*g*p*s*x+g*g*p*p -
  L*p*x*x-(a*g-c)*p*s*x-(g*g-e)*p*p := by grind

theorem rank_one_product (x a g b c : Int) :
  (x*x-a*b*x-g*b*b)*(x*x-a*c*x-g*c*c) =
  x^4-a*(b+c)*x^3+(a*a*b*c-g*(b*b+c*c))*x*x+a*g*b*c*(b+c)*x+g*g*(b*c)^2 := by grind

theorem projection_fourth_numerator (d q : Int) :
  (d*d-3*d+3)*q*q-(d-1)*q*(d*d-3*q)=d*d*q*(q-d+1) := by grind

theorem projector_rank_factoring (d r : Int) :
  r*(d-r)*(r*(d-r)-d+1)=r*(r-1)*(d-r)*(d-r-1) := by grind

theorem unitary_square_completion (d : Int) :
  d*d*(2*d-3)-2*(d*d-2)*(d-1)=-(d-2)^2 := by grind

theorem orthogonal_square_completion (d : Int) :
  d*(d+1)*(2*d-3)-(2*d*d+3*d-8)*(d-1) = -2*(d-2)^2 := by grind

theorem unitary_skew_gap (d : Int) :
  d*d*(d-1)- (d+1)*(d-2)^2=2*(d*d-2) := by grind

theorem orthogonal_skew_gap (d : Int) :
  d*(d-1)*(d+1)-(d+2)*(d-2)^2=2*d*d+3*d-8 := by grind

theorem unitary_opposite_gap (d : Int) (hd : 4 <= d) :
  0 < (d+1)*(3*d-4) := by
  exact Int.mul_pos (by omega) (by omega)

theorem orthogonal_opposite_gap (d : Int) (hd : 4 <= d) :
  0 < 3*d*d+2*d-10 := by
  have h : 0 <= (d-4)*(3*d+14) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem sign_test_square (a theta t : Int) :
  4*(-t*t-(2*a-theta)*t) = (2*a-theta)^2-(2*t+2*a-theta)^2 := by grind

theorem theta_bound (a theta : Int) (h0 : 0 <= theta) (h1 : theta <= a) :
  theta*theta <= a*theta := by
  exact Int.mul_le_mul_of_nonneg_right h1 h0

#print axioms quartic_expand
#print axioms rank_one_product
#print axioms projection_fourth_numerator
#print axioms projector_rank_factoring
#print axioms unitary_square_completion
#print axioms orthogonal_square_completion
#print axioms unitary_skew_gap
#print axioms orthogonal_skew_gap
#print axioms unitary_opposite_gap
#print axioms orthogonal_opposite_gap
#print axioms sign_test_square
#print axioms theta_bound
end AnticommutatorRankTwo135
