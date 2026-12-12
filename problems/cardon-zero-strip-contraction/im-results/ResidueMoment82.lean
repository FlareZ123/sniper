import Std
set_option linter.unusedVariables false

theorem residue_jet (t mu2 v gamma : Rat)
    (h : t * (v - mu2) <= 1 - 2 * v + mu2 - gamma) :
    (2+t)*v <= 1+(1+t)*mu2-gamma := by
  grind

theorem one_third_step (t k : Rat) (ht : 0 <= t) (ht1 : t <= 1)
    (hk : k <= t/3) : (2+t)*(1-k) >= 2 := by
  have h1 : t*(1-t) >= 0 := Rat.mul_nonneg ht (by grind)
  have h2 : (2+t)*(t/3-k) >= 0 := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem stationary_negative_q (t k v x2 q : Rat)
    (ht : 0 <= t) (ht1 : t <= 1) (hk0 : 0 <= k) (hk : k <= t/3)
    (hx : 0 <= x2) (hq : q = x2-1+k) (hn : q <= 0)
    (hv : (2+t)*v <= 1) :
    (1-t)*q*q+(6*v-2)*q+4*x2 >= 0 := by
  have h2 := one_third_step t k ht ht1 hk
  have h3 : 0 <= (2+t) := by grind
  have h4 : 0 <= 1-t := by grind
  have h5 : 0 <= -q := by grind
  have h7 : 0 <= (1-t)*(-q)*((2+t)*(1-k)-2) :=
    Rat.mul_nonneg (Rat.mul_nonneg h4 h5) (by grind)
  have h8 : 0 <= (-q)*(1-(2+t)*v) := Rat.mul_nonneg h5 (by grind)
  have h9 : 0 <= (2+t)*x2*(4-(1-t)*(-q)) := by
    apply Rat.mul_nonneg (Rat.mul_nonneg h3 hx)
    have ha : -q <= 1 := by grind
    have hb : 0 <= (1-t)*(1+q) := Rat.mul_nonneg h4 (by grind)
    grind
  have he : (2+t)*((1-t)*q*q+(6*v-2)*q+4*x2) =
      (1-t)*(-q)*((2+t)*(1-k)-2) + 6*((-q)*(1-(2+t)*v)) +
        (2+t)*x2*(4-(1-t)*(-q)) := by grind
  have hm : 0 <= (2+t)*((1-t)*q*q+(6*v-2)*q+4*x2) := by grind
  have hp : 0 < 2+t := by grind
  apply Rat.le_of_mul_le_mul_left (c := 2+t) _ hp
  grind

theorem stationary_nonnegative_q (t k v x2 q : Rat)
    (ht : 0 <= t) (ht1 : t <= 1) (hk : k <= t/3)
    (hx : 0 <= x2) (hq : q = x2-1+k) (hn : 0 <= q)
    (hv : 0 <= v) : (1-t)*q*q+(6*v-2)*q+4*x2 >= 0 := by
  have h1 : 0 <= (1-t)*q*q := Rat.mul_nonneg (Rat.mul_nonneg (by grind) hn) hn
  have h2 : 0 <= 6*v*q := Rat.mul_nonneg (by grind) hn
  grind
