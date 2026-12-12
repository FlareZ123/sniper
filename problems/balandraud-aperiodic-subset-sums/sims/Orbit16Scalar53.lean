import Std.Tactic
set_option maxRecDepth 4000
set_option maxHeartbeats 2000000

-- All declarations below concern only exact scalar inequalities.
-- The group, Fourier and laminar-matroid arguments are in the manuscript.

def F (m : Nat) : Nat := (m+1)^2 / 4 + 1

theorem cos4Interval :
  2*707106^2 < 1000000^2 ∧ 1000000^2 < 2*707107^2 := by decide

theorem cos8Intervals :
  2*923879^2 < 1000000*(1000000+707106) ∧
  2*923880^2 > 1000000*(1000000+707107) ∧
  2*382683^2 < 1000000*(1000000-707107) ∧
  2*382684^2 > 1000000*(1000000-707106) := by decide

theorem cos16Intervals :
  2*980786^2 > 1000000*(1000000+923880) ∧
  2*831470^2 > 1000000*(1000000+382684) ∧
  2*555571^2 > 1000000*(1000000-382683) ∧
  2*195092^2 > 1000000*(1000000-923879) ∧
  2*980700^2 < 1000000*(1000000+923879) ∧
  2*831400^2 < 1000000*(1000000+382683) := by decide

theorem phaseRatios :
  555571*1000000 < 670000*831400 ∧
  195092*1000000 < 670000*980700 ∧
  382684*1000000 < 415000*923879 ∧
  831470*1000000 < 850000*980700 ∧
  707107*1000000 < 850000^2 := by decide

theorem capEquivalence (H k : Nat) :
  F k ≤ H ↔ (k+1)^2 < 4*H := by
  unfold F
  omega

theorem pairedLower (m v p : Nat) (h : 2*p+v=m) (hv : v ≤ 2*p) :
  m ≤ 4*p := by omega

#print axioms cos4Interval
#print axioms cos8Intervals
#print axioms cos16Intervals
#print axioms phaseRatios
#print axioms capEquivalence
#print axioms pairedLower
