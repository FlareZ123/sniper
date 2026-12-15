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

-- The two straight gauges have offsets j-a and j-(a-1), for 0 <= j < 2a.
-- Their signed sums are -a and +a, while each absolute sum is a^2.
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

theorem tri_pair_double (a : Nat) : 2 * tri (a + 1) = a * (a + 1) := by
  have hp := tri_pair a
  have hs := tri_succ a
  rw [Nat.mul_succ]
  omega

-- A single bent separator uses s=a below the middle row and s=a-1 above.
-- Its lower offsets are -a,...,-1 and its upper offsets are 1,...,a.
def staggeredSignedSum (a : Nat) : Int :=
  -(Int.ofNat (tri (a + 1))) + Int.ofNat (tri (a + 1))

def staggeredAbsoluteSum (a : Nat) : Nat := 2 * tri (a + 1)

theorem staggered_signed_offsets_cancel (a : Nat) : staggeredSignedSum a = 0 := by
  simp only [staggeredSignedSum]
  omega

theorem staggered_absolute_offset_total (a : Nat) :
    staggeredAbsoluteSum a = a * (a + 1) := by
  exact tri_pair_double a

theorem bent_staggered_error_bound (a D : Nat) (eLower eUpper : Int)
    (hLl : -(Int.ofNat D * Int.ofNat (tri (a + 1))) <= eLower)
    (hLu : eLower <= Int.ofNat D * Int.ofNat (tri (a + 1)))
    (hUl : -(Int.ofNat D * Int.ofNat (tri (a + 1))) <= eUpper)
    (hUu : eUpper <= Int.ofNat D * Int.ofNat (tri (a + 1))) :
    -(2 * (Int.ofNat D * Int.ofNat (tri (a + 1)))) <= eLower + eUpper ∧
      eLower + eUpper <= 2 * (Int.ofNat D * Int.ofNat (tri (a + 1))) := by
  constructor <;> omega

theorem bent_staggered_cap_difference_bound (a D : Nat) (A eLower eUpper : Int)
    (hLl : -(Int.ofNat D * Int.ofNat (tri (a + 1))) <= eLower)
    (hLu : eLower <= Int.ofNat D * Int.ofNat (tri (a + 1)))
    (hUl : -(Int.ofNat D * Int.ofNat (tri (a + 1))) <= eUpper)
    (hUu : eUpper <= Int.ofNat D * Int.ofNat (tri (a + 1))) :
    -(2 * (Int.ofNat D * Int.ofNat (tri (a + 1)))) <=
      (Int.ofNat (tri (a + 1)) * A + eLower) +
        (-(Int.ofNat (tri (a + 1)) * A) + eUpper) ∧
      (Int.ofNat (tri (a + 1)) * A + eLower) +
        (-(Int.ofNat (tri (a + 1)) * A) + eUpper) <=
          2 * (Int.ofNat D * Int.ofNat (tri (a + 1))) := by
  constructor <;> omega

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
