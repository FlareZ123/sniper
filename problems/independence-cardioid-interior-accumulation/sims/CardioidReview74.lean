import Std

set_option warningAsError true
set_option linter.unusedVariables false

namespace CardioidReview74

-- A quantitative Lipschitz bound for powers on the unit interval.
theorem pow_le_one (x : Rat) (hx : 0 <= x) (h1 : x <= 1) (n : Nat) :
    x^n <= 1 := by
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih =>
    rw [Rat.pow_succ]
    have h := Rat.mul_le_mul_of_nonneg_right ih hx
    grind

theorem power_monotone (a b : Rat) (ha : 0 <= a) (hab : a <= b) (n : Nat) :
    a^n <= b^n := by
  have hb : 0 <= b := by grind
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    have hn : 0 <= a^n := Rat.pow_nonneg ha
    have h1 := Rat.mul_le_mul_of_nonneg_left hab hn
    have h2 := Rat.mul_le_mul_of_nonneg_right ih hb
    grind

theorem power_difference_bound (a b : Rat) (ha : 0 <= a) (hab : a <= b)
    (hb : b <= 1) (n : Nat) : b^n-a^n <= (n : Rat)*(b-a) := by
  have hb0 : 0 <= b := by grind
  have ha1 : a <= 1 := by grind
  induction n with
  | zero => simp [Rat.pow_zero]; grind
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    have hp : a^n <= 1 := pow_le_one a ha ha1 n
    have hd : 0 <= b^n-a^n := by
      have h := power_monotone a b ha hab n
      grind
    have h1 := Rat.mul_le_mul_of_nonneg_left hb hd
    have h2 := Rat.mul_le_mul_of_nonneg_right hp (show 0 <= b-a by grind)
    have hid : b^n*b-a^n*a = b*(b^n-a^n)+a^n*(b-a) := by grind
    rw [hid]
    have hcast : ((n+1 : Nat) : Rat) = (n : Rat)+1 := by
      rw [Rat.natCast_add]; rfl
    rw [hcast]
    grind

-- The degree-(k+1) normalized branch polynomial on the real ray.
def ray (k : Nat) (r v : Rat) : Rat := v^(k+1)-((k+1 : Nat) : Rat)*r*v+(k : Rat)

theorem ray_decreasing (k : Nat) (r a b : Rat) (hr : 1 < r)
    (ha : 0 <= a) (hab : a < b) (hb : b <= 1) : ray k r b < ray k r a := by
  have hp := power_difference_bound a b ha (Rat.le_of_lt hab) hb (k+1)
  have hn : 0 < ((k+1 : Nat) : Rat) := by exact_mod_cast Nat.succ_pos k
  have hpos : 0 < ((k+1 : Nat) : Rat)*(r-1)*(b-a) :=
    Rat.mul_pos (Rat.mul_pos hn (by grind)) (by grind)
  unfold ray
  grind

theorem ray_zero_bound (k : Nat) (r v : Rat) (hv0 : 0 < v) (hv1 : v < 1)
    (hz : ray k r v = 0) : r*v < 1 := by
  have hp : v^k <= 1 := pow_le_one v (Rat.le_of_lt hv0) (Rat.le_of_lt hv1) k
  have h := Rat.mul_le_mul_of_nonneg_right hp (Rat.le_of_lt hv0)
  have hn : 0 < ((k+1 : Nat) : Rat) := by exact_mod_cast Nat.succ_pos k
  have hc : ((k+1 : Nat) : Rat) = (k : Rat)+1 := by rw [Rat.natCast_add]; rfl
  have hpow : v^(k+1) < 1 := by rw [Rat.pow_succ]; grind
  unfold ray at hz
  by_cases hlt : r*v < 1
  · exact hlt
  · have hprod := Rat.mul_le_mul_of_nonneg_left (show 1 <= r*v by grind) (Rat.le_of_lt hn)
    grind

theorem ray_increment (k : Nat) (v : Rat) :
    ray (k+1) 1 v = ray k 1 v+(1-v)*(1-v^(k+1)) := by
  unfold ray
  rw [show (k+1+1 : Nat) = (k+1)+1 by rfl, Rat.pow_succ v (k+1)]
  rw [Rat.natCast_add (k+1) 1, Rat.natCast_add k 1]
  grind

theorem ray_positive (k : Nat) (hk : 0 < k) (v : Rat) (hv0 : 0 <= v)
    (hv1 : v < 1) : 0 < ray k 1 v := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [ray_increment]
    have hp := pow_le_one v hv0 (Rat.le_of_lt hv1) k
    have hh := Rat.mul_le_mul_of_nonneg_right hp hv0
    have hpow : v^(k+1) < 1 := by rw [Rat.pow_succ]; grind
    have hpos := Rat.mul_pos (show 0 < 1-v by grind) (show 0 < 1-v^(k+1) by grind)
    by_cases hk0 : k=0
    · subst k
      have hz : ray 0 1 v = 0 := by unfold ray; simp [Rat.pow_succ, Rat.pow_zero]; grind
      grind
    · have hprev := ih (by omega)
      grind

-- At the limiting ramification parameter, no root lies below 1.
theorem ray_limit_unique (k : Nat) (hk : 0 < k) (v : Rat) (hv0 : 0 <= v)
    (hv1 : v <= 1) (hz : ray k 1 v = 0) : v=1 := by
  by_cases he : v=1
  · exact he
  · have hh := ray_positive k hk v hv0 (by grind)
    grind

#print axioms pow_le_one
#print axioms power_monotone
#print axioms power_difference_bound
#print axioms ray_decreasing
#print axioms ray_zero_bound
#print axioms ray_increment
#print axioms ray_positive
#print axioms ray_limit_unique

end CardioidReview74
