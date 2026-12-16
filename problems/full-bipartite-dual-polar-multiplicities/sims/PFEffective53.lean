import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace PFEffective53

def weights : List Rat :=
  [9/20, 13/100] ++ (List.range 8).map (fun j => (1 : Rat) / (4 * (2 : Rat)^j)) ++ [1/512]
def B (t : Rat) : Rat := (weights.map (fun w => 1/(1-t*w))).foldl (·*·) 1

-- All declarations below check only the literal rational budgets in the
-- analytic resolvent, matching-polynomial and angular-tail argument.
theorem separation_budget :
    (29/80 : Rat) + 1/14 > 2/5 ∧
    (1/2 : Rat)*(1-29/80)/(29/80+1/2) < 2/5 ∧
    (29/80 : Rat)/(1+1/196) > 1/3 ∧
    (221/225 : Rat)*(29/80)^2 > 1/8 := by decide +kernel

theorem resolvent_budget :
    (61/24 : Rat) < 13/5 ∧
    (40/69 : Rat) + (13/5)*(40/69)^2 < 3/2 ∧
    ((40/69 : Rat) + (26/5)*(40/69)^2)/(2/5) < 6 ∧
    (3/2 : Rat) + (1-29/80+1/500)*6 < 6 := by decide +kernel

theorem divided_difference_budget :
    2*(1/4 : Rat)/(69/80)^3*(1+1/2+1/500) < 6/5 ∧
    6*(1/4 : Rat)/(69/80)^3*(1+1/2+1/500)/(2/5) < 10 ∧
    ((27/50 : Rat)*(2/5)-30*(1/100)^2)/(8/5)^2 > 1/13 ∧
    (53/50 : Rat)/(2/5) < 3 ∧
    (6*(8/5 : Rat)+(53/50)*5)/(2*(2/5)^2) < 50 := by decide +kernel

theorem angle_budget :
    (8/250000 : Rat) < 1/1000 ∧
    2*52/(1-1/1000 : Rat)+8 < 113 ∧
    (1/52 : Rat)-908/250000 > 1/100 ∧
    8*(3+908/250000 : Rat) < 25 ∧
    52/(999/1000 : Rat)+25/(2*(999/1000)^2) < 70 ∧
    (70+6 : Rat)/(1-1/196)*3 < 250 := by decide +kernel

theorem matching_budget :
    (2/3 : Rat) + (1/2)*(8/9+13/3) = 59/18 ∧
    4*(59/18 : Rat) < 14 ∧
    (8*5+16*5^2 : Rat) = 440 ∧
    2+2*5*(1/16+1/2 : Rat) < 8 ∧
    (440+8*5*250 : Rat)*(25/4)*10 = 652500 := by decide +kernel

theorem logarithm_budget :
    B (3/2) < 10 ∧
    (25 : Rat)*(3/2)/(999/1000) < 40 ∧
    (4*40+652500*40 : Rat) < 27000000 ∧
    (8/5 : Rat)*(1+9/20)/(1-9/20)^3 < 20 ∧
    2*27000000+7*30 < (60000000 : Rat) := by decide +kernel

theorem tail_budget :
    (2/3 : Rat)/(1-2/3)^2 = 6 ∧
    (2/3 : Rat)*(1+4*(2/3)+(2/3)^2)/(1-2/3)^4 = 222 ∧
    (270000000*6+300*222 : Rat) < 1700000000 ∧
    (27000000+48+30 : Rat) < 28000000 ∧
    (28000000*60+1700000000 : Rat) < 4000000000 := by decide +kernel

theorem cutoff_budget :
    (16/9999 : Rat) < 1/500 ∧
    (9999 : Rat)^3 > 800*60000000*16 ∧
    (2/3 : Rat)^10 < 1/50 ∧
    (4000000000 : Rat)/50^6 < 9999/6400 := by decide +kernel

#print axioms separation_budget
#print axioms resolvent_budget
#print axioms divided_difference_budget
#print axioms angle_budget
#print axioms matching_budget
#print axioms logarithm_budget
#print axioms tail_budget
#print axioms cutoff_budget

end PFEffective53
