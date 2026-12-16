import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ProjectiveGap72

-- Rational endpoints for log x = 2 * sum_{i >= 0} z^(2*i+1)/(2*i+1),
-- z=(x-1)/(x+1), at x > 1. Analytic remainder estimate in manuscript.
def logLower (x : Rat) (m : Nat) : Rat :=
  let z := (x-1)/(x+1)
  2 * (List.range m).foldl (fun s i => s + z^(2*i+1)/(2*i+1 : Nat)) 0

def logUpper (x : Rat) (m : Nat) : Rat :=
  let z := (x-1)/(x+1)
  logLower x m + 2*z^(2*m+1)/((2*m+1 : Nat)*(1-z*z))

def harmonic (n : Nat) : Rat := (List.range n).foldl (fun s i => s+1/(i+1 : Nat)) 0

def gammaLower : Rat := harmonic 100 - 6*logUpper 2 10 - logUpper (101/64) 10

theorem lowerGammaRational : gammaLower > 57/100 := by decide +kernel

theorem lowerLogSixRational : logLower 6 10 > 179/100 := by decide +kernel

theorem positiveBaseCoefficient : 3*gammaLower + logLower 6 10 - 7/2 > 0 := by decide +kernel

-- For t=3, q=3 (the dual projective plane) has 13 points and 234 bases.
-- Here k=s-1=8, r=n-3=10, so compare b^8 with the exact binomial^10.
-- k*n/r = 52/5, and binomial(52/5,8) = prod_{i=0}^7 (52-5i)/(5^8*8!).
def factorial (n : Nat) : Nat := (List.range n).foldl (fun s i => s*(i+1)) 1

def p3 : Nat := (List.range 8).foldl (fun s i => s*(52-5*i)) 1

def d3 : Nat := 5^8 * factorial 8

theorem q3ExplicitGap : (234 : Nat)^8 * d3^10 > p3^10 := by decide +kernel

#print axioms lowerGammaRational
#print axioms lowerLogSixRational
#print axioms positiveBaseCoefficient
#print axioms q3ExplicitGap
end ProjectiveGap72
