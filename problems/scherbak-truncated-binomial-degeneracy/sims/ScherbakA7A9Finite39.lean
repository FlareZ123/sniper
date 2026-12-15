import Lean
import Lean.Elab.Tactic.Omega

namespace ScherbakA7A9Finite39

/-- Number of admissible c values for a fixed (a,b), with
    b < c < 5(a+b-1). -/
def cChoices (a b : Nat) : Nat :=
  5 * (a + b - 1) - (b + 1)

/-- Sum over every b in [a+1,7a-1], represented by its zero-based index. -/
def pairCount (a : Nat) : Nat :=
  (List.range (6 * a - 1)).foldl
    (fun total i => total + cChoices a (a + 1 + i)) 0

def maxC (a : Nat) : Nat := 40 * a - 11

theorem c_is_bounded (a b c : Nat)
    (hba : a < b) (hb : b < 7 * a)
    (hc : c < 5 * (a + b - 1)) : c ≤ maxC a := by
  simp [maxC]
  omega

theorem max_c_is_attained (a : Nat) (ha : 7 ≤ a) :
    ∃ b c, a < b ∧ b < 7 * a ∧ b < c ∧
      c < 5 * (a + b - 1) ∧ c = maxC a := by
  refine ⟨7 * a - 1, 40 * a - 11, ?_⟩
  simp [maxC]
  omega

theorem a7_pair_count : pairCount 7 = 5781 := by decide
theorem a8_pair_count : pairCount 8 = 7614 := by decide
theorem a9_pair_count : pairCount 9 = 9699 := by decide
theorem total_pair_count :
    pairCount 7 + pairCount 8 + pairCount 9 = 23094 := by
  rw [a7_pair_count, a8_pair_count, a9_pair_count]

theorem a7_max_c : maxC 7 = 269 := by decide
theorem a8_max_c : maxC 8 = 309 := by decide
theorem a9_max_c : maxC 9 = 349 := by decide

end ScherbakA7A9Finite39
