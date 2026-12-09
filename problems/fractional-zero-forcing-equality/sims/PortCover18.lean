import Std
namespace PortCover18

-- A fort count inequality once one of the selected minimum seed sets
-- has an extra hit in the no-C' case.  For a positive C' count, S0
-- already accounts for all excess.
theorem branch_excess (a c s0 other : Nat)
    (hs0 : 1 ≤ s0) (ha : a ≤ s0)
    (hcase : c = 0 → 0 < a → a ≤ (s0 - 1) + other) :
    a ≤ c + (s0 - 1) + other := by
  by_cases hc : c = 0
  · by_cases hz : a = 0
    · omega
    · have h := hcase hc (by omega)
      omega
  · omega

theorem cover_total (m k a c : Nat)
    (hm : 1 ≤ m) (hk : a ≤ k) (hc : a = c + 1) :
    m*k + c - a = m*k - 1 := by
  have hmk : k ≤ m*k := by
    have h := Nat.mul_le_mul_right k hm
    simpa using h
  omega

theorem cover_strict (m k a c : Nat)
    (hm : 1 ≤ m) (hk : a ≤ k) (hc : a = c + 1) :
    m*k+c-a < m*k := by
  rw [cover_total m k a c hm hk hc]
  have hmk : k ≤ m*k := by
    have h := Nat.mul_le_mul_right k hm
    simpa using h
  omega

-- Each of m seed sets hits a fort; excess accounting proves coverage.
theorem excess_to_cover (m a c total : Nat) (hm : m ≤ total)
    (h : a ≤ c + (total-m)) : m + a ≤ total+c := by omega

end PortCover18
#print axioms PortCover18.branch_excess
#print axioms PortCover18.cover_total
#print axioms PortCover18.cover_strict
#print axioms PortCover18.excess_to_cover
