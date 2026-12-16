import Std

/-! Rational identities for directed binary moment lifts. The real cone
    duality, minimax theorem and span/interior argument are analytic. -/
namespace DirectedPair16

def H (d e h g b c x y z u : Rat) : Rat :=
  d*x^2 + 2*h*x*y + 2*b*x*z + b*y^2 + 2*c*y*u + c*z^2 + 2*g*z*u + e*u^2

theorem asymmetric_unit (h g A B x y z u : Rat) :
  H (1+h^2+A) (1+g^2+B) h g 1 1 x y z u =
  (y+h*x+u)^2 + (z+x+g*u)^2 + A*x^2-2*(h+g)*x*u+B*u^2 := by
  unfold H
  grind

theorem schur_clear (A B h g x u : Rat) :
  A*(A*x^2-2*(h+g)*x*u+B*u^2) =
  (A*x-(h+g)*u)^2 + (A*B-(h+g)^2)*u^2 := by grind

private theorem sq_nonneg (x : Rat) : 0 ≤ x^2 := by
  rw [show x^2=x*x by grind]
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem asymmetric_psd (h g A B x y z u : Rat)
    (ha : 0 < A) (hab : (h+g)^2 ≤ A*B) :
  0 ≤ H (1+h^2+A) (1+g^2+B) h g 1 1 x y z u := by
  rw [asymmetric_unit]
  have hs := sq_nonneg (A*x-(h+g)*u)
  have ht := Rat.mul_nonneg (show 0 ≤ A*B-(h+g)^2 by grind) (sq_nonneg u)
  have hc := schur_clear A B h g x u
  have hr : 0 ≤ A*x^2-2*(h+g)*x*u+B*u^2 := by
    by_cases hn : 0 ≤ A*x^2-2*(h+g)*x*u+B*u^2
    · exact hn
    · have hn' : 0 < -(A*x^2-2*(h+g)*x*u+B*u^2) := by grind
      have hp := Rat.mul_pos ha hn'
      grind
  have h1 := sq_nonneg (y+h*x+u)
  have h2 := sq_nonneg (z+x+g*u)
  grind

-- The coefficient-weighted form of the same block completion.
theorem weighted_square (b c p q r s A B x y z u : Rat) :
  (b*p^2+c*r^2+A)*x^2 + 2*b*p*x*y + 2*c*r*x*z + b*y^2 +
  2*b*q*y*u + c*z^2 + 2*c*s*z*u + (b*q^2+c*s^2+B)*u^2 =
  b*(y+p*x+q*u)^2 + c*(z+r*x+s*u)^2 + A*x^2-2*(b*p*q+c*r*s)*x*u+B*u^2 := by grind

-- One row's contribution to 15 qA: summing fifth moments in a
-- row relation gives exactly -6 R_ii l_i^6.
theorem pure_budget (b D R r : Rat) (h : r=15*b+6*R-D) :
  D-6*R+r=15*b := by grind

-- Positive reserve cost is strictly below sixteen; this is the
-- cleared inequality, so no division assumptions are hidden.
theorem strict_cost (n rho : Rat) (hr : 0 < rho) :
  16*n < 16*(n+rho) := by grind

theorem cost_fifteen (n rho : Rat) (h : n ≤ 15*rho) :
  16*n ≤ 15*(n+rho) := by grind

-- Row-weight conversion when q=sum w_i f_i^4 and A=sum w_i f_i^2.
theorem common_weight_budget (w W h Q U : Rat) :
  15*w-(W-w)+6*w*h-Q-U = 16*w-W+6*w*h-Q-U := by grind

-- Pair-collision baseline with values normalized to one.
theorem balanced_baseline (W S P : Rat) :
  15*S-(W^2-S)+P=16*S-W^2+P := by grind

theorem rank17_cap (S : Rat) (h : 16*S ≤ 1) :
  S-1/17 ≤ 1/272 := by grind

#print axioms asymmetric_unit
#print axioms schur_clear
#print axioms asymmetric_psd
#print axioms weighted_square
#print axioms pure_budget
#print axioms strict_cost
#print axioms cost_fifteen
#print axioms common_weight_budget
#print axioms balanced_baseline
#print axioms rank17_cap
end DirectedPair16
