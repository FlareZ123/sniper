import Std
namespace MixedOuterPairs61

def linMul (p : List Nat) (a b : Nat) : List Nat :=
  List.zipWith (·+·) ((p.map (a*·))++[0]) (0::p.map (b*·))
def fine : List Nat := (List.range 24).foldl (fun p j => linMul p (97-j) (j+1)) [1]
def coarse : List Nat := (List.range 24).foldl (fun p _ => linMul p 6 1) [1]
def den : Nat := (List.range 24).foldl (fun p j => p*(j+1)) 1
def rootChecks : Bool :=
  decide (50*98*6^24*den < fine[0]!) &&
  (List.range 24).all (fun j => decide (100*98*den*coarse[j+1]! ≤ 29*fine[j]!))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_checks : rootChecks = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem constant_margins :
    (99/98 : Rat)*(40/158)+(101/98 : Rat)^3*(40/99)^4<29/100 ∧
    1-(99/98 : Rat)*(4/9)>11/20 ∧ (58/41 : Rat)>7/5 ∧
    (77/100 : Rat)-(29/100)*(1/50)>3/4 ∧
    3*((1/27 : Rat)+8/125)>40/158 := by decide +kernel

def p : Rat := (40/41)*(1-(99/98)*(4/9))
def c : Rat := (149/49)*(6400/6399)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem linear_margins :
    p=1080/2009 ∧ (3/2 : Rat)^3/(5/2)^4=216/2500 ∧
    3*c*(216/2500)<2*p ∧
    p*(4/9)+1/4-c*(16/125)-(29/100 : Rat)^2>1/100 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem quadratic_margins :
    (40/202 : Rat)>1/6 ∧ (5/2 : Rat)*(1+(7/6)^3)>6 ∧
    (98 : Nat)>=18 ∧ (1/4 : Rat)*(4/9)/(41/40)>1/10 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass_tail :
    (1+1+1/2+1/6+1/24+1/100 : Rat)<11/4 ∧
    (16384*25 : Nat)^2>7*(5929*26)^2 ∧
    (26 : Nat)^2000>=3500*25^2000*2000^4*8001^3 ∧
    (2001/2000 : Rat)^7<26/25 := by decide +kernel

end MixedOuterPairs61
#print axioms MixedOuterPairs61.root_checks
#print axioms MixedOuterPairs61.constant_margins
#print axioms MixedOuterPairs61.linear_margins
#print axioms MixedOuterPairs61.quadratic_margins
#print axioms MixedOuterPairs61.mass_tail
