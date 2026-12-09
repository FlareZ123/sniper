import Std

namespace DesaiEffectiveResidue26

/-- A positive integer multiple of d lying in (0,d] equals d. -/
theorem unique_multiple (d a k : Int) (hd : 0 < d) (ha : 0 < a) (hle : a ≤ d)
    (he : a = d*k) : a = d := by
  have hk : 1 ≤ k := by
    by_cases h : 1 ≤ k
    · exact h
    · have hh := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ d) (by omega : k ≤ 0)
      omega
  have hdk := Int.mul_le_mul_of_nonneg_left hk (by omega : 0 ≤ d)
  simp at hdk
  omega

/-- Maximal common mass, first gate: the exact divisibility forces saturation. -/
theorem maximal_common_mass_gate (d c k : Int) (hd : 4 ≤ d) (hc : 0 ≤ c)
    (hm : 2*c ≤ d-2) (hdiv : 2*(c+1)=d*k) : 2*c=d-2 := by
  have h := unique_multiple d (2*(c+1)) k (by omega) (by omega) (by omega) hdiv
  omega

/-- If an integer multiple of positive d is strictly between 0 and d,
    there is a contradiction. -/
theorem no_small_multiple (d a k : Int) (hd : 0 < d) (ha : 0 < a) (hlt : a < d)
    (he : a=d*k) : False := by
  have h := unique_multiple d a k hd ha (by omega) he
  omega

/-- First residue of a near-maximal all-transposition tail. -/
theorem transposition_first (d r k : Int) (hd : 11 ≤ d)
    (hr : 0 ≤ r) (hr' : r ≤ d+1) (he : r+1=d*k) : r=d-1 := by
  have hk : 1 ≤ k := by
    by_cases h : 1 ≤ k
    · exact h
    · have hh := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ d) (by omega : k ≤ 0)
      omega
  have hk' : k < 2 := by
    by_cases h : k < 2
    · exact h
    · have hh := Int.mul_le_mul_of_nonneg_left (by omega : 2 ≤ k) (by omega : 0 ≤ d)
      rw [Int.mul_comm d 2] at hh
      omega
  have hk1 : k=1 := by omega
  rw [hk1, Int.mul_one] at he
  omega

/-- Second residue: r+3 divisible by d, 2r divisible by d+1,
    0 <= r <= 2(d+2), d odd >=11. No such integer exists. -/
theorem transposition_second (d r k t v : Int) (hd : 11 ≤ d)
    (hodd : d+1=2*v) (hr : 0 ≤ r) (hr' : r ≤ 2*(d+2))
    (h1 : r+3=d*k) (h2 : 2*r=(d+1)*t) : False := by
  have hv : 6 ≤ v := by omega
  have hk : 1 ≤ k := by
    by_cases h : 1 ≤ k
    · exact h
    · have hh := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ d) (by omega : k ≤ 0)
      omega
  have hk' : k < 3 := by
    by_cases h : k < 3
    · exact h
    · have hh := Int.mul_le_mul_of_nonneg_left (by omega : 3 ≤ k) (by omega : 0 ≤ d)
      rw [Int.mul_comm d 3] at hh
      omega
  have hm : r=v*t := by
    rw [hodd, Int.mul_assoc] at h2
    omega
  have hcases : k=1 ∨ k=2 := by omega
  rcases hcases with h | h
  · rw [h, Int.mul_one] at h1
    have hvt : v*(2-t)=4 := by
      rw [Int.mul_sub, Int.mul_comm v 2, ← hm]
      omega
    exact no_small_multiple v 4 (2-t) (by omega) (by omega) (by omega) hvt.symm
  · rw [h, Int.mul_comm d 2] at h1
    have hvt : v*(4-t)=5 := by
      rw [Int.mul_sub, Int.mul_comm v 4, ← hm]
      omega
    exact no_small_multiple v 5 (4-t) (by omega) (by omega) (by omega) hvt.symm

/-- Integer-scaled exact closed interval: an integer less than one away
    from the closed interval with integral endpoints belongs to it. -/
theorem exact_integer_interval (x a b : Int) (ha : a-1 < x) (hb : x < b+1) : a ≤ x ∧ x ≤ b := by
  omega

#print axioms unique_multiple
#print axioms maximal_common_mass_gate
#print axioms transposition_first
#print axioms transposition_second
#print axioms exact_integer_interval
end DesaiEffectiveResidue26
