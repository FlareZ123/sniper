import Std
namespace ZhaoPaddedSpectrum6
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1000

-- State convention: bit 0 and bit (n-1) are the degree-two terminals.
def independent (edges : List (Nat × Nat)) (mask : Nat) : Bool :=
  edges.all (fun e => !(mask.testBit e.1 && mask.testBit e.2))
def stateCount (n : Nat) (edges : List (Nat × Nat)) (a b : Bool) : Nat :=
  ((List.range (2^n)).filter (fun m => m.testBit 0 == a && m.testBit (n-1) == b && independent edges m)).length
-- K4 with the edge 0--3 deleted.
def diamond : List (Nat × Nat) := [(0,1),(0,2),(1,2),(1,3),(2,3)]
-- K3,3 with parts {0,1,2} and {3,4,5}, edge 0--5 deleted.
def bicliqueMinus : List (Nat × Nat) := [(0,3),(0,4),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5)]
theorem diamondMatrix :
  stateCount 4 diamond false false = 3 ∧ stateCount 4 diamond false true = 1 ∧
  stateCount 4 diamond true false = 1 ∧ stateCount 4 diamond true true = 1 := by decide
theorem bicliqueMatrix :
  stateCount 6 bicliqueMinus false false = 7 ∧ stateCount 6 bicliqueMinus false true = 4 ∧
  stateCount 6 bicliqueMinus true false = 4 ∧ stateCount 6 bicliqueMinus true true = 1 := by decide

-- Applying S*J repeatedly to the terminal column (19,9).
def lowVec : Nat → Nat × Nat
  | 0 => (19,9)
  | n+1 => let v := lowVec n; (4*v.1+3*v.2,2*v.1+v.2)
def highVec : Nat → Nat × Nat
  | 0 => (19,9)
  | n+1 => let v := highVec n; (11*v.1+7*v.2,5*v.1+4*v.2)
def lowC (n : Nat) := 28*(lowVec n).1+19*(lowVec n).2
def highC (n : Nat) := 28*(highVec n).1+19*(highVec n).2
-- The base bridge scalar is the same as the symmetric original connector.
theorem zeroPad : lowC 0 = 703 ∧ highC 0 = 703 := by decide
-- M_low^438 <= lowC 100 * 152^2, M_high^638 >= highC 100 * 144^2.
-- Thus M_low < 61/40 and M_high > 779/500.
theorem lowBound : lowC 100 * 152^2 * 40^438 < 61^438 := by decide
theorem highBound : 779^638 < highC 100 * 144^2 * 500^638 := by decide

def tr : Nat → Nat
  | 0 => 2
  | 1 => 99
  | n+2 => 99 * tr (n+1) + 6633 * tr n
-- J is a fixed one-tile q=16 torus: I(J)^608 = 703^16 * tr(16)^2.
theorem fallbackLower : 1543^608 < 703^16 * tr 16^2 * 1000^608 := by decide
theorem fallbackUpper : 703^16 * tr 16^2 * 200^608 < 309^608 := by decide
-- Absolute 1/200 error leaves disjoint threshold decisions.
-- The explicit scaled integer interval comparisons used in the theorem.
theorem minThresholds : 1525+5 < 1534 ∧ 1534 < 1543-5 := by decide
theorem maxThresholds : 1545+5 < 1551 ∧ 1551 < 1558-5 := by decide

-- The low-pad Perron root is lambda=(5+sqrt(33))/2 < 11/2.
-- The first scalar exceeds 703*lambda (square the positive comparison).
theorem firstLow : lowC 1 = 3777 := by decide
theorem lowPerronStart : 5*703 < 2*3777 ∧ 33*703^2 < (2*3777-5*703)^2 := by decide
theorem lowPerronGap : 11^19 < 2^19*(703*144^2)^2 := by decide
#print axioms firstLow
#print axioms lowPerronStart
#print axioms lowPerronGap
#print axioms diamondMatrix
#print axioms bicliqueMatrix
#print axioms zeroPad
#print axioms lowBound
#print axioms highBound
#print axioms fallbackLower
#print axioms fallbackUpper
#print axioms minThresholds
#print axioms maxThresholds
end ZhaoPaddedSpectrum6
