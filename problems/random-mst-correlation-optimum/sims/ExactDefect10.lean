import Std

namespace Agent10.ExactDefect

-- All integrations below are rational arithmetic after using
-- integral_0^infty t^j exp(-a*t) dt = j!/a^(j+1).
def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def expIntegral (p : List Rat) (a : Rat) : Rat :=
  (p.zipIdx.map fun (c,j) => c * (fact j : Rat) / a^(j+1)).foldl (· + ·) 0

def W : List Rat := [1,2,2]
def P : List Rat := [4,8,8,-16/3]
def Q : List Rat := [9/4,5,6]

theorem referenceGap : 4*expIntegral W 3 - 4*expIntegral W 4 - 2*expIntegral (0::W) 3 = 1/4 := by decide +kernel
theorem weightedMean : expIntegral P 3 + expIntegral Q 4 = 4513/1296 := by decide +kernel
theorem totalUpper : (expIntegral [4,8,8] 2 + expIntegral Q 3)/2 = 31/8 := by decide +kernel
theorem signedTotal : (expIntegral P 2 + expIntegral Q 3)/2 = 23/8 := by decide +kernel
theorem peak : (4 + 9/4 : Rat)/2 = 25/8 := by decide +kernel
theorem endpointThree : (-44 + (285/4)/2 : Rat) < 0 := by decide +kernel
theorem endpointTwo : (4+8*2+8*2^2-(16/3)*2^3 : Rat) > 0 := by decide +kernel
theorem hCutoff : (2*(1+1/5) : Rat) < 32/13 := by decide +kernel
theorem smallTaylor : (1/2 - (27/16)*(3/8)^2 : Rat) > 0 := by decide +kernel
theorem largeTaylor : ((239/48)*(3/8) : Rat) > 27/16 := by decide +kernel
theorem contractedCoefficient : (9/2 - (4513/1296)/2 : Rat) = 7151/2592 := by decide +kernel
theorem budgetComparison : (7151/2592 : Rat) < (25/8)*(1-2/25) := by decide +kernel
theorem parallelComparison : (4 : Rat) < (25/8)*2*(2-2/25) := by decide +kernel
theorem gapRatio : (1/4 : Rat)/(25/8) = 2/25 := by decide +kernel
theorem finalBound : (2 - 2/25 : Rat) = 48/25 := by decide +kernel
theorem hierarchyBase : (48/25 : Rat)/2 = 24/25 := by decide +kernel
theorem exponentialDominates (n : Nat) (hn : 1 <= n) : 2*n <= 3^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [Nat.pow_succ]
    by_cases h : n = 0
    · subst n; decide
    · have h' : 1 <= n := by omega
      have hh := ih h'
      omega

#print axioms referenceGap
#print axioms weightedMean
#print axioms totalUpper
#print axioms signedTotal
#print axioms peak
#print axioms endpointThree
#print axioms endpointTwo
#print axioms hCutoff
#print axioms smallTaylor
#print axioms largeTaylor
#print axioms contractedCoefficient
#print axioms budgetComparison
#print axioms parallelComparison
#print axioms gapRatio
#print axioms finalBound
#print axioms hierarchyBase
#print axioms exponentialDominates
end Agent10.ExactDefect
