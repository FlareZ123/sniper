import Std

/-! Rational finite identities used in the block-exchangeable greedy matching
proof. Spectral linear algebra, probability, estimates and limits are prose. -/
namespace BlockGreedy6
set_option maxHeartbeats 3000000

theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · exact Rat.pow_nonneg h
  · have hh : 0 <= (-x)*(-x) := Rat.mul_nonneg (by grind) (by grind)
    grind

theorem falling_factor_numerator (n m j : Rat) :
    (n-j)*m-n*(m-j)=j*(n-m) := by grind

theorem centered_square (u v : Rat) :
    (u-v)^2=u^2-2*u*v+v^2 := by grind

theorem young_cleared (a b e : Rat) :
    -4*e*a*b <= 4*e^2*a^2+b^2 := by
  have h := sq_nonneg (2*e*a+b)
  grind

theorem supercritical_linear (H r g B : Rat)
    (hB : B <= (g-1)*r*H) :
    (1-g*r)*H+B <= (1-r)*H := by grind

theorem supercritical_square (H r g B : Rat)
    (hH : 0 <= H) (hB : B <= 2*(g-1)*r*H) :
    (1-2*g*r)*H+B <= (1-r)^2*H := by
  have h := Rat.mul_nonneg (sq_nonneg r) hH
  grind

theorem two_type_difference (a b : Rat) :
    (a-1)-(b-1)=a-b ∧ (a-1)+(b-1)=a+b-2 := by grind

theorem mixed_profile_balance (m c : Rat) :
    3*c+3*(m-c)=3*m ∧ 3*(2*c+4*(m-c)/3)=2*(2*m+c) := by grind

theorem mixed_eigenvalues (m c : Rat) :
    4*(m-c)+6*c=2*(2*m+c) ∧
    (m-c)*(4*m+2*c)=2*(m-c)*(2*m+c) := by grind

theorem mixed_conditional_difference (a b c w : Rat) :
    2*c+w*(a+b-2)=2*c+w*((a-1)+(b-1)) ∧
    w*((a-1)-(b-1))=w*(a-b) := by grind

theorem mixed_c_drift (n N rho y w : Rat)
    (h : (2*rho-3*rho*(2*rho+w*(1-rho)))*N+6*rho*w=0) :
    N*(2*(rho*n+y)-3*rho*((2*rho+w*(1-rho))*n+(2-w)*y-2*w)) =
      N*(2-3*rho*(2-w))*y+6*rho*w*(N-n) := by grind

#print axioms falling_factor_numerator
#print axioms centered_square
#print axioms young_cleared
#print axioms supercritical_linear
#print axioms supercritical_square
#print axioms two_type_difference
#print axioms mixed_profile_balance
#print axioms mixed_eigenvalues
#print axioms mixed_conditional_difference
#print axioms mixed_c_drift
end BlockGreedy6
