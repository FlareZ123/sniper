import Std

namespace ForestDoubleTie74

-- The strict cut inequalities leave at least two unused degrees.
theorem gap_budget (a b s d B U V : Nat)
    (hd : a + b = s + d) (hu : a + U < s) (hv : b + V < B) :
    U + V + d + 2 <= B := by omega

-- The arithmetic core of the ramification/hull contradiction.
theorem scaled_hull_budget (k q r f : Nat)
    (hq : 2 <= q) (_hr : 0 < r) (hidx : r <= 4 * q)
    (hm : q * (k + r) < f * r) : k + q + 1 <= 4 * f := by
  have hqr : q * r <= q * (k + r) := Nat.mul_le_mul_left q (by omega)
  have hqf : q < f := by
    apply Nat.lt_of_not_ge; intro h
    have hh := Nat.mul_le_mul_right r h
    omega
  let t := f - q
  have hft : f = q + t := by omega
  rw [hft, Nat.add_mul, Nat.mul_add] at hm
  have ht : q * k < t * r := by omega
  have htr := Nat.mul_le_mul_left t hidx
  have heq : t * (4 * q) = q * (4 * t) := by ac_rfl
  rw [heq] at htr
  have hk : k < 4 * t := by
    apply Nat.lt_of_not_ge; intro h
    have hh := Nat.mul_le_mul_left q h
    omega
  omega

-- The common lattice step cancels before applying the structural bound.
theorem unscaled_hull_budget (h d r k q f B M : Nat)
    (_hh : 0 < h) (hr : 0 < r) (hq : 2 <= q)
    (hd : d = h * r) (hM : M = f * d)
    (hB : h * k + d < B) (hm : q * B < M)
    (hidx : r <= 4 * q) : k + q + 1 <= 4 * f := by
  have hb : q * (h * k + d) < q * B := Nat.mul_lt_mul_of_pos_left hB (by omega)
  have hf : h * (q * (k + r)) < h * (f * r) := by
    rw [hd] at hb hM
    have e1 : q * (h * k + h * r) = h * (q * (k + r)) := by
      rw [← Nat.mul_add]
      ac_rfl
    have e2 : f * (h * r) = h * (f * r) := by ac_rfl
    rw [e1] at hb
    rw [e2] at hM
    omega
  have hscaled : q * (k + r) < f * r := by
    apply Nat.lt_of_not_ge; intro hc
    have he := Nat.mul_le_mul_left h hc
    omega
  exact scaled_hull_budget k q r f hq hr hidx hscaled

-- Equal profiles: the consecutive binary carry identity.
theorem carry_step (k : Nat) : 2 ^ k + 2 ^ k = 2 ^ (k + 1) := by
  rw [Nat.pow_succ]
  omega

-- In the equal-profile residual the only consecutive carry sequence
-- with valuation strictly above the doubled degree has length one.
theorem equal_profile_length (k d : Nat) (hk : 0 < k) (_hd : 0 < d)
    (hv : 2 * (k * d) < (k + 2) * d) : k = 1 := by
  have h : k < 2 := by
    apply Nat.lt_of_not_ge; intro hn
    have he : k + 2 <= 2 * k := by omega
    have hh := Nat.mul_le_mul_right d he
    rw [Nat.mul_assoc] at hh
    omega
  omega

end ForestDoubleTie74

#print axioms ForestDoubleTie74.gap_budget
#print axioms ForestDoubleTie74.scaled_hull_budget
#print axioms ForestDoubleTie74.unscaled_hull_budget
#print axioms ForestDoubleTie74.carry_step
#print axioms ForestDoubleTie74.equal_profile_length
