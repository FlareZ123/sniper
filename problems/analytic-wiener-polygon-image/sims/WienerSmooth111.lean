import Std.Tactic

def central (j : Nat) : Nat := (List.range j).foldl (fun c k => c * (4*k+2) / (k+1)) 1
def binomTerm (j : Nat) : Rat := ((central j : Nat) : Rat) / ((4^j : Nat) : Rat) / (4*j+1 : Nat)
def partialIntegral : Rat := (List.range 22).foldl (fun a j => a + binomTerm j) 0

theorem lowerIntegral : (5/4 : Rat) < partialIntegral := by decide +kernel
theorem sinLinearMargin : (12 : Rat) < (4*(157/50))*(1-(22/56)^2/6) := by decide +kernel
theorem holderMargin : (2*(22/7) : Rat)^2 < (3/2)^2*(5/4)^2*12 := by decide +kernel
theorem sqrtBaseMargin : (56 : Nat)^2 < 9*349 := by decide +kernel
theorem variationMargin : (3/8 : Rat)*(3/2)/((5/8)*(56/3)-1) = 27/512 := by decide +kernel
theorem safetyUpper : (1/2 : Rat)+27/512 < (5/8)*(1-23/200) := by decide +kernel
theorem kernelNear : (3/2 : Rat)*(99/70)/(56/3) < 23/200 := by decide +kernel
theorem releaseUpper : (23/200 : Rat)/(5/8) < 1-23/200 := by decide +kernel
theorem initialization : (5/8 : Rat)/2-(99/70)*(27/512)>23/200 := by decide +kernel
theorem phaseCongruence : 349 % 4 = 1 := by decide +kernel
theorem phaseLength : (2/349 : Rat) < 1/32 := by decide +kernel
theorem weightSummability : (349 : Nat)^2 * 5^25 < 8^25 := by decide +kernel

#print axioms lowerIntegral
#print axioms sinLinearMargin
#print axioms holderMargin
#print axioms sqrtBaseMargin
#print axioms variationMargin
#print axioms safetyUpper
#print axioms kernelNear
#print axioms releaseUpper
#print axioms initialization
#print axioms phaseCongruence
#print axioms phaseLength
#print axioms weightSummability
