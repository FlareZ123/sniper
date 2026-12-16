import Data39
namespace Signed39
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def fact (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1
def polyExp (x : Rat) (N : Nat) : Rat := ((List.range (N+1)).map (fun i => x^i / (fact i : Rat))).sum

def upperG (x : Rat) : Rat :=
  x*((List.range 7).map (fun i => (F i : Rat)*x^(2*i))).sum
  + ((List.range' 1 6).map (fun i => (T i : Rat)*x^(2*i)/(1-x^i))).sum
  + x*(4*x*x)^7/(4*(1-4*x*x)) + (4*x*x)^7/(4*(1-4*x*x)*(1-x^7))
def lowerG (x : Rat) : Rat :=
  x*((List.range 7).map (fun i => (F i : Rat)*x^(2*i))).sum
  + 2*((List.range' 1 6).map (fun i => ((List.range' 2 5).map (fun j => (T i : Rat)*x^(i*j)/(j : Rat))).sum)).sum

theorem lowerRadiusCheck : upperG (1/4) = 3100118948109845513/8699800030921359360 ∧ upperG (1/4) < 3/8 := by decide +kernel
theorem expUpperCheck : polyExp (11/8) 8 + (11/8 : Rat)^9 / ((fact 9 : Rat)*(1-11/80)) < 4 := by decide +kernel
theorem upperRadiusCheck : 1 < (257/1000 : Rat) * polyExp (1+lowerG (257/1000)) 5 := by decide +kernel
theorem earlyRatios : (19/10 : Rat)^2 < 1000/257 ∧
  (∀ i : Fin 4, (F (i.val+3) : Rat)/(T (i.val+3) : Rat) < 19/10) := by decide +kernel

#print axioms lowerRadiusCheck
#print axioms expUpperCheck
#print axioms upperRadiusCheck
#print axioms earlyRatios
end Signed39
