import Std
namespace ClusterPeriod114

/-- The arithmetic shift on positive residues modulo 4 when p = 3 mod 4. -/
def shift4 (c : Nat) : Nat := if c = 4 then 4 else 4-c

theorem shift4_involution (c : Nat) (hc : 1 ≤ c ∧ c ≤ 4) : shift4 (shift4 c) = c := by
  unfold shift4
  split <;> split <;> omega

theorem shift4_range (c : Nat) (hc : 1 ≤ c ∧ c ≤ 4) : 1 ≤ shift4 c ∧ shift4 c ≤ 4 := by
  unfold shift4
  split <;> omega

theorem shift4_from_residue (p c t : Nat) (hp : p%4 = 3)
    (hc : 1 ≤ c ∧ c ≤ 4) (ht : 1 ≤ t ∧ t ≤ 4)
    (hmod : (p*t)%4 = c%4) : t = shift4 c := by
  rw [Nat.mul_mod, hp] at hmod
  unfold shift4
  split <;> omega

/-- If the quotient is exact, the shift enters and remains in 1..D once c does. -/
theorem shift_in_range (p D c r t : Nat) (hp : 0 < p) (hD : 0 < D)
    (hc : 1 ≤ c ∧ c ≤ D) (hr : r < p) (ht : p*t = c+D*r) :
    1 ≤ t ∧ t ≤ D := by
  have h1 : D*r < D*p := Nat.mul_lt_mul_of_pos_left hr hD
  have h2 : D*(r+1) ≤ D*p := Nat.mul_le_mul_left D (by omega)
  rw [Nat.mul_add, Nat.mul_one] at h2
  have htpos : 1 ≤ t := by
    by_cases hz : t=0
    · simp [hz] at ht; omega
    · omega
  have htp : p*t ≤ p*D := by
    rw [ht, Nat.mul_comm p D]
    omega
  exact ⟨htpos, Nat.le_of_mul_le_mul_left htp hp⟩

/-- Iteration of the exact shift on positive residues modulo 4 is period two. -/
def iterateShift : Nat → Nat → Nat
  | 0,c => c
  | n+1,c => shift4 (iterateShift n c)

theorem iterateShift_range (c : Nat) (hc : 1 ≤ c ∧ c ≤ 4) :
    ∀ n, 1 ≤ iterateShift n c ∧ iterateShift n c ≤ 4 := by
  intro n
  induction n with
  | zero => exact hc
  | succ n ih => exact shift4_range _ ih

theorem iterateShift_period (c : Nat) (hc : 1 ≤ c ∧ c ≤ 4) (n : Nat) :
    iterateShift (n+2) c = iterateShift n c := by
  exact shift4_involution _ (iterateShift_range c hc n)

/-- Nonnegative multiplier exponent in the normalized H formula. -/
theorem multiplier_exponent (p j t W : Nat) (hp : 3 ≤ p) (h : p^t ≤ j) (hW : 0 < W) :
    2*t ≤ W*(j-1) := by
  have hpow : 2*t+1 ≤ p^t := by
    clear h
    induction t with
    | zero => simp
    | succ t ih =>
      rw [Nat.pow_succ]
      have h1 := Nat.mul_le_mul_right 3 ih
      have h2 := Nat.mul_le_mul_left (p^t) hp
      omega
  have hh : j-1 ≤ W*(j-1) := by
    have hs := Nat.mul_le_mul_right (j-1) (show 1 ≤ W by omega)
    simpa using hs
  omega

#print axioms shift4_involution
#print axioms shift4_range
#print axioms shift4_from_residue
#print axioms shift_in_range
#print axioms iterateShift_range
#print axioms iterateShift_period
#print axioms multiplier_exponent
end ClusterPeriod114
