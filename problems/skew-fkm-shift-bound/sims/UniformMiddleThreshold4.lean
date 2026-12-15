import Std
set_option warningAsError true
namespace UniformMiddleThreshold4

-- The exact carry budget is strictly below one half.
theorem carryBudgetNumerator : 205 * 2 < 448 := by
  decide

-- The four-times quadratic arm threshold leaves a strict margin for both
-- the constant-stage and later aligned coefficient carries.
theorem armDominatesCarry (c S K : Nat) (hc : 1 <= c)
    (hs : 4 * (c + 2)^2 <= S) (hk : S <= K + 1) :
    4 * (c * c) + 1 <= K := by
  grind

theorem stageZeroBudget (c S K : Nat) (hc : 1 <= c)
    (hs : 4 * (c + 2)^2 <= S) (hk : S <= K + 1) :
    4 * (c * c) + 1 <= K := by
  exact armDominatesCarry c S K hc hs hk

theorem laterCarryArgument (c S K : Nat) (hc : 1 <= c)
    (hs : 4 * (c + 2)^2 <= S) (hk : S <= K + 1) :
    4 * (c * (c - 1)) + 1 <= K := by
  have hcc : c * (c - 1) <= c * c :=
    Nat.mul_le_mul_left c (Nat.sub_le c 1)
  have hmain := armDominatesCarry c S K hc hs hk
  calc
    4 * (c * (c - 1)) + 1 <= 4 * (c * c) + 1 :=
      Nat.add_le_add_right (Nat.mul_le_mul_left 4 hcc) 1
    _ <= K := hmain

theorem balancedOrUnequalResidueBound (r s c : Nat)
    (h : 4 * (c + 2)^2 <= min r s) :
    8 * (c * c) <= r + s + c := by
  have hr : 4 * (c + 2)^2 <= r := Nat.le_trans h (Nat.min_le_left r s)
  have hs : 4 * (c + 2)^2 <= s := Nat.le_trans h (Nat.min_le_right r s)
  grind

#print axioms carryBudgetNumerator
#print axioms armDominatesCarry
#print axioms stageZeroBudget
#print axioms laterCarryArgument
#print axioms balancedOrUnequalResidueBound

end UniformMiddleThreshold4
