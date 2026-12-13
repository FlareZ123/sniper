import Std

-- Exponents in units of 1/96: induction a=12, one-width tail b=21,
-- extraction e=32, coarser tail c=42. These rational margins are exact.
theorem alias_exponent_slack :
    32 < 4 * (21 - 12) ∧ 32 < 42 ∧ 42 < 4 * 12 := by decide

theorem alias_tail_fine (u v : Nat) (h : 4*u ≤ v) :
    32*u + 12*v + 4*u ≤ 21*v := by omega

theorem alias_tail_coarse (u v : Nat) (h : 4*u ≤ v) :
    32*u + 12*v + 4*u ≤ 42*v := by omega

theorem alias_separation (u : Nat) : 32*u + 10*u = 42*u := by omega

theorem alias_scale_margin (R : Nat) (h : 2 ≤ R) : 48 ≤ 12*R*R := by
  have h1 : 4 ≤ R*R := by
    have hh := Nat.mul_le_mul h h
    simpa using hh
  have hh := Nat.mul_le_mul_left 12 h1
  simpa [Nat.mul_assoc] using hh

theorem alias_double_scale (t T R : Nat) (h1 : T ≤ 2*t) (h2 : 2 ≤ R) : T ≤ R*t := by
  exact Nat.le_trans h1 (Nat.mul_le_mul_right t h2)

#print axioms alias_exponent_slack
#print axioms alias_tail_fine
#print axioms alias_tail_coarse
#print axioms alias_separation
#print axioms alias_scale_margin
#print axioms alias_double_scale
