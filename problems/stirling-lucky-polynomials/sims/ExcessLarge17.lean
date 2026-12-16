import Std

namespace ExcessLarge17

-- The deficit d absorbs the prefactor 2m in the last-internal layout bound.
theorem linear_le_six_pow (d : Nat) (hd : 1 ≤ d) : 4*d+2 ≤ 6^d := by
  induction d with
  | zero => omega
  | succ d ih =>
    by_cases h : d = 0
    · subst d
      decide
    · have h1 := ih (by omega)
      rw [Nat.pow_succ]
      omega

theorem prefactor_le_six_pow (m d : Nat) (hd : 1 ≤ d) (hm : m ≤ 2*d+1) : 2*m ≤ 6^d := by
  exact Nat.le_trans (by omega) (linear_le_six_pow d hd)

theorem small_cutoff (s T L x v : Nat) (hs : 1 ≤ s)
    (hT : 512*s^2 ≤ T) (hL : L ≤ 9*s) (hx : x ≤ 8*s) (hv : v ≤ s) :
    6*L^2 + x + v ≤ T+1 := by
  have hsq : L^2 ≤ (9*s)^2 := Nat.pow_le_pow_left hL 2
  have heq : (9*s)^2 = 81*s^2 := by rw [Nat.mul_pow]
  rw [heq] at hsq
  have hs2 : s ≤ s^2 := by
    rw [Nat.pow_two]
    exact Nat.le_mul_of_pos_left s (by omega)
  omega

theorem large_cutoff (s T : Nat) (hT : 512*s^2 ≤ T) :
    (16*8^8)*s^10 ≤ T^5 := by
  calc
    (16*8^8)*s^10 ≤ 512^5*s^10 := Nat.mul_le_mul_right _ (by decide)
    _ = (512*s^2)^5 := by rw [Nat.mul_pow, ← Nat.pow_mul]
    _ ≤ T^5 := Nat.pow_le_pow_left hT 5

-- If the base inequality holds then raising to s preserves it.
theorem large_cutoff_power (s T : Nat) (hT : 512*s^2 ≤ T) :
    ((16*8^8)*s^10)^s ≤ (T^5)^s := Nat.pow_le_pow_left (large_cutoff s T hT) s

#print axioms linear_le_six_pow
#print axioms prefactor_le_six_pow
#print axioms small_cutoff
#print axioms large_cutoff
#print axioms large_cutoff_power
end ExcessLarge17
