import Std
namespace DenseOuterPairs61

-- Integer coefficient vectors: multiply by a+b*z.
def linMul (p : List Nat) (a b : Nat) : List Nat :=
  List.zipWith (·+·) ((p.map (a*·))++[0]) (0::p.map (b*·))

def fine : List Nat := (List.range 24).foldl (fun p j => linMul p (77-j) (j+1)) [1]
def coarse : List Nat := (List.range 24).foldl (fun p _ => linMul p 3 1) [1]
def den : Nat := (List.range 24).foldl (fun p j => p*(j+1)) 1

def rootChecks : Bool :=
  decide (1000*78^2*3^24*den < fine[0]!) &&
  (List.range 24).all (fun j => decide (100*78*den*coarse[j+1]! ≤ 29*fine[j]!)) &&
  (List.range 23).all (fun j => decide (5*78^2*den*coarse[j+2]! ≤ fine[j]!))

-- All 48 rational comparisons, expressed using common integer denominators.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_checks : rootChecks = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem kernel_margins :
    (40/158 : Rat)<127/500 ∧ (40/79 : Rat)^4<33/500 ∧
    (79/78 : Rat)*(127/500)+(81/78 : Rat)^3*(33/500)<17/50 ∧
    (40^3/(79*80*81) : Rat)<63/500 ∧
    (3+4/78 : Rat)*(126/500)-1/4<13/25 ∧
    (80*82/(16*79*81) : Rat)<129/2000 ∧
    (3+18/78 : Rat)*(129/2000)<21/100 ∧
    (9/16 : Rat)/(1+3/160)>27/50 ∧ (38/41 : Rat)>9/10 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem reserves :
    (81/100 : Rat)-(17/50)/1000>4/5 ∧
    2*(9/10 : Rat)*(27/50)-8*(17/50)/1000-(13/25)/(1000*78)>9/10 ∧
    (79/100 : Rat)*(27/50)^2-(17/50)*(1/5)-(13/25)*(29/100)>1/100 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass_tail :
    (10 : Nat)^40>=3200*40^4*161^3 ∧ (41/40 : Rat)^7<10 ∧ (3 : Nat)^3>4^2 := by decide +kernel

end DenseOuterPairs61
#print axioms DenseOuterPairs61.root_checks
#print axioms DenseOuterPairs61.kernel_margins
#print axioms DenseOuterPairs61.reserves
#print axioms DenseOuterPairs61.mass_tail
