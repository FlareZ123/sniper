import Std
namespace FullMiddleThree61

def linMul (p : List Nat) (a b : Nat) : List Nat :=
  List.zipWith (·+·) ((p.map (a*·))++[0]) (0::p.map (b*·))
def shifts : List Nat := [1]++(List.range 23).map (fun j => j+3)
def fine : List Nat := shifts.foldl (fun p h => linMul p (233-h) h) [1]
def coarse : List Nat := (List.range 23).foldl (fun p _ => linMul p 2 1) [1]
def den : Nat := shifts.foldl (·*·) 1
def rootChecks : Bool :=
  decide (1000*233^2*2^23*den < fine[0]!) &&
  (List.range 24).all (fun j => decide (3*233*den*coarse[j]! ≤ fine[j]!)) &&
  (List.range 23).all (fun j => decide (4*233^2*den*coarse[j+1]! ≤ fine[j]!))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_checks : rootChecks = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem multiplier_bounds :
    (2*80^3/(157*158*159) : Rat)<13/50 ∧
    (13/50 : Rat)^2*(81/80)/4<9/500 ∧
    (80/234 : Rat)^4<3/200 ∧
    (234/233 : Rat)<101/100 ∧
    (80/233 : Rat)<8/23 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem kernel_bounds :
    (1+2*(81/80)/233^2 : Rat)<101/100 ∧
    (3+2/80 : Rat)<31/10 ∧
    (2*(81/80) : Rat)<21/10 ∧
    (2+3/80 : Rat)<21/10 ∧
    (1-7/80^2-6*(81/80)/233 : Rat)>9/10 ∧
    (1-2/80-(31/10)/233 : Rat)>0 ∧
    (3-7/80^2-4*(81/80)/233 : Rat)>0 ∧
    (1-3/80-2/233 : Rat)>9/10 ∧
    (1+(81/80)/233^2 : Rat)<101/100 ∧
    (2-2/80-8/80^2-2*(81/80)/233 : Rat)>0 ∧
    (2-3/80-(21/10)/233 : Rat)>0 ∧
    (81/80 : Rat)<21/20 ∧
    (236/233 : Rat)^3<11/10 ∧
    (11+18/233 : Rat)<45/4 ∧
    (6*(9/10)-(11/10)*2 : Rat)>0 ∧
    (6+(163/40)*(80/233) : Rat)<15/2 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem debt_bounds :
    (13/50 : Rat)*(101/100)^2<27/100 ∧
    (13/50 : Rat)*(101/100)*(31/10)<83/100 ∧
    (9/500 : Rat)*2*(101/100)*2*(21/10)<4/25 ∧
    (9/500 : Rat)*2*(21/10)*(15/2)<3/5 ∧
    (3/200 : Rat)*((45/4)*(101/100)+(11/10)*(21/20))<19/100 ∧
    (3/200 : Rat)*(45/4)*2<17/50 ∧
    (3/200 : Rat)*(11/10)*(101/100)/3<3/500 ∧
    (27/100+3/500 : Rat)<7/25 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem positive_reserves :
    (15/23-(7/25)*(8/23)/1000 : Rat)>3/5 ∧
    (1-7/100-83/300 : Rat)>3/5 ∧
    (9/40-(4/25+19/100)/3 : Rat)>1/10 ∧
    (1/2-1/400-17/150 : Rat)>1/3 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem quartic_tail :
    (3 : Int)>0 ∧ (9*80-106 : Int)>0 ∧
    (9*80^2-212*80-13 : Int)>0 ∧
    (3*80^3-106*80^2-13*80+336 : Int)>0 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass_tail :
    (256/81 : Rat)>3 ∧
    (3^80 : Nat)≥1440*80^4*321^3 ∧
    (81/80 : Rat)^7<3 := by decide +kernel

theorem cross_kernel (m t s : Rat) :
    (2*m-1)*(m+1)*t*(t+s)-m*(m+1)*(t+s)*(t-2*s)
      +2*(m+1)*t*(t-2*s)-2*(2*m-1)*t*(t-s) =
      (m^2-2*m+3)*t^2+(3*m^2+2*m-7)*t*s+2*m*(m+1)*s^2 := by grind

theorem square_kernel (m t s : Rat) :
    (2*m-1)*(t+s)-2*(t-2*s)=(2*m-3)*t+(2*m+3)*s := by grind

theorem last_kernel (m t s : Rat) :
    m*(m+1)*(t+s)^2-4*(m+1)*t*(t+s)+4*t*(t-s) =
      (m^2-3*m)*t^2+(2*m^2-2*m-8)*t*s+m*(m+1)*s^2 := by grind

end FullMiddleThree61
#print axioms FullMiddleThree61.root_checks
#print axioms FullMiddleThree61.multiplier_bounds
#print axioms FullMiddleThree61.kernel_bounds
#print axioms FullMiddleThree61.debt_bounds
#print axioms FullMiddleThree61.positive_reserves
#print axioms FullMiddleThree61.quartic_tail
#print axioms FullMiddleThree61.mass_tail
#print axioms FullMiddleThree61.cross_kernel
#print axioms FullMiddleThree61.square_kernel
#print axioms FullMiddleThree61.last_kernel
