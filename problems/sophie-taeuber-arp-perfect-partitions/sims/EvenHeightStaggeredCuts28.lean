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

theorem bent_staggered_cap_difference_bound (a D : Nat) (A eAdd eDelete : Int)
    (hA0 : 0 <= eAdd)
    (hA : eAdd <= Int.ofNat D * Int.ofNat (tri (a + 1)))
    (hD0 : 0 <= eDelete)
    (hD : eDelete <= Int.ofNat D * Int.ofNat (tri (a + 1))) :
    -(Int.ofNat D * Int.ofNat (tri (a + 1))) <=
      (Int.ofNat (tri (a + 1)) * A + eAdd) -
        (Int.ofNat (tri (a + 1)) * A + eDelete) ∧
      (Int.ofNat (tri (a + 1)) * A + eAdd) -
        (Int.ofNat (tri (a + 1)) * A + eDelete) <=
          Int.ofNat D * Int.ofNat (tri (a + 1)) := by
  constructor <;> omega

-- Piecewise column reindexing for the bent cut: lower rows use column i+1,
-- upper rows use column i. The only transverse second-difference defects
-- occur at the two rows adjacent to the central seam.
def hybridQ (q : Nat -> Int -> Int) (a j : Nat) (i : Int) : Int :=
  if j < a then q j (i + 1) else q j i

def rowSecond (f : Nat -> Int) (j : Nat) : Int :=
  f (j + 1) - 2 * f j + f (j - 1)

def columnDrop (q : Nat -> Int -> Int) (j : Nat) (i : Int) : Int :=
  q j i - q j (i + 1)

theorem hybrid_lower_seam_identity (q : Nat -> Int -> Int) (a : Nat)
    (ha : 2 <= a) (i : Int) :
    rowSecond (fun j => hybridQ q a j i) (a - 1) =
      rowSecond (fun j => q j (i + 1)) (a - 1) + columnDrop q a i := by
  have h1 : a - 1 < a := by omega
  have h2 : a - 2 < a := by omega
  have h3 : a - 1 + 1 = a := by omega
  have h4 : a - 1 - 1 = a - 2 := by omega
  simp [rowSecond, hybridQ, columnDrop, h1, h2, h3, h4]
  ring

theorem hybrid_upper_seam_identity (q : Nat -> Int -> Int) (a : Nat)
    (ha : 2 <= a) (i : Int) :
    rowSecond (fun j => hybridQ q a j i) a =
      rowSecond (fun j => q j i) a - columnDrop q (a - 1) i := by
  have h1 : a - 1 < a := by omega
  have h2 : ¬ a < a := by omega
  have h3 : ¬ a + 1 < a := by omega
  simp [rowSecond, hybridQ, columnDrop, h1, h2, h3]
  ring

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
