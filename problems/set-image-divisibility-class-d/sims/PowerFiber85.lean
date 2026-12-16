import Std

namespace PowerFiber85

theorem mersenne_add (a b : Nat) :
    2 ^ (a + b) - 1 = (2 ^ a - 1) * 2 ^ b + (2 ^ b - 1) := by
  rw [Nat.pow_add, Nat.mul_sub_right_distrib, Nat.one_mul]
  have h1 : 0 < 2 ^ b := Nat.pow_pos (by decide)
  have h2 : 2 ^ b ≤ 2 ^ a * 2 ^ b := by
    have h : 1 ≤ 2 ^ a := Nat.pow_pos (by decide)
    simpa using Nat.mul_le_mul_right (2 ^ b) h
  omega

theorem mersenne_multiple (a k : Nat) : 2 ^ a - 1 ∣ 2 ^ (a * k) - 1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.mul_succ, Nat.add_comm (a*k) a, mersenne_add]
    exact Nat.dvd_add (Nat.dvd_mul_right _ _) ih

theorem mersenne_dvd_iff (a b : Nat) (ha : 0 < a) :
    (2 ^ a - 1 ∣ 2 ^ b - 1) ↔ a ∣ b := by
  constructor
  · intro h
    let r := b % a
    let k := b / a
    have hsplit : b = a * k + r := by
      simpa [r,k,Nat.add_comm] using (Nat.mod_add_div b a).symm
    have hmul := mersenne_multiple a k
    rw [hsplit, mersenne_add] at h
    have hterm : 2 ^ a - 1 ∣ (2 ^ (a*k) - 1) * 2 ^ r :=
      Nat.dvd_trans hmul (Nat.dvd_mul_right _ _)
    have hr : 2 ^ a - 1 ∣ 2 ^ r - 1 := (Nat.dvd_add_iff_right hterm).mpr h
    have hrlt : r < a := Nat.mod_lt _ ha
    by_cases hz : r = 0
    · exact Nat.dvd_of_mod_eq_zero hz
    · have hrpos : 0 < r := Nat.pos_of_ne_zero hz
      have hpow : 2 ^ r < 2 ^ a := Nat.pow_lt_pow_right (by decide) hrlt
      have hpowpos : 1 < 2 ^ r := by
        simpa using (Nat.pow_lt_pow_right (a:=2) (m:=0) (n:=r) (by decide) hrpos)
      have hle := Nat.le_of_dvd (show 0 < 2 ^ r - 1 by omega) hr
      omega
  · intro h
    obtain ⟨k, rfl⟩ := h
    exact mersenne_multiple a k

#print axioms mersenne_add
#print axioms mersenne_multiple
#print axioms mersenne_dvd_iff
end PowerFiber85
