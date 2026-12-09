import Std

namespace WangJointResidues4

-- Counting equal membership (the complement of the symmetric difference).
theorem equal_membership_count {α : Type} (xs : List α) (u v : α → Bool) :
    xs.length + 2 * xs.countP (fun x => u x && v x) =
      xs.countP u + xs.countP v + xs.countP (fun x => u x == v x) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases hu : u x <;> cases hv : v x <;>
      simp [hu, hv] at * <;> omega

-- An odd-order group has no proper subgroup of size greater than N/3.
-- Thus the equal-membership set of two distinct proper subgroups cannot
-- itself be proper: its size exceeds N/3 because the identity is common.
theorem agreement_too_large {α : Type} (xs : List α) (u v : α → Bool)
    (hu : 3 * xs.countP u ≤ xs.length)
    (hv : 3 * xs.countP v ≤ xs.length)
    (hi : 0 < xs.countP (fun x => u x && v x)) :
    xs.length < 3 * xs.countP (fun x => u x == v x) := by
  have h := equal_membership_count xs u v
  omega

-- Abstract signature lemma: use the subgroup index bound and a witness of
-- unequal membership. The result is not dependent on a cardinality cutoff.
theorem agreement_not_proper_or_all {α : Type} (xs : List α) (u v : α → Bool)
    (hu : 3 * xs.countP u ≤ xs.length)
    (hv : 3 * xs.countP v ≤ xs.length)
    (hi : 0 < xs.countP (fun x => u x && v x))
    (hd : ∃ x, x ∈ xs ∧ u x ≠ v x)
    (he : xs.countP (fun x => u x == v x) = xs.length ∨
          3 * xs.countP (fun x => u x == v x) ≤ xs.length) : False := by
  have hbig := agreement_too_large xs u v hu hv hi
  rcases he with he | he
  · obtain ⟨x, hx, hn⟩ := hd
    have htrue := (List.countP_eq_length.mp he) x hx
    exact hn (by simpa using htrue)
  · omega

-- Nonzero signature s cannot be a sum of two nonzero signatures. Thus a
-- contributing pair for the square of a Walsh polynomial has one zero.
theorem contributing_pair {n : Nat} (s x y : BitVec n)
    (_hs : s ≠ 0#n)
    (hfree : x ≠ 0#n → y ≠ 0#n → x ^^^ y ≠ s)
    (hxy : x ^^^ y = s) : (x = 0#n ∧ y = s) ∨ (x = s ∧ y = 0#n) := by
  by_cases hx : x = 0#n
  · left
    exact ⟨hx, by simpa [hx] using hxy⟩
  · right
    have hy : y = 0#n := by
      by_cases hy : y = 0#n
      · exact hy
      · exact False.elim (hfree hx hy hxy)
    exact ⟨by simpa [hy] using hxy, hy⟩

-- If the Walsh polynomial with constant coefficient 1 were idempotent
-- or squared to the constant 1, the coefficient of s in its square
-- would be 2*w_s, which cannot equal w_s or zero modulo 3.
theorem square_not_idempotent (w : Int) (hw : w % 3 ≠ 0) :
    (2*w) % 3 ≠ w % 3 := by omega

theorem square_not_one (w : Int) (hw : w % 3 ≠ 0) :
    (2*w) % 3 ≠ 0 := by omega

-- Overlap and finite-orbit filter: multiplying the stabilizer exponent
-- by the orbit bound reaches the prescribed common coordinate period.
theorem filter_period (r a b : Nat) : r ^ b * r ^ a = r ^ (a+b) := by
  rw [← Nat.pow_add, Nat.add_comm b a]

theorem orbit_weight_divisible (r k b e : Nat) (h : k ≤ b) :
    r ^ k ∣ r ^ b * e := by
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le h
  rw [hd, Nat.pow_add]
  exact ⟨r^d*e, by simp [Nat.mul_assoc]⟩

theorem sum_weight_divisible (m : Nat) (xs : List Nat)
    (h : ∀ x, x ∈ xs → m ∣ x) : m ∣ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons]
    exact Nat.dvd_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

-- Odd profile weights are unchanged modulo 3 by positive odd powers.
theorem odd_pow_mod_three (x k : Nat) (h : k % 2 = 1) : x^k % 3 = x % 3 := by
  have hk : k = 2 * (k / 2) + 1 := by omega
  have hpos : k > 0 := by omega
  have hr : x % 3 < 3 := Nat.mod_lt x (by decide)
  have hor : x % 3 = 0 ∨ x % 3 = 1 ∨ x % 3 = 2 := by omega
  rcases hor with hz | ho | ht
  · rw [Nat.pow_mod, hz, Nat.zero_pow hpos]
  · simp [Nat.pow_mod x k 3, ho]
  · rw [Nat.pow_mod, ht]
    rw [hk, Nat.pow_add, Nat.pow_mul]
    rw [Nat.mul_mod, Nat.pow_mod (2^2) (k/2) 3]
    simp

#print axioms equal_membership_count
#print axioms agreement_too_large
#print axioms agreement_not_proper_or_all
#print axioms contributing_pair
#print axioms square_not_idempotent
#print axioms square_not_one
#print axioms filter_period
#print axioms orbit_weight_divisible
#print axioms sum_weight_divisible
#print axioms odd_pow_mod_three

end WangJointResidues4
