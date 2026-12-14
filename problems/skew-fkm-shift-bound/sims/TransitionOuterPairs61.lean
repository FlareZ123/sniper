import Std
namespace TransitionOuterPairs61

def linMul (p : List Nat) (a b : Nat) : List Nat :=
  List.zipWith (·+·) ((p.map (a*·))++[0]) (0::p.map (b*·))

def fine : List Nat := (List.range 15).foldl (fun p j => linMul p (77-j) (j+1)) [1]
def coarse : List Nat := (List.range 15).foldl (fun p _ => linMul p 5 1) [1]
def den : Nat := (List.range 15).foldl (fun p j => p*(j+1)) 1
def rootChecks : Bool :=
  decide (50*78^2*5^15*den < 3*fine[0]!) &&
  (List.range 15).all (fun j => decide (25*78*den*coarse[j+1]! ≤ 8*fine[j]!)) &&
  (List.range 14).all (fun j => decide (100*78^2*den*coarse[j+2]! ≤ 31*fine[j]!))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_checks : rootChecks = true := by decide +kernel

def linMulInt (p : List Int) (a b : Int) : List Int :=
  List.zipWith (·+·) ((p.map (a*·))++[0]) (0::p.map (b*·))

def ac : List Int := (List.range 3).foldl (fun p _ => linMulInt p 4 5)
  ((List.range 2).foldl (fun p _ => linMulInt p 2 3) [1])
def rc : List Int := (List.range 3).foldl (fun p _ => linMulInt p 4 5)
  ((List.range 2).foldl (fun p _ => linMulInt p 1 1) [1])
def ar : List Int := (List.range 3).foldl (fun p _ => linMulInt p 1 1)
  ((List.range 2).foldl (fun p _ => linMulInt p 2 3) [1])

def kernelRows : List (List Int) := (List.range 6).map (fun i =>
  (List.range 6).map (fun j => ac[i]!*ac[j]! + 48*rc[i]!*rc[j]!
    - 96*(ac[i]!*ar[j]! + ar[i]!*ac[j]!)))
def expectedRows : List (List Int) := [
  [65536, 319488, 595968, 516608, 193536, 18816],
  [319488, 1523712, 2770944, 2325504, 826368, 67008],
  [595968, 2770944, 4915200, 4038528, 1422336, 123216],
  [516608, 2325504, 4038528, 3357760, 1316160, 187860],
  [193536, 826368, 1422336, 1316160, 710400, 184200],
  [18816, 67008, 123216, 187860, 184200, 71625]]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem kernel_certificate : kernelRows = expectedRows ∧
    kernelRows.all (fun r => r.all (fun c => decide (0 < c))) = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem kernel_margins :
    (40/158 : Rat)<127/500 ∧ (40/79 : Rat)^4<33/500 ∧
    (79/78 : Rat)*(127/500)+(81/78 : Rat)^3*(33/500)<17/50 ∧
    (40^3/(79*80*81) : Rat)<63/500 ∧
    (3+4/78 : Rat)*(126/500)-1/4<13/25 ∧
    (80*82/(16*79*81) : Rat)<129/2000 ∧
    (3+18/78 : Rat)*(129/2000)<21/100 ∧
    (4/9 : Rat)/(1+1/60)=80/183 ∧
    (79/78 : Rat)*(40/158)*(183/80)^2+(81/78 : Rat)^3*(129/2000)<3/2 ∧
    ((3/4 : Rat)*((1+4/(3*78))/(1-1/(4*40^2))) +
       (81/64)*(((1+4/(3*78))/(1-1/(4*40^2)))-1))*(41/40)^2<9/10 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem reserves :
    (38/41 : Rat)>9/10 ∧ (80/183 : Rat)>43/100 ∧
    (81/100 : Rat)-(17/50)*(3/50)>3/4 ∧
    2*(9/10 : Rat)*(43/100)-3*(17/50)*(3/50)-(13/25)*(3/50)/78>7/10 ∧
    ((79/100 : Rat)-(3/2)*(31/100)-(9/10)*(8/25))*(43/100)^2>1/150 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass_tail :
    (128/27 : Rat)>4 ∧ (4 : Nat)^40>=2700*40^4*161^3 ∧
    (41/40 : Rat)^7<4 := by decide +kernel

end TransitionOuterPairs61
#print axioms TransitionOuterPairs61.root_checks
#print axioms TransitionOuterPairs61.kernel_certificate
#print axioms TransitionOuterPairs61.kernel_margins
#print axioms TransitionOuterPairs61.reserves
#print axioms TransitionOuterPairs61.mass_tail
