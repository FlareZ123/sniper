import Std
namespace BoundedCurvature64

theorem weight_sum_identity (a : Rat) (h : 1+a*a != 0) :
    a*a/(1+a*a) + 1/(1+a*a) = 1 := by
  grind

theorem head_weight_strict (a : Rat) (h : 0 < 1+a*a) :
    a*a/(1+a*a) < 1 := by
  apply (Rat.div_lt_iff h).2
  grind

theorem small_mass_loss (a e : Rat) (ha : 0 <= a) (he : a <= e) :
    a*a <= e*a := by
  have h := Rat.mul_nonneg (show 0 <= e-a by grind) ha
  grind

theorem finite_head_degree (k d : Int) (_hd : 0 < d) (hk : k < d) :
    3 <= d+2-k := by omega

theorem finite_tail_simplicity (k t : Int) (_ht : 0 < t) (hk : -t < k) :
    2-k-t <= 1 := by omega

theorem no_tail_exception (k : Int) (hk : 0 <= k) (hm : 1 < 2-k) : k = 0 := by omega

-- U(D)(w^2+2) has coefficients 1, 2u, 2+U''(0).
-- At w=-u, its derivative is zero and its value is 2-q.
theorem double_zero_transfer (u q : Rat) :
    (-u)*(-u)+2*u*(-u)+2+u*u-q = 2-q := by grind

theorem double_zero_laguerre (q : Rat) (hq : q < 2) :
    0 - (2-q)*2 < 0 := by grind

-- If Re S has constant nonzero sign and Im S < 0,
-- one of the two signs of S^2 has strictly positive imaginary part.
theorem herglotz_square_sign (x y : Rat) (hx : x != 0) (hy : y < 0) :
    0 < 2*x*y ∨ 0 < -(2*x*y) := by
  by_cases hp : 0 < x
  · right
    have h := Rat.mul_pos hp (show 0 < -y by grind)
    grind
  · left
    have h := Rat.mul_pos (show 0 < -x by grind) (show 0 < -y by grind)
    grind

#print axioms weight_sum_identity
#print axioms head_weight_strict
#print axioms small_mass_loss
#print axioms finite_head_degree
#print axioms finite_tail_simplicity
#print axioms no_tail_exception
#print axioms double_zero_transfer
#print axioms double_zero_laguerre
#print axioms herglotz_square_sign
end BoundedCurvature64
