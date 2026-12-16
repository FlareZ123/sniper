import Std
namespace OuterTwoCentral61

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sparse_first :
    (27/256 : Rat)*(35/34)^4*(81/80)<3/25 ∧
    (79/136 : Rat)^4*(81/80)<3/25 ∧
    8*(3/25 : Rat)<2 ∧ 6*(3/25 : Rat)<1 ∧
    (3+4/135+9/(2*40^2)+4/40^4+6*(3/25) : Rat)<19/5 ∧
    (2+2/135+3/40^2+4/40^4+5*(3/25) : Rat)<8/3 ∧
    (3/25+2/135^2+2/40^4 : Rat)<1 ∧
    (4*40*(1-17/135) : Rat)>1 := by decide +kernel

def overhead : Rat := (1+12*40)/40^4

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sparse_second :
    (4/27 : Rat)*(61/60)^2/((49/50)*(99/100))<4/25 ∧
    (4/((49/20)*(99/40)*(5/2)) : Rat)<27/100 ∧
    (40^2/(78*79) : Rat)<13/50 ∧
    2*((2/3 : Rat)*(19/5)+overhead)*(4/25)<1 ∧
    ((1/3 : Rat)*(19/5)+overhead)*(27/100)+(4/3+overhead)*(13/50)<1 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sparse_final :
    (1+1/135+3/40^4 : Rat)*(2*(13/50)+4/9)<49/50 := by decide +kernel

def linMul (p : List Nat) (a b : Nat) : List Nat :=
  List.zipWith (·+·) ((p.map (a*·))++[0]) (0::p.map (b*·))
def fine : List Nat := (List.range 12).foldl (fun p j => linMul p (173-j) (j+2)) [1]
def coarse : List Nat := (List.range 12).foldl (fun p _ => linMul p 6 1) [1]
def den : Nat := (List.range 12).foldl (fun p j => p*(j+2)) 1
def rootChecks : Bool :=
  decide (100*175*6^12*den < fine[0]!) &&
  (List.range 12).all (fun j => decide (2*175*den*coarse[j+1]! ≤ fine[j]!))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_checks : rootChecks = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem dense_margins :
    (60^2/(118*119) : Rat)<13/50 ∧
    (60/176 : Rat)^4<1/60 ∧
    2*(176/175 : Rat)*(13/50)+(178/175 : Rat)^3/60<11/20 ∧
    (18/125 : Rat)*(61/60)/((59/60)*(119/120))<151/1000 ∧
    (1-(6+8/175 : Rat)*(151/1000))*(40/91)+1/2-2*(176/175)*(13/50)^2>2/5 ∧
    (60/176 : Rat)*(150/207)^3<1/5 ∧
    ((11+18/175)/5 : Rat)<4 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem dense_reserves :
    (2/5 : Rat)-(11/20)*(1/2)=1/8 ∧
    (7-(11/20)/100 : Rat)>1 ∧
    (60^2-27*60-22 : Int)>0 ∧
    (2*60-27 : Int)>0 := by decide +kernel

end OuterTwoCentral61
#print axioms OuterTwoCentral61.sparse_first
#print axioms OuterTwoCentral61.sparse_second
#print axioms OuterTwoCentral61.sparse_final
#print axioms OuterTwoCentral61.root_checks
#print axioms OuterTwoCentral61.dense_margins
#print axioms OuterTwoCentral61.dense_reserves
