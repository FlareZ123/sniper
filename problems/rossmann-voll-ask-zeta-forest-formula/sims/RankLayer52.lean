import Std

namespace Agent52

def defect (a b c d : Nat) : Nat :=
  max (max a b) (max c d) + max (max b c) (min (max a b) (max c d)) + min b c -
  (max (max a b) (max c d) + max (b+c) (min (max a b) (max c d)))

theorem defect_formula (a b c d : Nat) :
  defect a b c d = min (min b c) (min a d - max b c) := by
  unfold defect
  omega

theorem defect_nonnegative (a b c d : Nat) :
  max (max a b) (max c d) + max (b+c) (min (max a b) (max c d)) ≤
  max (max a b) (max c d) + max (max b c) (min (max a b) (max c d)) + min b c := by
  omega

theorem defect_ge_iff (a b c d t : Nat) (ht : 0 < t) :
  t ≤ defect a b c d ↔ t ≤ b ∧ t ≤ c ∧ max b c + t ≤ a ∧ max b c + t ≤ d := by
  rw [defect_formula]
  omega

theorem p4_binary_witness : defect 2 1 1 2 = 1 := by decide

end Agent52
