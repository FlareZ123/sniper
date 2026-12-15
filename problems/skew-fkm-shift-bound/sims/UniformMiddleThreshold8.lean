import Std
set_option warningAsError true
namespace UniformMiddleThreshold8

-- The arm threshold leaves a quadratic margin for both radix-carry stages.
theorem armDominatesCarry (c S K : Nat) (hc : 1 <= c)
    (hs : 8 * (c + 2)^2 <= S) (hk : S <= K + 1) :
    8 * (c * c) <= K := by
  grind

theorem stageZeroBudget (c S K : Nat) (hc : 1 <= c)
    (hs : 8 * (c + 2)^2 <= S) (hk : S <= K + 1) :
    8 * (c * c) <= K := by
  exact armDominatesCarry c S K hc hs hk

theorem laterCarryArgument (c S K : Nat) (hc : 1 <= c)
    (hs : 8 * (c + 2)^2 <= S) (hk : S <= K + 1) :
    8 * (c * (c - 1)) <= K := by
  have hcc : c * (c - 1) <= c * c :=
    Nat.mul_le_mul_left c (Nat.sub_le c 1)
  have hmain := armDominatesCarry c S K hc hs hk
  calc
    8 * (c * (c - 1)) <= 8 * (c * c) := Nat.mul_le_mul_left 8 hcc
    _ <= K := hmain

theorem balancedOrUnequalResidueBound (r s c : Nat)
    (h : 8 * (c + 2)^2 <= min r s) :
    16 * (c * c) <= r + s + c := by
  have hr : 8 * (c + 2)^2 <= r := Nat.le_trans h (Nat.min_le_left r s)
  have hs : 8 * (c + 2)^2 <= s := Nat.le_trans h (Nat.min_le_right r s)
  grind

#print axioms armDominatesCarry
#print axioms stageZeroBudget
#print axioms laterCarryArgument
#print axioms balancedOrUnequalResidueBound

end UniformMiddleThreshold8
