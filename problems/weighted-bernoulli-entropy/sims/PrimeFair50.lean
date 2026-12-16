import Lean

namespace PrimeFair50

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1024

def tailGate (q k n u s : Nat) : Prop :=
  ((k+1)*n+1)*(q-1)*u^n < s^n ∧
  u*((k+1)*(n+1)+1) < s*((k+1)*n+1) ∧
  u < s ∧ q^3*(q-1) ≤ 72*k*k

theorem tail3 : tailGate 3 1 5 562949954612584 1125899906842624 := by
  unfold tailGate
  decide

theorem tail5 : tailGate 5 3 30 910872159076009 1125899906842624 := by
  unfold tailGate
  decide

theorem tail7 : tailGate 7 6 78 1014400764689960 1125899906842624 := by
  unfold tailGate
  decide

theorem tail11 : tailGate 11 14 256 1080293049712233 1125899906842624 := by
  unfold tailGate
  decide

theorem tail13 : tailGate 13 20 390 1093183301864005 1125899906842624 := by
  unfold tailGate
  decide

-- The one-step comparison remains strict at every later n, since its gap
-- increases by (s-u)(k+1) for every unit increase in n.
theorem ratio_gap (u s k n : Int) :
  s*((k+1)*(n+1)+1)-u*((k+1)*(n+2)+1) =
  s*((k+1)*n+1)-u*((k+1)*(n+1)+1)+(s-u)*(k+1) := by
  grind only

-- A second derivative for a product along the same type (coefficient of
-- the square of the sum of slopes minus sum of their squares) and the
-- exact within-type correction, with the log coefficient denoted by l.
theorem block_identity (l info total squares : Int) :
  l*(total*total-squares)-info*total*total =
  (l-info)*total*total-l*squares := by
  grind only

#print axioms tail3
#print axioms tail5
#print axioms tail7
#print axioms tail11
#print axioms tail13
#print axioms ratio_gap
#print axioms block_identity
end PrimeFair50
