import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace UniformMiddle3

-- Hook summation operator on L_j after cancelling L_{j-1}.
theorem hookOperator (t s j : Int) :
  (t+s-1)*(t+j-1)-(t-1)^2=(s+j)*(t+j-1)-j^2 := by grind

-- Telescoping difference after the common chain factors are cancelled.
theorem correctionTelescoping (t a s : Int) :
  (t+1)*(t+a)*(t+s)-t^3 =
  (a+s+1)*t^2+a*s*t+((t+a)*(t+s)-t^2) := by grind

theorem correctionCarry (a s : Int) :
  a*(a+s+1)-a*s=a*(a+1) := by grind

-- Quantitative positive-degree and integer carry budgets.
theorem threshold (c S K : Nat) (_hc : 1 <= c)
    (hs : 64*(c+2)^2 <= S) (hk : S <= K+1) :
    64*c^2 <= K ∧ 64*c^2 <= S ∧ 32*c*(c+1) <= S := by grind

theorem carryBudget (c S K : Nat) (_hc : 1 <= c)
    (hs : 64*(c+2)^2 <= S) (hk : S <= K+1) :
    16*(2*c^2) <= K := by grind

theorem residueBound (r s c : Nat) (h : 64*(c+2)^2 <= min r s) :
    128*c^2 <= r+s+c := by
  have hr : 64*(c+2)^2 <= r := Nat.le_trans h (Nat.min_le_left ..)
  have hs : 64*(c+2)^2 <= s := Nat.le_trans h (Nat.min_le_right ..)
  grind

#print axioms hookOperator
#print axioms correctionTelescoping
#print axioms correctionCarry
#print axioms threshold
#print axioms carryBudget
#print axioms residueBound
end UniformMiddle3
