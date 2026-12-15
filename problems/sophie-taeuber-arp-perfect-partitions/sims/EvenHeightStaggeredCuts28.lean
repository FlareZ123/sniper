import Lean

namespace EvenHeightStaggeredCuts28

def tri : Nat -> Nat
  | 0 => 0
  | n + 1 => tri n + n

theorem tri_succ (n : Nat) : tri (n + 1) = tri n + n := by
  rfl

theorem tri_pair (a : Nat) : tri (a + 1) + tri a = a * a := by
  induction a with
  | zero => rfl
  | succ a ih =>
      simp only [tri] at ih ⊢
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at *
      omega

-- For h=2a rows, the two gauges have offsets j-a and j-a+1.
-- Their signed sums are -a and +a; each absolute sum is a^2.
theorem left_signed_offset_sum (a : Nat) :
    -(Int.ofNat (tri (a + 1))) + Int.ofNat (tri a) = -(Int.ofNat a) := by
  simp [tri, Int.natCast_add]
  omega

theorem right_signed_offset_sum (a : Nat) :
    -(Int.ofNat (tri a)) + Int.ofNat (tri (a + 1)) = Int.ofNat a := by
  simp [tri, Int.natCast_add]
  omega

theorem left_absolute_offset_sum (a : Nat) : tri (a + 1) + tri a = a * a := by
  exact tri_pair a

theorem right_absolute_offset_sum (a : Nat) : tri a + tri (a + 1) = a * a := by
  simpa [Nat.add_comm] using tri_pair a

def errorBudget (a D : Nat) : Int := Int.ofNat D * Int.ofNat (a * a)

theorem staggered_average_error_bound (a D : Nat) (A eLeft eRight : Int)
    (hLl : -errorBudget a D <= eLeft)
    (hLu : eLeft <= errorBudget a D)
    (hRl : -errorBudget a D <= eRight)
    (hRu : eRight <= errorBudget a D) :
    -(2 * errorBudget a D) <= ((-(Int.ofNat a * A) + eLeft) + (Int.ofNat a * A + eRight)) ∧
      ((-(Int.ofNat a * A) + eLeft) + (Int.ofNat a * A + eRight)) <= 2 * errorBudget a D := by
  constructor <;> omega

end EvenHeightStaggeredCuts28
