import Lean
import Std

namespace QuantitativeRadial10

-- Algebraic factors underlying the two quantile-Jacobian derivatives.
-- The real-variable differentiation and integration are in the manuscript.
theorem weighted_derivative_factor (n th vu zpow ma mb rinv r : Rat) :
    -(1-th)*ma*n*zpow*th*r*vu +
      th*mb*n*zpow*rinv*(1-th)*vu =
    n*th*(1-th)*vu*zpow*(mb*rinv-ma*r) := by grind

theorem two_weighted_derivative_factor (n th vu zpow ma mb rinv r X Y : Rat) :
    -(1-th)*ma*n*zpow*th*r*vu*Y +
      th*mb*n*zpow*rinv*(1-th)*vu*X =
    n*th*(1-th)*vu*zpow*(mb*rinv*X-ma*r*Y) := by grind

theorem derivative_product_lower (a b c d A B C D : Rat)
    (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (hd : 0 <= d)
    (hA : a <= A) (hB : b <= B) (hC : c <= C) (hD : d <= D) :
    a*b*c*d <= A*B*C*D := by
  have t1 := Rat.mul_le_mul_of_nonneg_right hA hb
  have t2 := Rat.mul_le_mul_of_nonneg_left hB (show 0 <= A by grind)
  have t3 : a*b <= A*B := Rat.le_trans t1 t2
  have t4 := Rat.mul_le_mul_of_nonneg_right t3 hc
  have t5 := Rat.mul_le_mul_of_nonneg_left hC (Rat.mul_nonneg (show 0 <= A by grind) (show 0 <= B by grind))
  have t6 : a*b*c <= A*B*C := Rat.le_trans t4 t5
  have t7 := Rat.mul_le_mul_of_nonneg_right t6 hd
  have t8 := Rat.mul_le_mul_of_nonneg_left hD (Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= A by grind) (show 0 <= B by grind)) (show 0 <= C by grind))
  exact Rat.le_trans t7 t8

theorem middle_angle_lower (t : Rat) (h1 : 1/4 <= t) (h2 : t <= 3/4) :
    3/16 <= t*(1-t) := by
  have h := Rat.mul_nonneg (show 0 <= t-1/4 by grind) (show 0 <= 3/4-t by grind)
  grind

-- LL: a common floor on the four corner values is a floor everywhere.
theorem ll_uniform_floor (p c T e f k : Rat)
    (he : 0 <= e) (he1 : e <= 1) (hf : 0 <= f) (hf1 : f <= 1)
    (h0 : k <= T) (h1 : k <= p+T-c) (h2 : k <= p+T-2*c) :
    k <= (p-c)*(e+f)-p*e*f+T := by
  have u0 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= 1-e by grind) (show 0 <= 1-f by grind)) (show 0 <= T-k by grind)
  have u1 := Rat.mul_nonneg (Rat.mul_nonneg he (show 0 <= 1-f by grind)) (show 0 <= p+T-c-k by grind)
  have u2 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= 1-e by grind) hf) (show 0 <= p+T-c-k by grind)
  have u3 := Rat.mul_nonneg (Rat.mul_nonneg he hf) (show 0 <= p+T-2*c-k by grind)
  grind

-- LR: the likelihood ratio sign gives an explicit positive endpoint margin.
theorem mixed_endpoint_floor (mu al a p u v r : Rat)
    (hp : 0 <= p) (ha : mu*a <= al) (hv : v <= u) :
    p*mu*r*(1-u) <= p*(mu*r*(1-u)+(mu*a-al)*(v-u)) := by
  have h := Rat.mul_nonneg (show 0 <= al-mu*a by grind) (show 0 <= u-v by grind)
  have hh := Rat.mul_nonneg hp (show 0 <= (mu*a-al)*(v-u) by grind)
  grind

theorem affine_floor (e l r k : Rat) (he : 0 <= e) (he1 : e <= 1)
    (hl : k <= l) (hr : k <= r) : k <= (1-e)*l+e*r := by
  have a := Rat.mul_nonneg (show 0 <= 1-e by grind) (show 0 <= l-k by grind)
  have b := Rat.mul_nonneg he (show 0 <= r-k by grind)
  grind

-- If the mixture has mass C, the normalized centroid gap is at least k/2.
-- All hypotheses are scalar consequences of the positive-mixture proof.
theorem centroid_floor (C D w G k f : Rat)
    (hC : 0 < C) (hD : 0 < D) (hw : 0 < w)
    (hDC : D <= C) (hwC : w <= C) (hk : 0 <= k)
    (hG : k*C*C <= 2*G) (hf : G = D*w*f) : k <= 2*f := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hDC (Rat.le_of_lt hw)
  have h2 := Rat.mul_le_mul_of_nonneg_left hwC (Rat.le_of_lt hC)
  have h3 : D*w <= C*C := Rat.le_trans h1 h2
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 hk
  have h5 : k*D*w <= 2*G := by grind
  by_cases hn : k <= 2*f
  · exact hn
  · have h6 := Rat.mul_lt_mul_of_pos_left (show 2*f < k by grind) (Rat.mul_pos hD hw)
    grind

-- Finite perturbation certificate: Q=N'-lambda D', and the only loss
-- comes from a quadratic bound on the boundary-band crossing error.
theorem perturbation_gain (tau Q lambda K M N D N1 D1 N2 D2 : Rat)
    (ht : 0 <= tau) (hQ : 0 <= Q) (hl : 0 <= lambda)
    (hbase : N = lambda*D) (hder : Q = N1-lambda*D1)
    (hnum : N+tau*N1 <= N2) (hden : D2 <= D+tau*D1+K*tau*tau*M*M)
    (hsmall : 2*lambda*K*tau*M*M <= Q) :
    tau*Q <= 2*(N2-lambda*D2) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hden hl
  have h2 := Rat.mul_le_mul_of_nonneg_left hsmall ht
  have h3 : lambda*D2 <= lambda*D+tau*lambda*D1+lambda*K*tau*tau*M*M := by grind
  have h4 : 2*(lambda*K*tau*tau*M*M) <= tau*Q := by grind
  have h5 : tau*Q = tau*N1-tau*lambda*D1 := by rw [hder]; grind
  grind

#print axioms weighted_derivative_factor
#print axioms two_weighted_derivative_factor
#print axioms derivative_product_lower
#print axioms middle_angle_lower
#print axioms ll_uniform_floor
#print axioms mixed_endpoint_floor
#print axioms affine_floor
#print axioms centroid_floor
#print axioms perturbation_gain
end QuantitativeRadial10
