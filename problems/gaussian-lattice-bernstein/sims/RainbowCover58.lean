import Std

namespace RainbowCover58

-- Deleting at most one position per bad subset gives this counting implication.
theorem sampled_bad_lower (b bad : Nat) (h : 2*b ≤ b + bad) : b ≤ bad := by
  omega

-- Clear denominators in b <= E bad <= (2b)^d P / t^d.
theorem fractional_bound (b t P : Nat) (d : Nat) (hb : 0 < b)
    (h : b * t^d ≤ (2*b)^d * P) : t^d ≤ 2^d * b^(d-1) * P := by
  cases d with
  | zero => simp at h ⊢; omega
  | succ d =>
    rw [Nat.mul_pow, Nat.pow_succ b d] at h
    simp only [Nat.succ_sub_one]
    have he : 2^(d+1) * (b^d*b) * P = b * (2^(d+1)*b^d*P) := by ac_rfl
    rw [he] at h
    exact Nat.le_of_mul_le_mul_left h hb

-- Integer-scaled algebra of the d=2 collision estimate.
theorem bipartite_cover_bound (b t P : Nat)
    (h : t*t ≤ b*(2*P)) : t^2 ≤ 2*b*P := by
  rw [Nat.pow_two]
  calc
    t*t ≤ b*(2*P) := h
    _ = 2*b*P := by ac_rfl

-- If all fractions have d*f < D, their sum cannot reach D
-- when there are d entries. The scaled strict bound is the
-- induction used in the fractional-cover threshold rule.
theorem sum_scaled_lt (d D : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, d*x < D) : d*xs.sum + xs.length ≤ xs.length*D := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : d*x < D := h x (by simp)
    have hxs : ∀ y ∈ xs, d*y < D := fun y hy => h y (by simp [hy])
    have ht := ih hxs
    simp only [List.sum_cons, Nat.mul_add, List.length_cons, Nat.add_mul]
    omega

theorem threshold_rounding (d D : Nat) (hd : 0 < d) (xs : List Nat)
    (hlen : xs.length = d) (hcover : D ≤ xs.sum)
    (hbad : ∀ x ∈ xs, d*x < D) : False := by
  have h := sum_scaled_lt d D xs hbad
  rw [hlen] at h
  have hm := Nat.mul_le_mul_left d hcover
  omega

-- In the diagonal support each point can be used at most d-1 times;
-- this induction is the exact total-length bound on such multiplicities.
theorem diagonal_multiplicity (d : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, x ≤ d-1) : xs.sum ≤ xs.length * (d-1) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ d-1 := h x (by simp)
    have hs : ∀ y ∈ xs, y ≤ d-1 := fun y hy => h y (by simp [hy])
    simp only [List.sum_cons, List.length_cons, Nat.add_mul]
    have ht := ih hs
    omega

end RainbowCover58
#print axioms RainbowCover58.sampled_bad_lower
#print axioms RainbowCover58.fractional_bound
#print axioms RainbowCover58.bipartite_cover_bound
#print axioms RainbowCover58.sum_scaled_lt
#print axioms RainbowCover58.threshold_rounding
#print axioms RainbowCover58.diagonal_multiplicity
