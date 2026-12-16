import Std.Tactic

namespace PhaseDeterminant139

-- The arithmetic obstruction at the end of the determinant argument.
theorem three_pow_mod_two (n : Nat) : 3 ^ n % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_mod, ih]

theorem two_pow_mod_two (n : Nat) (hn : 0 < n) : 2 ^ n % 2 = 0 := by
  cases n with
  | zero => omega
  | succ n =>
    rw [Nat.pow_succ, Nat.mul_mod]
    simp

theorem nonintegral_inverse_product (a b k : Nat) (hb : 0 < b) :
    3 ^ a ≠ 2 ^ b * k := by
  intro h
  have hmod := congrArg (fun x : Nat => x % 2) h
  rw [three_pow_mod_two, Nat.mul_mod, two_pow_mod_two b hb] at hmod
  simp at hmod

-- In a repeated coordinate type, the inverse weighted determinant product
-- is 3^(3*s*L) / 2^(2*s*L). It cannot be an integer.
theorem biased_cycle_impossible (s L k : Nat) (hs : 0 < s) (hL : 0 < L) :
    3 ^ (3*s*L) ≠ 2 ^ (2*s*L) * k := by
  apply nonintegral_inverse_product
  exact Nat.mul_pos (Nat.mul_pos (by decide) hs) hL

-- A finite real-valued potential cannot return to its initial value after
-- one or more strictly decreasing steps. The integer version is sufficient
-- to verify the direction and accumulated bound used in the valuation proof.
theorem telescope_drop (f : Nat → Int) (delta : Int)
    (h : ∀ i, f (i+1) + delta ≤ f i) (n : Nat) :
    f n + (Int.ofNat n)*delta ≤ f 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hh := h n
    rw [Int.ofNat_eq_natCast, Int.natCast_succ, Int.add_mul, Int.one_mul]
    rw [Int.ofNat_eq_natCast] at ih
    omega

theorem strict_drop_no_return (f : Nat → Int) (delta : Int)
    (hd : 0 < delta) (h : ∀ i, f (i+1) + delta ≤ f i)
    (n : Nat) (hn : 0 < n) : f n ≠ f 0 := by
  intro heq
  have ht := telescope_drop f delta h n
  rw [heq] at ht
  have hn' : 0 < (n : Int) := Int.natCast_pos.mpr hn
  have hp := Int.mul_pos hn' hd
  rw [Int.ofNat_eq_natCast] at ht
  omega

end PhaseDeterminant139

#print axioms PhaseDeterminant139.three_pow_mod_two
#print axioms PhaseDeterminant139.two_pow_mod_two
#print axioms PhaseDeterminant139.nonintegral_inverse_product
#print axioms PhaseDeterminant139.biased_cycle_impossible
#print axioms PhaseDeterminant139.telescope_drop
#print axioms PhaseDeterminant139.strict_drop_no_return
