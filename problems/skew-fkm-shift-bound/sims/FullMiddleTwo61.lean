import Std
namespace FullMiddleTwo61

def linMul (p : List Nat) (a b : Nat) : List Nat :=
  List.zipWith (·+·) ((p.map (a*·))++[0]) (0::p.map (b*·))
def fine : List Nat := (List.range 24).foldl (fun p j => linMul p (114-j) (j+1)) [1]
def coarse : List Nat := (List.range 23).foldl (fun p _ => linMul p 2 1) [1]
def den : Nat := (List.range 24).foldl (fun p j => p*(j+1)) 1
def rootChecks : Bool :=
  decide (1000*115^2*2^23*den < fine[0]!) &&
  (List.range 24).all (fun j => decide (3*115*den*coarse[j]! ≤ fine[j]!)) &&
  (List.range 23).all (fun j => decide (5*115^2*den*coarse[j+1]! ≤ fine[j]!))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_checks : rootChecks = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem multiplier_bounds :
    (40^2/(78*79) : Rat)<13/50 ∧
    (13/50 : Rat)^2*(41/40)/4<9/500 ∧
    (40/116 : Rat)^4<3/200 ∧
    (116/115 : Rat)<101/100 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem kernel_bounds :
    (1+1/1600+2*(41/40)/115^2 : Rat)<101/100 ∧
    (3*(41/40) : Rat)<31/10 ∧
    (2*(41/40) : Rat)<21/10 ∧
    (1-2/1600-6*(41/40)/115 : Rat)>9/10 ∧
    (1-3*(41/40)/115 : Rat)>0 ∧
    (3-2/1600-4*(41/40)/115 : Rat)>0 ∧
    (2-3/1600-2*(41/40)/115 : Rat)>0 ∧
    (2-1/40-2*(41/40)/115 : Rat)>0 ∧
    (1-1/40-1/1600-2/115 : Rat)>9/10 ∧
    (1+(41/40)/115^2 : Rat)<101/100 ∧
    (41/40 : Rat)<21/20 ∧
    (118/115 : Rat)^3<11/10 ∧
    (11+18/115 : Rat)<45/4 ∧
    (6*(9/10)-(11/10)*2 : Rat)>0 ∧
    (3+(41/10)*(8/23) : Rat)<9/2 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem debt_bounds :
    (13/50 : Rat)*(116/115)*(101/100)<27/100 ∧
    (13/50 : Rat)*(116/115)*(31/10)<83/100 ∧
    (9/500 : Rat)*2*(101/100)*2*(21/10)<4/25 ∧
    (9/500 : Rat)*2*(21/10)*(9/2)<7/20 ∧
    (3/200 : Rat)*((45/4)*(101/100)+(11/10)*(21/20))<19/100 ∧
    (3/200 : Rat)*(45/4)*2<17/50 ∧
    (3/200 : Rat)*(11/10)*(101/100)/3<3/500 ∧
    (27/100+3/500 : Rat)<7/25 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem positive_reserves :
    (15/23-(7/25)*(8/23)/1000 : Rat)>3/5 ∧
    (1-7/125-83/300 : Rat)>3/5 ∧
    (9/40-(4/25+19/100)/3 : Rat)>1/10 ∧
    (1/2-7/20-17/150 : Rat)>1/30 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem quartic_tail :
    (3 : Int)>0 ∧ (9*40-68 : Int)>0 ∧
    (9*40^2-136*40-29 : Int)>0 ∧
    (3*40^3-68*40^2-29*40+90 : Int)>0 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass_tail :
    (256/81 : Rat)>3 ∧
    (3^40 : Nat)≥360*40^4*161^3 ∧
    (41/40 : Rat)^7<3 := by decide +kernel

end FullMiddleTwo61
#print axioms FullMiddleTwo61.root_checks
#print axioms FullMiddleTwo61.multiplier_bounds
#print axioms FullMiddleTwo61.kernel_bounds
#print axioms FullMiddleTwo61.debt_bounds
#print axioms FullMiddleTwo61.positive_reserves
#print axioms FullMiddleTwo61.quartic_tail
#print axioms FullMiddleTwo61.mass_tail
