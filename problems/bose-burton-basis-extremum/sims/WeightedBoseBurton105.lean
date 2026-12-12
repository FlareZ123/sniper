import Std

-- All certificates are scalar portions of the analytic argument, not a
-- formalization of matroid theory or Fourier analysis.
theorem weight_cap (q : Nat) (hq : 2 <= q) :
    q + 2 + (q - 1) <= 5 * (q - 1) := by omega

theorem duplicate_variance_margin (q s : Nat) (hq : 2 <= q) :
    q * s + 2 * (q - 1) <= 2 * (q - 1) * (s + 1) := by
  have h : q <= 2 * (q - 1) := by omega
  calc
    q * s + 2 * (q - 1) <= 2 * (q - 1) * s + 2 * (q - 1) :=
      Nat.add_le_add_right (Nat.mul_le_mul_right s h) _
    _ = 2 * (q - 1) * (s + 1) := by rw [Nat.mul_add, Nat.mul_one]

theorem near_flat_budget : 2 * 16 + 4 * 3 < 3 * 16 := by decide

theorem moment_repair_budget : 34 * 8 < 512 := by decide

theorem dependent_tail_budget : 20 * 16 < 3 * 1024 := by decide

theorem pair_variation_budget (q : Nat) (hq : 2 <= q) :
    8 * 16 <= 1024 * q := by omega

theorem coefficient_variation_budget : 32 * 16 < 3 * 1024 := by decide

theorem positive_flat_margin (p : Nat) (hp : 3 <= p) :
    2 * (p - 1) >= 4 := by omega

#print axioms weight_cap
#print axioms duplicate_variance_margin
#print axioms near_flat_budget
#print axioms moment_repair_budget
#print axioms dependent_tail_budget
#print axioms pair_variation_budget
#print axioms coefficient_variation_budget
#print axioms positive_flat_margin
