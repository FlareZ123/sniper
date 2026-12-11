import Std

namespace FenceRankWords95

-- The non-record insertion weights and the one record insertion.
theorem plus_group (t r : Nat) : r + t = t + r := Nat.add_comm _ _

theorem minus_group (t k r : Nat) (_hr : r ≤ k + 1) :
    (k + 1 - r) + t = t + (k + 1 - r) := Nat.add_comm _ _

theorem plus_shift_cap (k r : Nat) (hr : r ≤ k) : r ≤ k := hr

theorem minus_shift_cap (k r : Nat) (hr : 1 ≤ r) :
    k + 1 - r ≤ k := by omega

-- At the final step, summing all plus or minus successors.
theorem plus_terminal (t k r : Nat) (hr : r ≤ k) :
    (t + r) + (k - r) * t = (k + 1 - r) * t + r := by
  have h : k + 1 - r = (k - r) + 1 := by omega
  rw [h, Nat.add_mul, Nat.one_mul]
  omega

theorem minus_terminal (t k r : Nat) (hr : 1 ≤ r) (hk : r ≤ k) :
    (t + (k + 1 - r)) + (r - 1) * t = r * t + (k + 1 - r) := by
  have h : r = (r - 1) + 1 := by omega
  conv => rhs; rw [h, Nat.add_mul, Nat.one_mul]
  omega

-- A preceding opposite sign excludes the extreme rank. With n=k+1,
-- shifts may be allocated among >=2 terminal monic factors.
theorem plus_terminal_cap (k r A : Nat) (hr : r + 1 ≤ k)
    (hA : k - 1 ≤ 2 * A) : r ≤ A * (k + 1 - r) := by
  have h : 2 ≤ k + 1 - r := by omega
  have h2 := Nat.mul_le_mul_left A h
  have h3 : A * 2 = 2 * A := Nat.mul_comm _ _
  omega

theorem minus_terminal_cap (k r A : Nat) (hr : 2 ≤ r) (hk : r ≤ k)
    (hA : k - 1 ≤ 2 * A) : k + 1 - r ≤ A * r := by
  have h2 := Nat.mul_le_mul_left A hr
  have h3 : A * 2 = 2 * A := Nat.mul_comm _ _
  omega

end FenceRankWords95
#print axioms FenceRankWords95.plus_group
#print axioms FenceRankWords95.minus_group
#print axioms FenceRankWords95.plus_shift_cap
#print axioms FenceRankWords95.minus_shift_cap
#print axioms FenceRankWords95.plus_terminal
#print axioms FenceRankWords95.minus_terminal
#print axioms FenceRankWords95.plus_terminal_cap
#print axioms FenceRankWords95.minus_terminal_cap
