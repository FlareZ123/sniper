import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace PFDeflation53

def smallWeights : List Rat :=
  [13/100] ++ (List.range 8).map (fun j => (1 : Rat) / (4 * (2 : Rat)^j)) ++ [1/512]
def weights : List Rat := (9/20) :: smallWeights
def B (t : Rat) : Rat := (weights.map (fun w => 1/(1-t*w))).foldl (·*·) 1
def B0 (t : Rat) : Rat := (smallWeights.map (fun w => 1/(1-t*w))).foldl (·*·) 1
def moments (n : Nat) : Rat := (weights.map (fun w => (w/(1-w))^n)).foldl (·+·) 0

theorem root_budgets :
    (22/7 : Rat)^2 < 10 ∧
    ((22/7 : Rat)/13)/(1-((22/7 : Rat)/13)^2/2) < 1/4 ∧
    (29/80 : Rat)+1/14 > 2/5 ∧
    (40/69 : Rat)^2 < 7/20 ∧
    (5/6 : Rat)*(1/4)/(69/80)^3*(3/2) < 1/2 ∧
    (5/6 : Rat)*(3/2)/(16*(29/80)^2) < 3/5 := by decide +kernel

theorem majorant_budgets :
    B0 (20/9) < 59/10 ∧
    (59/10)*(9/20 : Rat)^2/(1-9/20)^2 < 4 ∧
    4*(9/20 : Rat)^14 < 1/10000 ∧
    4*(9/20 : Rat)^14*14*15/2 < 1 ∧
    (9/20 : Rat)*16/14 < 1 ∧
    (7/10 : Rat)*15/14 < 1 ∧
    B 1*((moments 1)^3+3*(moments 1)*(moments 2)+2*moments 3)/6 +
      B 1*((moments 1)^2+moments 2)/2 < 12 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

theorem angular_budgets :
    1-(10/169 : Rat)/2 > 9/10 ∧
    1-2*(10/169 : Rat) > 4/5 ∧
    1-(1/10000 : Rat)^2 > (99/100)^2 ∧
    (99/100 : Rat)*13-26*(10/169)>0 := by decide +kernel

theorem tail_budgets :
    ((1/(2/5 : Rat)+1/(2/5)^2)*(1/2)^9) < 1/50 ∧
    ((1/(2/5 : Rat)^2+2/(2/5)^3)*(1/2)^20) < 1 ∧
    ((1/(2/5 : Rat)^3+1/(2/5)^4)*(1/2)^20) < 1 ∧
    ((2/(2/5 : Rat)+3/(2/5)^2+2/(2/5)^3)*(1/2)^20) < 1 ∧
    ((2*8+29/4 : Rat)*(1/(2/5)+1/(2/5)^2)*(1/2)^20 +
     8*(1/(2/5)^2+2/(2/5)^3)*(1/2)^21) < 1 ∧
    2*(9/64 : Rat)/(2/5)^2 < 5 ∧
    1/(2/5 : Rat)^2 < 7 ∧
    1/(2/5 : Rat)^2+5/(2/5) < 19 ∧
    7/(2/5 : Rat)<18 ∧
    6/(2/5 : Rat)^2<38 ∧
    7/(2/5 : Rat)^2<44 ∧
    (19+38 : Rat)<60 ∧
    (18+44 : Rat)+1/(2/5)^2<70 := by decide +kernel

#print axioms root_budgets
#print axioms majorant_budgets
#print axioms angular_budgets
#print axioms tail_budgets

end PFDeflation53
